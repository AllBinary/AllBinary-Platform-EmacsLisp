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
;;;; package org.allbinary.logic.system.hardware.components.linux

(defclass MachineAccessControlAddress (JObject)
  ())

(JR.registerInterfaces (quote MachineAccessControlAddress) (quote (HardwareComponentInterface MachineAccessControlAddressInterface )))

    
(defun MachineAccessControlAddress.jnew_0 ()
  (let ((this (make-instance 'MachineAccessControlAddress)))
    (MachineAccessControlAddress.jinit_0 this)
    this))

(defun MachineAccessControlAddress.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this MachineAccessControlAddress) l_componentInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MachineAccessControlAddress))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "MachineAccessControlAddress" "HardwareComponentInterface")
(JR.inheritStatics "MachineAccessControlAddress" "MachineAccessControlAddressInterface")


(JR.classPackage "MachineAccessControlAddress" "org.allbinary.logic.system.hardware.components.linux")

