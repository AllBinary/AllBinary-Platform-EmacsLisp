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
# (Class.jclinit and every Class.jstatic_x getter), printing "Elisp static initializers run: N (K left an exception)" and a
# line for each one that left a Java exception (reset).
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# flags: the run's timeout in seconds

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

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

if [ ! -d "$source_dir" ]; then
    echo "No Emacs Lisp sources: $source_dir"
    exit 0
fi
rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$tree"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant and its No*/Null*/None* stub) is only told apart there
cp -R "$source_dir/." "$output_dir/modules/$artifact/"
(cd "$runtime_dir" && find . -type f -name '*.el' | sed 's|^\./||' | sort) > "$object_dir/runtime-files.txt"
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
( cd "$source_dir" && find . -type f -name '*.el' | sed 's|^\./||' | sort ) > "$object_dir/project-files.txt"
sed 's|.*/||' "$object_dir/project-files.txt" > "$object_dir/project-names.txt"
echo "Emacs Lisp files: $(wc -l < "$object_dir/project-files.txt")"

# A Windows program can not open a path over 260 characters, which a deep project folder plus a deep package reaches,
# so the check runs in a short temporary copy of the tree
short_tree="$(mktemp -d /tmp/elispXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
cp -R "$tree/." "$short_tree/"
cd "$short_tree" || exit 1
short_windows="$(cygpath -m "$short_tree")"
# The manifest: R runtime files, D dependency files (one per simple name: an org/allbinary one first; none with the name of
# a project file), P project files
manifest="$object_dir/manifest.txt"
find . -type f -name '*.el' ! -name 'jcheck.el' | sed 's|^\./||' \
    | awk -v runtimeFiles="$object_dir/runtime-files.txt" -v projectFiles="$object_dir/project-files.txt" \
          -v projectNames="$object_dir/project-names.txt" -v skipped="$object_dir/duplicate-classes.txt" -v root="$short_windows" '
        BEGIN {
            while ((getline line < runtimeFiles) > 0) runtime[line] = 1
            while ((getline line < projectFiles) > 0) project[line] = 1
            while ((getline line < projectNames) > 0) names[line] = 1
        }
        {
            if ($0 in project) { print "P " root "/" $0; next }
            if ($0 in runtime) { print "R " root "/" $0; next }
            print ($0 ~ /^org\/allbinary\// ? 0 : 1) "\t" $0 > "/dev/stderr"
        }' 2> "$object_dir/dependency-candidates.txt" > "$manifest"
sort -t "$(printf '\t')" -k1,1 -k2,2 "$object_dir/dependency-candidates.txt" | cut -f2 \
    | awk -F/ -v skipped="$object_dir/duplicate-classes.txt" -v projectNames="$object_dir/project-names.txt" -v root="$short_windows" '
        BEGIN { while ((getline line < projectNames) > 0) names[line] = 1 }
        { if (($NF in names) || seen[$NF]++) print > skipped; else print "D " root "/" $0 }' >> "$manifest"
if [ -s "$object_dir/duplicate-classes.txt" ]; then
    echo "Emacs Lisp dependency files not loaded (same simple name as a loaded or project file): $(wc -l < "$object_dir/duplicate-classes.txt")"
fi

output="$(timeout "$run_seconds" "$compiler" --batch -Q -l "$short_windows/jcheck.el" "$(cygpath -m "$manifest")" "$(cygpath -m "$object_dir/elc")" 2>&1 < /dev/null)"
status=$?
echo "$output" | grep -v -E '^\s*$' | head -400
if [ "$status" = "0" ] && echo "$output" | grep -q '^Elisp static initializers run: '; then
    echo "Elisp checked: $artifact"
    exit 0
fi
echo "Elisp check exit $status"
echo "Elisp build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
