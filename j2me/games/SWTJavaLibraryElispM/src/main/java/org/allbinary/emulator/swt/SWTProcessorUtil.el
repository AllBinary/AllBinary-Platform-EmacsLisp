;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.emulator.swt

(defclass SWTProcessorUtil (JObject)
  ((f_swtProcessor :initform nil)))

(defvar SWTProcessorUtil.jcell_instance :jnone)
(defun SWTProcessorUtil.jstatic_instance ()
  (when (eq SWTProcessorUtil.jcell_instance :jnone) (setq SWTProcessorUtil.jcell_instance nil) (setq SWTProcessorUtil.jcell_instance (SWTProcessorUtil.jnew_0)))
  SWTProcessorUtil.jcell_instance)
(defun SWTProcessorUtil.jset_instance (value) (setq SWTProcessorUtil.jcell_instance value))
(gv-define-simple-setter SWTProcessorUtil.jstatic_instance SWTProcessorUtil.jset_instance)

(defun SWTProcessorUtil.jnew_0 ()
  (let ((this (make-instance 'SWTProcessorUtil)))
    (SWTProcessorUtil.jinit_0 this)
    this))

(defun SWTProcessorUtil.jinit_0 (this)
    (setf (slot-value this 'f_swtProcessor) (SWTProcessor.jm_getInstance_0))
  this)

    
(defun SWTProcessorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SWTProcessorUtil.jstatic_instance)))))


(JR.classPackage "SWTProcessorUtil" "org.allbinary.emulator.swt")

