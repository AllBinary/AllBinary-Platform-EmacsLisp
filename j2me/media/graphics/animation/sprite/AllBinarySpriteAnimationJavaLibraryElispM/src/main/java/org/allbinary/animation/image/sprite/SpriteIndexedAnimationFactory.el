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

(defclass SpriteIndexedAnimationFactory (BaseImageAnimationFactory)
  ((f_animationFactorySpriteScaleUtil :initform nil)
   (f_basicColorArray :initform nil)))

(JR.registerInterfaces (quote SpriteIndexedAnimationFactory) (quote (ProceduralAnimationInterfaceFactoryInterface )))

    
(defun SpriteIndexedAnimationFactory.jm_createCWHDXY_7 (l_image l_basicColorArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpriteIndexedAnimationFactory.jnew_8 l_image l_basicColorArray (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height l_dx l_dy l_animationBehaviorFactory)))))

    
(defun SpriteIndexedAnimationFactory.jm_createCWH_5 (l_image l_basicColorArray l_width l_height l_animationBehaviorFactory)
  (let (l_spriteIndexedAnimationFactory)
    (cl-block jreturn
        (setf l_spriteIndexedAnimationFactory (SpriteIndexedAnimationFactory.jnew_8 l_image l_basicColorArray (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory))
        (jm_initHWH_0 l_spriteIndexedAnimationFactory)
        (cl-return-from jreturn l_spriteIndexedAnimationFactory))))

    
(defun SpriteIndexedAnimationFactory.jm_createWH_4 (l_image l_width l_height l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpriteIndexedAnimationFactory.jnew_8 l_image (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY) (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)))))

    
(defun SpriteIndexedAnimationFactory.jnew_8 (l_image l_basicColorArray l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'SpriteIndexedAnimationFactory)))
    (SpriteIndexedAnimationFactory.jinit_8 this l_image l_basicColorArray l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    this))

(defun SpriteIndexedAnimationFactory.jinit_8 (this l_image l_basicColorArray l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactorySpriteScaleUtil) (AnimationFactorySpriteScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorArray) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY)) nil)
        (setf (JR.lexicalField this 'f_basicColorArray) l_basicColorArray)))
  this)

    
(unless (fboundp 'jm_initHWH_0) (cl-defgeneric jm_initHWH_0 (this)))
(cl-defmethod jm_initHWH_0 ((this SpriteIndexedAnimationFactory))
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.i32 (- (ash (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (- (logand 2 31))))))
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (JR.i32 (- (ash (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (- (logand 2 31))))))
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.i32 (+ (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 3))))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SpriteIndexedAnimationFactory) l_instanceId)
  (let (l_sprite)
    (cl-block jreturn
        (setf l_sprite (jm_createImage_5 (JR.lexicalField this 'f_animationFactorySpriteScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (cl-return-from jreturn (AdjustedSpriteIndexedAnimation.jnew_6 l_sprite (jm_getImage_0 this) (JR.lexicalField this 'f_basicColorArray) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (SpriteIndexedAnimation.jnew_4 l_sprite (jm_getImage_0 this) (JR.lexicalField this 'f_basicColorArray) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this SpriteIndexedAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 this 0)))))
(JR.inheritStatics "SpriteIndexedAnimationFactory" "BaseImageAnimationFactory")
(JR.inheritStatics "SpriteIndexedAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "SpriteIndexedAnimationFactory" "org.allbinary.animation.image.sprite")

