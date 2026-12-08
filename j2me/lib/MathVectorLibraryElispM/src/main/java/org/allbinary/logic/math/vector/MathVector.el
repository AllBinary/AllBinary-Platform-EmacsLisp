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

(defclass MathVector (JObject)
  ((f_magnitudeBasicDecimal :initform nil)
   (f_direction :initform 0)
   (f_resultBasicDecimal :initform nil)))

(JR.registerInterfaces (quote MathVector) (quote (MathVectorInterface )))

    
(defun MathVector.jnew_2 (l_magnitudeBasicDecimal l_direction)
  (let ((this (make-instance 'MathVector)))
    (MathVector.jinit_2 this l_magnitudeBasicDecimal l_direction)
    this))

(defun MathVector.jinit_2 (this l_magnitudeBasicDecimal l_direction)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_magnitudeBasicDecimal) l_magnitudeBasicDecimal)
        (setf (JR.lexicalField this 'f_direction) l_direction)))
  this)

    
(unless (fboundp 'jm_getMagnitude_0) (cl-defgeneric jm_getMagnitude_0 (this)))
(cl-defmethod jm_getMagnitude_0 ((this MathVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_magnitudeBasicDecimal)))))

    
(unless (fboundp 'jm_getDirection_0) (cl-defgeneric jm_getDirection_0 (this)))
(cl-defmethod jm_getDirection_0 ((this MathVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_direction)))))

    
(unless (fboundp 'jm_getResult_0) (cl-defgeneric jm_getResult_0 (this)))
(cl-defmethod jm_getResult_0 ((this MathVector))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resultBasicDecimal)))))
(JR.inheritStatics "MathVector" "MathVectorInterface")


(JR.classPackage "MathVector" "org.allbinary.logic.math.vector")

