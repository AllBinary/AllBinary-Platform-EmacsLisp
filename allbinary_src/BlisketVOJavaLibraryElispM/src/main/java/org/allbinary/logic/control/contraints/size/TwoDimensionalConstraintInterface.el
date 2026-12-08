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
;;;; package org.allbinary.logic.control.contraints.size

(defclass TwoDimensionalConstraintInterface (JObject)
  ())

(defun TwoDimensionalConstraintInterface.jnew_0 ()
  (let ((this (make-instance 'TwoDimensionalConstraintInterface)))
    (TwoDimensionalConstraintInterface.jinit_0 this)
    this))

(defun TwoDimensionalConstraintInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this TwoDimensionalConstraintInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHeight")))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this TwoDimensionalConstraintInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWidth")))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this TwoDimensionalConstraintInterface) l_heightSizeConstraintInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setHeight")))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this TwoDimensionalConstraintInterface) l_widthSizeConstraintInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setWidth")))


(JR.classPackage "TwoDimensionalConstraintInterface" "org.allbinary.logic.control.contraints.size")

