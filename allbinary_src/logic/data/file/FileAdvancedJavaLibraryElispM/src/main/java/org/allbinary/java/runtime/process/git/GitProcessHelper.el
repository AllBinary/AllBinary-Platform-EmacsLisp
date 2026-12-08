;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.java.runtime.process.git

;Do not use this instead just skip target, build, Application paths.
(defclass GitProcessHelper (JObject)
  ((f_trackedStrings :initform nil)))

(defvar GitProcessHelper.jcell_instance :jnone)
(defun GitProcessHelper.jstatic_instance ()
  (when (eq GitProcessHelper.jcell_instance :jnone) (setq GitProcessHelper.jcell_instance nil) (setq GitProcessHelper.jcell_instance (GitProcessHelper.jnew_0)))
  GitProcessHelper.jcell_instance)
(defun GitProcessHelper.jset_instance (value) (setq GitProcessHelper.jcell_instance value))
(gv-define-simple-setter GitProcessHelper.jstatic_instance GitProcessHelper.jset_instance)

    
(defun GitProcessHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GitProcessHelper.jstatic_instance)))))

    
(defun GitProcessHelper.jnew_0 ()
  (let ((this (make-instance 'GitProcessHelper)))
    (GitProcessHelper.jinit_0 this)
    this))

(defun GitProcessHelper.jinit_0 (this)
    (setf (slot-value this 'f_trackedStrings) (TrackedStrings.jm_getInstance_0))
  (let (l_logUtil l_commonStrings l_THIS_IS_SLOW)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_THIS_IS_SLOW "This is slow consider path exclusion instead")
        (jm_putF_3 l_logUtil l_THIS_IS_SLOW this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_trackedFiles_2) (cl-defgeneric jm_trackedFiles_2 (this p1 p2)))
(cl-defmethod jm_trackedFiles_2 ((this GitProcessHelper) l_rootAsString l_pathspec)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_trackedFiles_3 this l_rootAsString l_pathspec ".java")))))

    
(unless (fboundp 'jm_trackedFiles_3) (cl-defgeneric jm_trackedFiles_3 (this p1 p2 p3)))
(cl-defmethod jm_trackedFiles_3 ((this GitProcessHelper) l_rootAsString l_pathspec l_suffix)
  (let (l_process l_output l_exitCode l_files l_start l_relativePath l_index)
    (cl-block jreturn
        (setf l_process (jm_start_0 (jm_redirectError_1 (ProcessBuilder.jnew_7 (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_GIT_COMMAND) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_CHANGE_DIRECTORY_OPTION) l_rootAsString (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_LIST_FILES_COMMAND) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_PATHSPEC_SEPARATOR) l_pathspec) (slot-value (ProcessBuilder.jstatic_Redirect) 'f_INHERIT))))
        (setf l_output (jm_readAllBytes_0 (jm_getInputStream_0 l_process)))
        (setf l_exitCode (jm_waitFor_0 l_process))
        (if (/= l_exitCode 0)
            (progn
            (JR.throw (JR.newException "IllegalStateException" (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "git ls-files failed for ") l_rootAsString) " with exit code ") l_exitCode))))))
        (setf l_files (ArrayList.jnew_0))
        (setf l_start 0)
        (setf l_relativePath nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_output))
                (cl-block jcontinue
            (if (= (JR.i32 (aref l_output l_index)) 0)
                (progn
                (setf l_relativePath (JR.fromChars l_output l_start (JR.i32 (- l_index l_start)) (StandardCharsets.jstatic_UTF_8)))
                (if (JR.endsWith l_relativePath l_suffix)
                    (progn
                    (jm_add_1 l_files l_relativePath)))
                (setf l_start (JR.i32 (+ l_index 1))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_files))))

    
(unless (fboundp 'jm_isTracked_1) (cl-defgeneric jm_isTracked_1 (this p1)))
(cl-defmethod jm_isTracked_1 ((this GitProcessHelper) l_file)
  (let (l_nativeFile l_parentFile l_process)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_nativeFile (AbFileNativeUtil.jm_get_1 l_file))
            (setf l_parentFile (jm_getParentFile_0 l_nativeFile))
            (setf l_process (jm_start_0 (jm_redirectErrorStream_1 (ProcessBuilder.jnew_7 (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_GIT_COMMAND) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_CHANGE_DIRECTORY_OPTION) (jm_getPath_0 l_parentFile) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_LIST_FILES_COMMAND) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_ERROR_UNMATCH_OPTION) (slot-value (JR.lexicalField this 'f_trackedStrings) 'f_PATHSPEC_SEPARATOR) (jm_getName_0 l_nativeFile)) t)))
            (jm_readAllBytes_0 (jm_getInputStream_0 l_process))
            (cl-return-from jreturn (eq (jm_waitFor_0 l_process) 0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "GitProcessHelper" "org.allbinary.java.runtime.process.git")

