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

(defclass TimedVectorAnimationFactory (JObject)
  ())

(JR.registerInterfaces (quote TimedVectorAnimationFactory) (quote (VectorAnimationFactoryInterface )))

(defun TimedVectorAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'TimedVectorAnimationFactory)))
    (TimedVectorAnimationFactory.jinit_0 this)
    this))

(defun TimedVectorAnimationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TimedVectorAnimationFactory) l_points l_basicColor)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TimedVectorAnimation.jnew_3 l_points l_basicColor (AnimationBehavior.jm_getInstance_0))))))
(JR.inheritStatics "TimedVectorAnimationFactory" "VectorAnimationFactoryInterface")


(JR.classPackage "TimedVectorAnimationFactory" "org.allbinary.animation")

