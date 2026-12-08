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
;;;; package org.allbinary.animation

(defclass RotationAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote RotationAnimationInterface) (quote (IndexedAnimationInterface DirectionalInterface )))

(defun RotationAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'RotationAnimationInterface)))
    (RotationAnimationInterface.jinit_0 this)
    this))

(defun RotationAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAngleInfoP_0) (cl-defgeneric jm_getAngleInfoP_0 (this)))
(cl-defmethod jm_getAngleInfoP_0 ((this RotationAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAngleInfoP")))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this RotationAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "nextRotation")))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this RotationAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "previousRotation")))
(JR.inheritStatics "RotationAnimationInterface" "IndexedAnimationInterface")
(JR.inheritStatics "RotationAnimationInterface" "DirectionalInterface")


(JR.classPackage "RotationAnimationInterface" "org.allbinary.animation")

