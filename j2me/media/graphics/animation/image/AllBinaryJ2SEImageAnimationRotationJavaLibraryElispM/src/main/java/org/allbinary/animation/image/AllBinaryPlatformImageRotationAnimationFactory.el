;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass AllBinaryPlatformImageRotationAnimationFactory (AllBinaryJ2SEImageRotationAnimationFactory)
  ())

    
(defun AllBinaryPlatformImageRotationAnimationFactory.jnew_6 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ((this (make-instance 'AllBinaryPlatformImageRotationAnimationFactory)))
    (AllBinaryPlatformImageRotationAnimationFactory.jinit_6 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
    this))

(defun AllBinaryPlatformImageRotationAnimationFactory.jinit_6 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryJ2SEImageRotationAnimationFactory" 6 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation) nil)))
  this)
(JR.inheritStatics "AllBinaryPlatformImageRotationAnimationFactory" "AllBinaryJ2SEImageRotationAnimationFactory")


(JR.classPackage "AllBinaryPlatformImageRotationAnimationFactory" "org.allbinary.animation.image")

