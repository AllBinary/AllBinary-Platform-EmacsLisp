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

(defclass SequentialAnimationInterface (JObject)
  ())

(JR.registerInterfaces (quote SequentialAnimationInterface) (quote (AnimationInterface SequenceInterface )))

(defun SequentialAnimationInterface.jnew_0 ()
  (let ((this (make-instance 'SequentialAnimationInterface)))
    (SequentialAnimationInterface.jinit_0 this)
    this))

(defun SequentialAnimationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this SequentialAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSize")))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this SequentialAnimationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "previousFrame")))
(JR.inheritStatics "SequentialAnimationInterface" "AnimationInterface")
(JR.inheritStatics "SequentialAnimationInterface" "SequenceInterface")


(JR.classPackage "SequentialAnimationInterface" "org.allbinary.animation")

