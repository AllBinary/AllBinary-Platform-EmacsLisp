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

(defclass SWTRunnableProcessor (SWTProcessor)
  ())

(defvar SWTRunnableProcessor.jcell_instanceR :jnone)
(defun SWTRunnableProcessor.jstatic_instanceR ()
  (when (eq SWTRunnableProcessor.jcell_instanceR :jnone) (setq SWTRunnableProcessor.jcell_instanceR nil) (setq SWTRunnableProcessor.jcell_instanceR (SWTRunnableProcessor.jnew_0)))
  SWTRunnableProcessor.jcell_instanceR)
(defun SWTRunnableProcessor.jset_instanceR (value) (setq SWTRunnableProcessor.jcell_instanceR value))
(gv-define-simple-setter SWTRunnableProcessor.jstatic_instanceR SWTRunnableProcessor.jset_instanceR)

    
(defun SWTRunnableProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SWTRunnableProcessor.jstatic_instanceR)))))

    
(defun SWTRunnableProcessor.jnew_0 ()
  (let ((this (make-instance 'SWTRunnableProcessor)))
    (SWTRunnableProcessor.jinit_0 this)
    this))

(defun SWTRunnableProcessor.jinit_0 (this)
  (JR.superInit "SWTProcessor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this SWTRunnableProcessor) l_display)
  (if (or (and l_display (with-no-warnings (cl-next-method-p)) (cl-find-class 'EclipseDisplay) (not (JR.instanceOf l_display 'EclipseDisplay)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_run_0 (JR.lexicalField this 'f_runnable))))))
(JR.inheritStatics "SWTRunnableProcessor" "SWTProcessor")


(JR.classPackage "SWTRunnableProcessor" "org.allbinary.emulator.swt")

