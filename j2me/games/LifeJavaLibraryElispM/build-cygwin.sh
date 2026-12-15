#!/usr/bin/env bash

# Checks and runs the Emacs Lisp files the Emacs Lisp converter generated (converter/elisp, the Emacs Lisp own converter: a
# Java class is an EIEIO class of JObject, an instance method a cl-defmethod of the generic function jm_<name>_<count>, statics
# Class.jstatic_x functions). Every class is in the one global namespace of Emacs, so the runtime (allbinary_java.el and the
# converted Java library classes of J2SEForElispLibraryElispM), the Emacs Lisp sources of the dependencies (META-INF/elisp/src
# of their jars) and this project are copied to one tree. Only one dependency file per simple name is loaded (an org/allbinary
# one first, then a module that is not a No*/Null*/None* stub, as for GNU Awk), and a dependency file with the name of a project
# file is replaced by it. Then GNU Emacs in batch mode runs jcheck.el (runtime folder): it loads every file (runtime,
# dependencies, project; each in superclass and interface order), byte-compiles every project file with the warnings for free
# variables, undefined functions and wrong argument counts as errors, and runs every static initializer of the project
# (Class.jclinit and every Class.jstatic_x getter of each class).
# The run passes only when emacs exits 0 and the last three non-empty lines of its standard output are exactly
#   Elisp errors: 0
#   Elisp check key: <the random key of this run>
#   Elisp static initializers run: N (K left an exception)
# with N = the classes of this project that have a static initializer (counted here from the sources) and K = the
# "Elisp static initializer X left exception E" lines printed (a Java throwable: reported, the run goes on). A load error
# (runtime, dependency or project), a compile warning, an unresolved field, an Emacs Lisp error that is no Java exception
# (a crash), System.exit or kill-emacs in an initializer, a timeout, a nonzero exit or a missing or wrong last line fails
# the module. The key is made here for each run and given to jcheck.el in the environment (jcheck.el removes it before it
# loads any file). No retries.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# flags: the run's timeout in seconds
# (Emacs Lisp integration s1 2026-12-14: key + exact last lines + counted N/K; no sed/awk/cut)

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C
# debugging switches of jcheck.el never reach a module check
unset JCHECK_CONTINUE JCHECK_NOSTATIC JCHECK_EVAL JCHECK_TRACE JCHECK_KEY

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
read -r -a compiler_flags <<< "$7"
artifact="$8"
fail_on_error="${9:-true}"
run_seconds="${compiler_flags[0]:-900}"

failed() {
    echo "Elisp check failed: $1"
    echo "Elisp build failed: $artifact" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
}

if [ ! -d "$source_dir" ]; then
    echo "No Emacs Lisp sources: $source_dir"
    exit 0
fi
rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$tree" || failed "can not make $object_dir"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant and its No*/Null*/None* stub) is only told apart there
cp -R "$source_dir/." "$output_dir/modules/$artifact/"
(cd "$runtime_dir" && find . -type f -name '*.el' -printf '%P\n' | sort) > "$object_dir/runtime-files.txt"
[ -f "$runtime_dir/jcheck.el" ] || failed "no jcheck.el in $runtime_dir"
cp -R "$runtime_dir/." "$tree/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
# A file more dependency modules have: the one of a module that is not a No*/Null*/None* stub, else the one with more
# functions (a superset satisfies code written against the smaller one), as for GNU Awk
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            my @stack = ("");
            while (@stack) {
                my $relative = shift @stack;
                my $path = $relative eq "" ? "$modules/$module" : "$modules/$module/$relative";
                if (-d $path) {
                    opendir(my $sub, $path) or next;
                    push @stack, map { $relative eq "" ? $_ : "$relative/$_" } grep { !/^\./ } readdir($sub);
                    closedir($sub);
                } elsif ($relative =~ /\.el$/) {
                    push @{$candidates{$relative}}, $module;
                }
            }
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^\((defun|cl-defmethod|JR\.defmethod) /; }
            close($in);
            return $count;
        }
        for my $relative (sort keys %candidates) {
            my @list = @{$candidates{$relative}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$relative") > members("$modules/$best/$relative")) {
                    $best = $module;
                }
            }
            print "elisp duplicate file $relative: using $best (of @list)\n";
            system("cp", "$modules/$best/$relative", "$target/$relative");
        }
    ' "$dependency_dir/modules" "$tree"
fi
cp -R "$source_dir/." "$tree/"
( cd "$source_dir" && find . -type f -name '*.el' -printf '%P\n' | sort ) > "$object_dir/project-files.txt"
echo "Emacs Lisp files: $(wc -l < "$object_dir/project-files.txt")"

