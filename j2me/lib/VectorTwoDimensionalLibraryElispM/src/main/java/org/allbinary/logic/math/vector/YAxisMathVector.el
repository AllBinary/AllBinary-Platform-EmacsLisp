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

(defclass YAxisMathVector (MathVector)
  ())

    
(defun YAxisMathVector.jnew_2 (l_magnitudeBasicDecimal l_direction)
  (let ((this (make-instance 'YAxisMathVector)))
    (YAxisMathVector.jinit_2 this l_magnitudeBasicDecimal l_direction)
    this))

(defun YAxisMathVector.jinit_2 (this l_magnitudeBasicDecimal l_direction)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MathVector" 2 this l_magnitudeBasicDecimal l_direction) nil)
        (jm_calculate_0 this)))
  this)

    
(unless (fboundp 'jm_getResult_0) (cl-defgeneric jm_getResult_0 (this)))
(cl-defmethod jm_getResult_0 ((this YAxisMathVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resultBasicDecimal)))))

    
(unless (fboundp 'jm_calculate_0) (cl-defgeneric jm_calculate_0 (this)))
(cl-defmethod jm_calculate_0 ((this YAxisMathVector))
  (let (l_result)
    (cl-block jreturn
        (setf l_result (YAxisMathVectorUtil.jm_calculate_2 (jm_getUnscaled_0 (jm_getMagnitude_0 this)) (jm_getDirection_0 this)))
        (setf (JR.lexicalField this 'f_resultBasicDecimal) (BasicDecimal.jnew_1 l_result)))))
(JR.inheritStatics "YAxisMathVector" "MathVector")


(JR.classPackage "YAxisMathVector" "org.allbinary.logic.math.vector")

