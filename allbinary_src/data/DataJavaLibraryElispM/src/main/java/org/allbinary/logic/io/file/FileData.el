;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.logic.io.file

(defclass FileData (JObject)
  ((f_NAME :initform nil)
   (f_ISFILE :initform nil)
   (f_ISDIRECTORY :initform nil)
   (f_ISHIDDEN :initform nil)
   (f_ISABSOLUTE :initform nil)
   (f_ROOT_NAME :initform nil)
   (f_PATH :initform nil)
   (f_ABSOLUTE_PATH :initform nil)
   (f_CANONICAL_PATH :initform nil)
   (f_PARENT :initform nil)
   (f_MINLEN :initform 0)
   (f_MAXLEN :initform 0)
   (f_MAXIMAGEFILESIZE :initform 0)
   (f_MINIMAGEFILESIZE :initform 0)
   (f_MAXDOWNLOADABLEFILESIZE :initform 0)
   (f_MINDOWNLOADABLEFILESIZE :initform 0)))

(defvar FileData.jcell_instance :jnone)
(defun FileData.jstatic_instance ()
  (when (eq FileData.jcell_instance :jnone) (setq FileData.jcell_instance nil) (setq FileData.jcell_instance (FileData.jnew_0)))
  FileData.jcell_instance)
(defun FileData.jset_instance (value) (setq FileData.jcell_instance value))
(gv-define-simple-setter FileData.jstatic_instance FileData.jset_instance)

    
(defun FileData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileData.jstatic_instance)))))

    
(defun FileData.jnew_0 ()
  (let ((this (make-instance 'FileData)))
    (FileData.jinit_0 this)
    this))

(defun FileData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "FILE_NAME")
    (setf (slot-value this 'f_ISFILE) "FILE_ISFILE")
    (setf (slot-value this 'f_ISDIRECTORY) "FILE_ISDIRECTORY")
    (setf (slot-value this 'f_ISHIDDEN) "FILE_ISHIDDEN")
    (setf (slot-value this 'f_ISABSOLUTE) "FILE_ISABSOLUTE")
    (setf (slot-value this 'f_ROOT_NAME) "FILE_ROOT_NAME")
    (setf (slot-value this 'f_PATH) "FILE_PATH")
    (setf (slot-value this 'f_ABSOLUTE_PATH) "FILE_ABSOLUTE_PATH")
    (setf (slot-value this 'f_CANONICAL_PATH) "FILE_CANONICAL_PATH")
    (setf (slot-value this 'f_PARENT) "FILE_PARENT")
    (setf (slot-value this 'f_MINLEN) 1)
    (setf (slot-value this 'f_MAXLEN) 120)
    (setf (slot-value this 'f_MAXIMAGEFILESIZE) 1048576)
    (setf (slot-value this 'f_MINIMAGEFILESIZE) 32)
    (setf (slot-value this 'f_MAXDOWNLOADABLEFILESIZE) (JR.i32 (* 1048576 20)))
    (setf (slot-value this 'f_MINDOWNLOADABLEFILESIZE) 1)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "FileData" "org.allbinary.logic.io.file")

