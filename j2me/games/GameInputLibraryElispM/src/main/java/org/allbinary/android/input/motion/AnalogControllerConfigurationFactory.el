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
;;;; package org.allbinary.android.input.motion

(defclass AnalogControllerConfigurationFactory (JObject)
  ((f_SCALE_FACTOR :initform 0)
   (f_SCALE_VALUE :initform 0)
   (f_available :initform nil)
   (f_analogControllerConfigurationEvent :initform nil)))

(defvar AnalogControllerConfigurationFactory.jcell_instance :jnone)
(defun AnalogControllerConfigurationFactory.jstatic_instance ()
  (when (eq AnalogControllerConfigurationFactory.jcell_instance :jnone) (setq AnalogControllerConfigurationFactory.jcell_instance nil) (setq AnalogControllerConfigurationFactory.jcell_instance (AnalogControllerConfigurationFactory.jnew_0)))
  AnalogControllerConfigurationFactory.jcell_instance)
(defun AnalogControllerConfigurationFactory.jset_instance (value) (setq AnalogControllerConfigurationFactory.jcell_instance value))
(gv-define-simple-setter AnalogControllerConfigurationFactory.jstatic_instance AnalogControllerConfigurationFactory.jset_instance)

    
(defun AnalogControllerConfigurationFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AnalogControllerConfigurationFactory.jstatic_instance)))))

    
(defun AnalogControllerConfigurationFactory.jnew_0 ()
  (let ((this (make-instance 'AnalogControllerConfigurationFactory)))
    (AnalogControllerConfigurationFactory.jinit_0 this)
    this))

(defun AnalogControllerConfigurationFactory.jinit_0 (this)
    (setf (slot-value this 'f_SCALE_FACTOR) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_FACTOR))
    (setf (slot-value this 'f_SCALE_VALUE) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_VALUE))
    
    (setf (slot-value this 'f_analogControllerConfigurationEvent) (AnalogControllerConfigurationEvent.jnew_1 this))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isAvailable_0) (cl-defgeneric jm_isAvailable_0 (this)))
(cl-defmethod jm_isAvailable_0 ((this AnalogControllerConfigurationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_available)))))

    
(unless (fboundp 'jm_setAvailable_1) (cl-defgeneric jm_setAvailable_1 (this p1)))
(cl-defmethod jm_setAvailable_1 ((this AnalogControllerConfigurationFactory) l_available)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_available) l_available)
        (jm_fireEvent_1 (AnalogControllerConfigurationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_analogControllerConfigurationEvent)))))


(JR.classPackage "AnalogControllerConfigurationFactory" "org.allbinary.android.input.motion")

