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
;;;; package org.allbinary.animation.special

(defclass SpecialAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote SpecialAnimationInterface) (quote (IndexedAnimationInterface )))

(defun SpecialAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'SpecialAnimationInterface)))
    (SpecialAnimationInterface.jinit_0 this)
    this))

(defun SpecialAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setLastFrame_0) (cl-defgeneric jm_setLastFrame_0 (this)))
(cl-defmethod jm_setLastFrame_0 ((this SpecialAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "setLastFrame")))

    
(unless (fboundp 'jm_isComplete_0) (cl-defgeneric jm_isComplete_0 (this)))
(cl-defmethod jm_isComplete_0 ((this SpecialAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isComplete")))
(JR.inheritStatics "SpecialAnimationInterface" "IndexedAnimationInterface")


(JR.classPackage "SpecialAnimationInterface" "org.allbinary.animation.special")

