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
;;;; package org.allbinary.logic.control.contraints

(defclass MinMaxDoubleConstraintInterface (JObject)
  ())

(defun MinMaxDoubleConstraintInterface.jnew_0 ()
  (let ((this (make-instance 'MinMaxDoubleConstraintInterface)))
    (MinMaxDoubleConstraintInterface.jinit_0 this)
    this))

(defun MinMaxDoubleConstraintInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMax_0) (cl-defgeneric jm_getMax_0 (this)))
(cl-defmethod jm_getMax_0 ((this MinMaxDoubleConstraintInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMax")))

    
(unless (fboundp 'jm_getMin_0) (cl-defgeneric jm_getMin_0 (this)))
(cl-defmethod jm_getMin_0 ((this MinMaxDoubleConstraintInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMin")))

    
(unless (fboundp 'jm_setMax_1) (cl-defgeneric jm_setMax_1 (this p1)))
(cl-defmethod jm_setMax_1 ((this MinMaxDoubleConstraintInterface) l_max)
  (JR.throw (JR.newException "AbstractMethodError" "setMax")))

    
(unless (fboundp 'jm_setMin_1) (cl-defgeneric jm_setMin_1 (this p1)))
(cl-defmethod jm_setMin_1 ((this MinMaxDoubleConstraintInterface) l_min)
  (JR.throw (JR.newException "AbstractMethodError" "setMin")))


(JR.classPackage "MinMaxDoubleConstraintInterface" "org.allbinary.logic.control.contraints")

