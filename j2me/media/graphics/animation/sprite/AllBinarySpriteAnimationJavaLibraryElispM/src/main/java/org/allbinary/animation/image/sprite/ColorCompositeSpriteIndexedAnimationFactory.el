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
;;;; package org.allbinary.animation.image.sprite

(defclass ColorCompositeSpriteIndexedAnimationFactory (BaseImageAnimationFactory)
  ((f_animationFactorySpriteScaleUtil :initform nil)
   (f_basicColorArray :initform nil)))

(JR.registerInterfaces (quote ColorCompositeSpriteIndexedAnimationFactory) (quote (ProceduralAnimationInterfaceFactoryInterface )))

    
(defun ColorCompositeSpriteIndexedAnimationFactory.jnew_5 (l_image l_basicColorArray l_width l_height l_animationBehaviorFactory)
  (let ((this (make-instance 'ColorCompositeSpriteIndexedAnimationFactory)))
    (ColorCompositeSpriteIndexedAnimationFactory.jinit_5 this l_image l_basicColorArray l_width l_height l_animationBehaviorFactory)
    this))

(defun ColorCompositeSpriteIndexedAnimationFactory.jinit_5 (this l_image l_basicColorArray l_width l_height l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactorySpriteScaleUtil) (AnimationFactorySpriteScaleUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_basicColorArray) l_basicColorArray)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ColorCompositeSpriteIndexedAnimationFactory) l_instanceId)
  (let (l_sprite)
    (cl-block jreturn
        (setf l_sprite (jm_createImage_5 (JR.lexicalField this 'f_animationFactorySpriteScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (cl-return-from jreturn (SpriteIndexedAnimation.jnew_4 l_sprite (jm_getImage_0 this) (JR.lexicalField this 'f_basicColorArray) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this ColorCompositeSpriteIndexedAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 this 0)))))
(JR.inheritStatics "ColorCompositeSpriteIndexedAnimationFactory" "BaseImageAnimationFactory")
(JR.inheritStatics "ColorCompositeSpriteIndexedAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "ColorCompositeSpriteIndexedAnimationFactory" "org.allbinary.animation.image.sprite")

