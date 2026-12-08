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

(defclass FilePathData (JObject)
  ((f_SEPARATORCHAR :initform 0)
   (f_PATH_START :initform nil)))

(defvar FilePathData.jcell_instance :jnone)
(defun FilePathData.jstatic_instance ()
  (when (eq FilePathData.jcell_instance :jnone) (setq FilePathData.jcell_instance nil) (setq FilePathData.jcell_instance (FilePathData.jnew_0)))
  FilePathData.jcell_instance)
(defun FilePathData.jset_instance (value) (setq FilePathData.jcell_instance value))
(gv-define-simple-setter FilePathData.jstatic_instance FilePathData.jset_instance)

    
(defun FilePathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FilePathData.jstatic_instance)))))

    
(defun FilePathData.jnew_0 ()
  (let ((this (make-instance 'FilePathData)))
    (FilePathData.jinit_0 this)
    this))

(defun FilePathData.jinit_0 (this)
    (setf (slot-value this 'f_SEPARATORCHAR) 92)
    (setf (slot-value this 'f_PATH_START) (JR.unescape "\\\\\\\\"))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "FilePathData" "org.allbinary.logic.io.file")

