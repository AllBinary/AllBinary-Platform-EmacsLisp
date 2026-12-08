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

(defclass OneRowSpriteIndexedAnimationFactory (BaseImageAnimationFactory)
  ((f_animationFactorySpriteScaleUtil :initform nil)))

    
(defun OneRowSpriteIndexedAnimationFactory.jm_createFactoryDX_3 (l_image l_dx l_animationBehaviorFactory)
  (let (l_oneRowSpriteIndexedAnimationFactory)
    (cl-block jreturn
        (setf l_oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getHeight_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory))
        (jm_initW_1 l_oneRowSpriteIndexedAnimationFactory l_dx)
        (cl-return-from jreturn l_oneRowSpriteIndexedAnimationFactory))))

    
(defun OneRowSpriteIndexedAnimationFactory.jm_createFactoryDXY_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_oneRowSpriteIndexedAnimationFactory)
    (cl-block jreturn
        (setf l_oneRowSpriteIndexedAnimationFactory (OneRowSpriteIndexedAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getHeight_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory))
        (jm_init_2 l_oneRowSpriteIndexedAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_oneRowSpriteIndexedAnimationFactory))))

    
(defun OneRowSpriteIndexedAnimationFactory.jm_createFactoryWH_4 (l_image l_width l_height l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OneRowSpriteIndexedAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)))))

    
(defun OneRowSpriteIndexedAnimationFactory.jm_createFactory_2 (l_image l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OneRowSpriteIndexedAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getHeight_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory)))))

    
(defun OneRowSpriteIndexedAnimationFactory.jnew_7 (l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'OneRowSpriteIndexedAnimationFactory)))
    (OneRowSpriteIndexedAnimationFactory.jinit_7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    this))

(defun OneRowSpriteIndexedAnimationFactory.jinit_7 (this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactorySpriteScaleUtil) (AnimationFactorySpriteScaleUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this OneRowSpriteIndexedAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy))))

    
(unless (fboundp 'jm_initW_1) (cl-defgeneric jm_initW_1 (this p1)))
(cl-defmethod jm_initW_1 ((this OneRowSpriteIndexedAnimationFactory) l_dx)
  (let ()
    (cl-block jreturn
        (jm_init_2 this l_dx 0)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.i32 (+ (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.i32 (- (ash (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (- (logand 2 31)))))))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this OneRowSpriteIndexedAnimationFactory) l_instanceId)
  (let (l_sprite)
    (cl-block jreturn
        (setf l_sprite (jm_createImage_5 (JR.lexicalField this 'f_animationFactorySpriteScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (cl-return-from jreturn (AdjustedSpriteIndexedAnimation.jnew_6 l_sprite (jm_getImage_0 this) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (SpriteIndexedAnimation.jnew_4 l_sprite (jm_getImage_0 this) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))
(JR.inheritStatics "OneRowSpriteIndexedAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "OneRowSpriteIndexedAnimationFactory" "org.allbinary.animation.image.sprite")

