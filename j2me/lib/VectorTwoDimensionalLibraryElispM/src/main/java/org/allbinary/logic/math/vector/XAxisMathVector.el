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
;;;; package org.allbinary.logic.math.vector

(defclass XAxisMathVector (MathVector)
  ())

    
(defun XAxisMathVector.jnew_2 (l_magnitudeBasicDecimal l_direction)
  (let ((this (make-instance 'XAxisMathVector)))
    (XAxisMathVector.jinit_2 this l_magnitudeBasicDecimal l_direction)
    this))

(defun XAxisMathVector.jinit_2 (this l_magnitudeBasicDecimal l_direction)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MathVector" 2 this l_magnitudeBasicDecimal l_direction) nil)
        (jm_calculate_0 this)))
  this)

    
(unless (fboundp 'jm_calculate_0) (cl-defgeneric jm_calculate_0 (this)))
(cl-defmethod jm_calculate_0 ((this XAxisMathVector))
  (let (l_result)
    (cl-block jreturn
        (setf l_result (YAxisMathVectorUtil.jm_calculate_2 (jm_getUnscaled_0 (jm_getMagnitude_0 this)) (jm_getDirection_0 this)))
        (setf (JR.lexicalField this 'f_resultBasicDecimal) (BasicDecimal.jnew_1 l_result)))))
(JR.inheritStatics "XAxisMathVector" "MathVector")


(JR.classPackage "XAxisMathVector" "org.allbinary.logic.math.vector")

