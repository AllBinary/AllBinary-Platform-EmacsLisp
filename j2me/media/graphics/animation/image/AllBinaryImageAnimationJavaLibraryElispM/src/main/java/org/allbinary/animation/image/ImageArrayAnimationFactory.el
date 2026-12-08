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

(defclass ImageArrayAnimationFactory (JObject)
  ((f_dx :initform 0)
   (f_dy :initform 0)
   (f_imageArray :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote ImageArrayAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun ImageArrayAnimationFactory.jnew_4 (l_imageArray l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'ImageArrayAnimationFactory)))
    (ImageArrayAnimationFactory.jinit_4 this l_imageArray l_dx l_dy l_animationBehaviorFactory)
    this))

(defun ImageArrayAnimationFactory.jinit_4 (this l_imageArray l_dx l_dy l_animationBehaviorFactory)
    (setf (slot-value this 'f_dx) 0)
    (setf (slot-value this 'f_dy) 0)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ImageArrayAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (if (or (/= (JR.lexicalField this 'f_dx) 0) (/= (JR.lexicalField this 'f_dy) 0))
            (progn
            (cl-return-from jreturn (AdjustedImageArrayAnimation.jnew_4 (JR.lexicalField this 'f_imageArray) (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (ImageArrayAnimation.jnew_2 (JR.lexicalField this 'f_imageArray) (AnimationBehavior.jm_getInstance_0))))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this ImageArrayAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "ImageArrayAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "ImageArrayAnimationFactory" "org.allbinary.animation.image")

