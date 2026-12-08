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
;;;; package org.allbinary.logic.system.hardware

(defclass HardwareInterface (JObject)
  ())

(defun HardwareInterface.jnew_0 ()
  (let ((this (make-instance 'HardwareInterface)))
    (HardwareInterface.jinit_0 this)
    this))

(defun HardwareInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this HardwareInterface) l_index)
  (JR.throw (JR.newException "AbstractMethodError" "getComponent")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this HardwareInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this HardwareInterface) l_hardwareInterface)
  (JR.throw (JR.newException "AbstractMethodError" "compareTo")))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this HardwareInterface) l_hardwareInterface)
  (JR.throw (JR.newException "AbstractMethodError" "difference")))


(JR.classPackage "HardwareInterface" "org.allbinary.logic.system.hardware")

