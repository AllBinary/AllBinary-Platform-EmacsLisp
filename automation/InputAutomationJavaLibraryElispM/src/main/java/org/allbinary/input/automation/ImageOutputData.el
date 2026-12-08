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
;;;; package org.allbinary.input.automation

(defclass ImageOutputData (JObject)
  ())

(defvar ImageOutputData.jcell_SAVE_PATH :jnone)
(defun ImageOutputData.jstatic_SAVE_PATH ()
  (when (eq ImageOutputData.jcell_SAVE_PATH :jnone) (setq ImageOutputData.jcell_SAVE_PATH nil) (setq ImageOutputData.jcell_SAVE_PATH (jm_toString_0 (jm_appendchar_1 (jm_append_1 (jm_appendchar_1 (jm_append_1 (StringMaker.jnew_0) (System.jm_getProperty_1 "user.dir")) (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR)) "saves") (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR)))))
  ImageOutputData.jcell_SAVE_PATH)
(defun ImageOutputData.jset_SAVE_PATH (value) (setq ImageOutputData.jcell_SAVE_PATH value))
(gv-define-simple-setter ImageOutputData.jstatic_SAVE_PATH ImageOutputData.jset_SAVE_PATH)

    
(defun ImageOutputData.jnew_0 ()
  (let ((this (make-instance 'ImageOutputData)))
    (ImageOutputData.jinit_0 this)
    this))

(defun ImageOutputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ImageOutputData" "org.allbinary.input.automation")

