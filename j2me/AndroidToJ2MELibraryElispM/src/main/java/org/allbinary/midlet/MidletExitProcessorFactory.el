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
;;;; package org.allbinary.midlet

(defclass MidletExitProcessorFactory (JObject)
  ())

(defvar MidletExitProcessorFactory.jcell_instance :jnone)
(defun MidletExitProcessorFactory.jstatic_instance ()
  (when (eq MidletExitProcessorFactory.jcell_instance :jnone) (setq MidletExitProcessorFactory.jcell_instance nil) (setq MidletExitProcessorFactory.jcell_instance (MidletExitProcessorFactory.jnew_0)))
  MidletExitProcessorFactory.jcell_instance)
(defun MidletExitProcessorFactory.jset_instance (value) (setq MidletExitProcessorFactory.jcell_instance value))
(gv-define-simple-setter MidletExitProcessorFactory.jstatic_instance MidletExitProcessorFactory.jset_instance)

(defun MidletExitProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'MidletExitProcessorFactory)))
    (MidletExitProcessorFactory.jinit_0 this)
    this))

(defun MidletExitProcessorFactory.jinit_0 (this)
  this)

    
(defun MidletExitProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MidletExitProcessorFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getExitInstance_1) (cl-defgeneric jm_getExitInstance_1 (this p1)))
(cl-defmethod jm_getExitInstance_1 ((this MidletExitProcessorFactory) l_midlet)
  (let ()
    (cl-block jreturn
        (if (or (AppletUtil.jm_isAppletLoader_1 l_midlet) (J2MEUtil.jm_isJ2ME_0))
            (progn
            (cl-return-from jreturn (Processor.jm_getInstance_0)))
            (progn
            (cl-return-from jreturn (MidletExitProcessor.jnew_1 l_midlet)))))))


(JR.classPackage "MidletExitProcessorFactory" "org.allbinary.midlet")

