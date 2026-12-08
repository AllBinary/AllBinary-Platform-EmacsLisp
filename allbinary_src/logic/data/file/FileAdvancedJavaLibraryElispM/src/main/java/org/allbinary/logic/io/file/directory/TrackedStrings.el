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
;;;; package org.allbinary.logic.io.file.directory

(defclass TrackedStrings (JObject)
  ((f_TARGET_PATH_WINDOWS :initform nil)
   (f_TARGET_PATH_UNIX :initform nil)
   (f_HTML_TEMP :initform nil)
   (f_APPLICATION :initform nil)
   (f_APP :initform nil)
   (f_GIT_COMMAND :initform nil)
   (f_CHANGE_DIRECTORY_OPTION :initform nil)
   (f_LIST_FILES_COMMAND :initform nil)
   (f_ERROR_UNMATCH_OPTION :initform nil)
   (f_PATHSPEC_SEPARATOR :initform nil)
   (f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE :initform nil)))

(defvar TrackedStrings.jcell_instance :jnone)
(defun TrackedStrings.jstatic_instance ()
  (when (eq TrackedStrings.jcell_instance :jnone) (setq TrackedStrings.jcell_instance nil) (setq TrackedStrings.jcell_instance (TrackedStrings.jnew_0)))
  TrackedStrings.jcell_instance)
(defun TrackedStrings.jset_instance (value) (setq TrackedStrings.jcell_instance value))
(gv-define-simple-setter TrackedStrings.jstatic_instance TrackedStrings.jset_instance)

(defun TrackedStrings.jnew_0 ()
  (let ((this (make-instance 'TrackedStrings)))
    (TrackedStrings.jinit_0 this)
    this))

(defun TrackedStrings.jinit_0 (this)
    (setf (slot-value this 'f_TARGET_PATH_WINDOWS) (JR.unescape "\\\\target\\\\"))
    (setf (slot-value this 'f_TARGET_PATH_UNIX) "/target/")
    (setf (slot-value this 'f_HTML_TEMP) "HTMLTemp")
    (setf (slot-value this 'f_APPLICATION) "Application")
    (setf (slot-value this 'f_APP) (JR.unescape "\\\\app"))
    (setf (slot-value this 'f_GIT_COMMAND) "git")
    (setf (slot-value this 'f_CHANGE_DIRECTORY_OPTION) "-C")
    (setf (slot-value this 'f_LIST_FILES_COMMAND) "ls-files")
    (setf (slot-value this 'f_ERROR_UNMATCH_OPTION) "--error-unmatch")
    (setf (slot-value this 'f_PATHSPEC_SEPARATOR) "--")
    (setf (slot-value this 'f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE) "-z")
  this)

    
(defun TrackedStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackedStrings.jstatic_instance)))))


(JR.classPackage "TrackedStrings" "org.allbinary.logic.io.file.directory")

