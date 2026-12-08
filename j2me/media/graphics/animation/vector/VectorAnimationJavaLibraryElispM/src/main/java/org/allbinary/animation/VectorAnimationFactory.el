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

(defclass VectorAnimationFactory (JObject)
  ())

(JR.registerInterfaces (quote VectorAnimationFactory) (quote (VectorAnimationFactoryInterface )))

(defun VectorAnimationFactory.jnew_0 ()
  (let ((this (make-instance 'VectorAnimationFactory)))
    (VectorAnimationFactory.jinit_0 this)
    this))

(defun VectorAnimationFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this VectorAnimationFactory) l_points l_basicColor)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (VectorAnimation.jnew_3 l_points l_basicColor (AnimationBehavior.jm_getInstance_0))))))
(JR.inheritStatics "VectorAnimationFactory" "VectorAnimationFactoryInterface")


(JR.classPackage "VectorAnimationFactory" "org.allbinary.animation")

