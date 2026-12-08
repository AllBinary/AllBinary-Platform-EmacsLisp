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

(defclass TwoDimensionalConstraint (JObject)
  ((f_widthSizeConstraintInterface :initform nil)
   (f_heightSizeConstraintInterface :initform nil)))

(JR.registerInterfaces (quote TwoDimensionalConstraint) (quote (TwoDimensionalConstraintInterface )))

    
(defun TwoDimensionalConstraint.jnew_1 (l_node)
  (let ((this (make-instance 'TwoDimensionalConstraint)))
    (TwoDimensionalConstraint.jinit_1 this l_node)
    this))

(defun TwoDimensionalConstraint.jinit_1 (this l_node)
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this TwoDimensionalConstraint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_heightSizeConstraintInterface)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this TwoDimensionalConstraint))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_widthSizeConstraintInterface)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this TwoDimensionalConstraint) l_heightSizeConstraintInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_heightSizeConstraintInterface) l_heightSizeConstraintInterface))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this TwoDimensionalConstraint) l_widthSizeConstraintInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_widthSizeConstraintInterface) l_widthSizeConstraintInterface))))
(JR.inheritStatics "TwoDimensionalConstraint" "TwoDimensionalConstraintInterface")


(JR.classPackage "TwoDimensionalConstraint" "org.allbinary.logic.control.contraints.size")