# A Windows program can not open a path over 260 characters, which a deep project folder plus a deep package reaches,
# so the check runs in a short temporary copy of the tree
short_tree="$(mktemp -d /tmp/elispXXXXXX)" || failed "mktemp"
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || failed "cd $short_tree"
short_windows="$(cygpath -m "$short_tree")"
# The manifest: R runtime files, D dependency files (one per simple name: an org/allbinary one first; none with the name of
# a project file), P project files. The static initializer count N: per project file, the classes with a
# (defun Class.jclinit () or (defun Class.jstatic_x () line, as jcheck.el finds them.
manifest="$object_dir/manifest.txt"
to_run="$(find . -type f -name '*.el' ! -name 'jcheck.el' -printf '%P\n' | perl -e '
    use strict;
    my ($runtimeFiles, $projectFiles, $skipped, $manifest, $root) = @ARGV;
    my (%runtime, %project, %names);
    open(my $r, "<", $runtimeFiles) or die "runtime list"; while (<$r>) { chomp; $runtime{$_} = 1; } close($r);
    open(my $p, "<", $projectFiles) or die "project list";
    while (<$p>) { chomp; $project{$_} = 1; my $n = $_; $n =~ s{.*/}{}; $names{$n} = 1; }
    close($p);
    my (@lines, @candidates);
    while (my $f = <STDIN>) {
        chomp $f;
        if ($project{$f}) { push @lines, "P $root/$f"; next; }
        if ($runtime{$f}) { push @lines, "R $root/$f"; next; }
        push @candidates, [($f =~ m{^org/allbinary/} ? 0 : 1), $f];
    }
    my %seen;
    open(my $s, ">", $skipped) or die "skipped list";
    for my $c (sort { $a->[0] <=> $b->[0] or $a->[1] cmp $b->[1] } @candidates) {
        my $f = $c->[1]; my $n = $f; $n =~ s{.*/}{};
        if ($names{$n} || $seen{$n}++) { print $s "$f\n"; } else { push @lines, "D $root/$f"; }
    }
    close($s);
    open(my $m, ">", $manifest) or die "manifest";
    print $m "$_\n" for @lines;
    close($m);
    my $count = 0;
    for my $f (sort keys %project) {
        open(my $in, "<", $f) or die "project file $f";
        my %classes;
        while (my $line = <$in>) { $classes{$1} = 1 if $line =~ /^\(defun ([^ ()]+)\.(?:jclinit|jstatic_[^ ()]+) \(\)/; }
        close($in);
        $count += scalar(keys %classes);
    }
    print "$count\n";
' "$object_dir/runtime-files.txt" "$object_dir/project-files.txt" "$object_dir/duplicate-classes.txt" "$manifest" "$short_windows")" \
    || failed "manifest"
case "$to_run" in
    ''|*[!0-9]*) failed "static initializer count '$to_run'" ;;
esac
if [ -s "$object_dir/duplicate-classes.txt" ]; then
    echo "Emacs Lisp dependency files not loaded (same simple name as a loaded or project file): $(wc -l < "$object_dir/duplicate-classes.txt")"
fi
echo "Elisp static initializers to run: $to_run"

# the .elc files go to the short tree too (a deep object folder plus the byte compiler temporary file name passed
# 260 characters: microemu-jsr-135-no-javax FramePositioningControl, Emacs Lisp integration s1)
key="$(od -An -N16 -tx1 /dev/urandom | tr -d ' \n')"
[ "${#key}" = "32" ] || failed "no random key"
JCHECK_KEY="$key" timeout -k 10 "$run_seconds" "$compiler" --batch -Q -l "$short_windows/jcheck.el" "$(cygpath -m "$manifest")" "$short_windows/.elc" \
    > "$object_dir/run.raw" 2> "$object_dir/run.err" < /dev/null
status=$?
tr -d '\r' < "$object_dir/run.raw" > "$object_dir/run.out"
grep -v -E '^\s*$' "$object_dir/run.out" | head -400
if [ -s "$object_dir/run.err" ]; then
    echo "Elisp standard error (first 40 lines):"
    tr -d '\r' < "$object_dir/run.err" | grep -v -E '^\s*$' | head -40
fi
[ "$status" = "0" ] || failed "emacs exit $status (124 = timeout after $run_seconds s)"
mapfile -t lines < <(grep -v -E '^\s*$' "$object_dir/run.out")
count="${#lines[@]}"
[ "$count" -ge 3 ] || failed "fewer than 3 output lines"
reports="$(grep -c -E '^Elisp static initializer [^ ]+ left exception ' "$object_dir/run.out")"
[ "${lines[count-3]}" = "Elisp errors: 0" ] || failed "the third last line is not 'Elisp errors: 0': ${lines[count-3]}"
[ "${lines[count-2]}" = "Elisp check key: $key" ] || failed "the second last line is not the key line of this run: ${lines[count-2]}"
[ "${lines[count-1]}" = "Elisp static initializers run: $to_run ($reports left an exception)" ] \
    || failed "the last line is not 'Elisp static initializers run: $to_run ($reports left an exception)': ${lines[count-1]}"
if grep -q -E '^Elisp (static initializer [^ ]+ crashed|load error|dependency load error|compile failed|compile error|unresolved field)' "$object_dir/run.out"; then
    failed "an error line"
fi
echo "Elisp checked: $artifact"
exit 0
