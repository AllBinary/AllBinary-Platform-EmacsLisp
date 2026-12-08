;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.logic.system.hardware.components.interfaces

(defclass NoHardwareComponent (JObject)
  ())

(JR.registerInterfaces (quote NoHardwareComponent) (quote (HardwareComponentInterface )))

(defvar NoHardwareComponent.jcell_instance :jnone)
(defun NoHardwareComponent.jstatic_instance ()
  (when (eq NoHardwareComponent.jcell_instance :jnone) (setq NoHardwareComponent.jcell_instance nil) (setq NoHardwareComponent.jcell_instance (NoHardwareComponent.jnew_0)))
  NoHardwareComponent.jcell_instance)
(defun NoHardwareComponent.jset_instance (value) (setq NoHardwareComponent.jcell_instance value))
(gv-define-simple-setter NoHardwareComponent.jstatic_instance NoHardwareComponent.jset_instance)

(defun NoHardwareComponent.jnew_0 ()
  (let ((this (make-instance 'NoHardwareComponent)))
    (NoHardwareComponent.jinit_0 this)
    this))

(defun NoHardwareComponent.jinit_0 (this)
  this)

    
(defun NoHardwareComponent.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoHardwareComponent.jstatic_instance)))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this NoHardwareComponent) l_componentInterface)
  (let ()
    (cl-block jreturn
        (if (eq this l_componentInterface)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this NoHardwareComponent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))))
(JR.inheritStatics "NoHardwareComponent" "HardwareComponentInterface")


(JR.classPackage "NoHardwareComponent" "org.allbinary.logic.system.hardware.components.interfaces")

