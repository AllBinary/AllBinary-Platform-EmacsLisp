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
;;;; package org.allbinary.animation.image

(defclass ImageArraySingletonAnimationInterfaceFactory (SingletonAnimationInterfaceFactory)
  ())

    
(defun ImageArraySingletonAnimationInterfaceFactory.jnew_1 (l_imageArray)
  (let ((this (make-instance 'ImageArraySingletonAnimationInterfaceFactory)))
    (ImageArraySingletonAnimationInterfaceFactory.jinit_1 this l_imageArray)
    this))

(defun ImageArraySingletonAnimationInterfaceFactory.jinit_1 (this l_imageArray)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SingletonAnimationInterfaceFactory" 1 this (ImageArrayAnimation.jnew_2 l_imageArray (AnimationBehavior.jm_getInstance_0))) nil)))
  this)
(JR.inheritStatics "ImageArraySingletonAnimationInterfaceFactory" "SingletonAnimationInterfaceFactory")


(JR.classPackage "ImageArraySingletonAnimationInterfaceFactory" "org.allbinary.animation.image")

