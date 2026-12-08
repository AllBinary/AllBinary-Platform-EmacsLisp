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

(defclass MathVectorInterface (JObject)
  ())

(defun MathVectorInterface.jnew_0 ()
  (let ((this (make-instance 'MathVectorInterface)))
    (MathVectorInterface.jinit_0 this)
    this))

(defun MathVectorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDirection_0) (cl-defgeneric jm_getDirection_0 (this)))
(cl-defmethod jm_getDirection_0 ((this MathVectorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDirection")))

    
(unless (fboundp 'jm_getMagnitude_0) (cl-defgeneric jm_getMagnitude_0 (this)))
(cl-defmethod jm_getMagnitude_0 ((this MathVectorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMagnitude")))

    
(unless (fboundp 'jm_getResult_0) (cl-defgeneric jm_getResult_0 (this)))
(cl-defmethod jm_getResult_0 ((this MathVectorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getResult")))


(JR.classPackage "MathVectorInterface" "org.allbinary.logic.math.vector")

