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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass ProgressEndListener (JObject)
  ())

(defvar ProgressEndListener.jcell_instance :jnone)
(defun ProgressEndListener.jstatic_instance ()
  (when (eq ProgressEndListener.jcell_instance :jnone) (setq ProgressEndListener.jcell_instance nil) (setq ProgressEndListener.jcell_instance (ProgressEndListener.jnew_0)))
  ProgressEndListener.jcell_instance)
(defun ProgressEndListener.jset_instance (value) (setq ProgressEndListener.jcell_instance value))
(gv-define-simple-setter ProgressEndListener.jstatic_instance ProgressEndListener.jset_instance)

(defun ProgressEndListener.jnew_0 ()
  (let ((this (make-instance 'ProgressEndListener)))
    (ProgressEndListener.jinit_0 this)
    this))

(defun ProgressEndListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEndEvent_0) (cl-defgeneric jm_onEndEvent_0 (this)))
(cl-defmethod jm_onEndEvent_0 ((this ProgressEndListener))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ProgressEndListener" "org.allbinary.graphics.canvas.transition.progress")

