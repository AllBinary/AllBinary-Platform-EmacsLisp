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
;;;; package org.allbinary.logic.system.hardware.components.interfaces

(defclass HardwareComponentInterface (JObject)
  ())

(defun HardwareComponentInterface.jnew_0 ()
  (let ((this (make-instance 'HardwareComponentInterface)))
    (HardwareComponentInterface.jinit_0 this)
    this))

(defun HardwareComponentInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this HardwareComponentInterface) l_componentInterface)
  (JR.throw (JR.newException "AbstractMethodError" "compareTo")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HardwareComponentInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "HardwareComponentInterface" "org.allbinary.logic.system.hardware.components.interfaces")

