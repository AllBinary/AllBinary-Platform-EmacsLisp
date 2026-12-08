;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass LazyImageRotationAnimationFactory (JObject)
  ((f_layoutIndex :initform 0)
   (f_animationInterfaceFactoryInterface :initform nil)
   (f_scaleProperties :initform nil)))

(JR.registerInterfaces (quote LazyImageRotationAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun LazyImageRotationAnimationFactory.jnew_3 (l_layoutIndex l_associatedLazyAnimationId l_animationInterfaceFactoryInterface)
  (let ((this (make-instance 'LazyImageRotationAnimationFactory)))
    (LazyImageRotationAnimationFactory.jinit_3 this l_layoutIndex l_associatedLazyAnimationId l_animationInterfaceFactoryInterface)
    this))

(defun LazyImageRotationAnimationFactory.jinit_3 (this l_layoutIndex l_associatedLazyAnimationId l_animationInterfaceFactoryInterface)
    
    
    (setf (slot-value this 'f_scaleProperties) (ScaleProperties.jstatic_instance))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_layoutIndex) l_layoutIndex)
        (setf (JR.lexicalField this 'f_animationInterfaceFactoryInterface) l_animationInterfaceFactoryInterface)
        (setf (slot-value (ImageCacheFactory.jm_getInstance_0) 'f_hasAnyLazyAnimationFactories) t)
        (if (eq (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterface) 'f_animationBehaviorFactory) (AnimationBehaviorFactory.jm_getInstance_0))
            (progn
            (ForcedLogUtil.jm_log_2 "Using default AnimationBehaviorFactory with IndexedAnimationFactory" this)))))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LazyImageRotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (if (jm_isReady_0 (jm_getImage_0 (JR.lexicalField this 'f_animationInterfaceFactoryInterface)))
            (progn
            (jm_setInitialScale_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterface) (JR.lexicalField this 'f_scaleProperties))
            (cl-return-from jreturn (jm_getInstance_1 (JR.lexicalField this 'f_animationInterfaceFactoryInterface) l_instanceId)))
            (progn
            (cl-return-from jreturn (LazyImageRotationAnimation.jnew_5 (JR.lexicalField this 'f_layoutIndex) l_instanceId (JR.lexicalField this 'f_scaleProperties) (JR.lexicalField this 'f_animationInterfaceFactoryInterface) (jm_getOrCreateInstance_0 (slot-value (JR.lexicalField this 'f_animationInterfaceFactoryInterface) 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this LazyImageRotationAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) l_scaleProperties))))
(JR.inheritStatics "LazyImageRotationAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "LazyImageRotationAnimationFactory" "org.allbinary.animation.image")

