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

(defclass AllBinarySpriteRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_animationFactorySpriteScaleUtil :initform nil)))

(JR.registerInterfaces (quote AllBinarySpriteRotationAnimationFactory) (quote (ProceduralAnimationInterfaceFactoryInterface )))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_spriteRotationAnimationFactory)
    (cl-block jreturn
        (setf l_spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) 0 0 l_animationBehaviorFactory))
        (jm_initWH_2 l_spriteRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_spriteRotationAnimationFactory))))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createWH_2 (l_image l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinarySpriteRotationAnimationFactory.jm_createWHDY_4 l_image 0 0 l_animationBehaviorFactory)))))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createDXY_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_spriteRotationAnimationFactory)
    (cl-block jreturn
        (setf l_spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getHeight_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory))
        (jm_init_2 l_spriteRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_spriteRotationAnimationFactory))))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createDXYQ_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_spriteRotationAnimationFactory)
    (cl-block jreturn
        (setf l_spriteRotationAnimationFactory (AllBinarySpriteRotationAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) 0 0 l_animationBehaviorFactory))
        (jm_init_2 l_spriteRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_spriteRotationAnimationFactory))))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createQ_2 (l_image l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinarySpriteRotationAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) (ash (jm_getHeight_0 l_image) (- (logand 2 31))) 0 0 l_animationBehaviorFactory)))))

    
(defun AllBinarySpriteRotationAnimationFactory.jm_createWHF_2 (l_image l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinarySpriteRotationAnimationFactory.jnew_7 l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getHeight_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory)))))

    
(defun AllBinarySpriteRotationAnimationFactory.jnew_7 (l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'AllBinarySpriteRotationAnimationFactory)))
    (AllBinarySpriteRotationAnimationFactory.jinit_7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    this))

(defun AllBinarySpriteRotationAnimationFactory.jinit_7 (this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image l_sequenceArray l_width l_height l_dx l_dy l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactorySpriteScaleUtil) (AnimationFactorySpriteScaleUtil.jm_getInstance_0)) nil)
        (if (eq l_animationBehaviorFactory (AnimationBehaviorFactory.jm_getInstance_0))
            (progn
            (ForcedLogUtil.jm_log_2 "Using default AnimationBehaviorFactory with IndexedAnimationFactory" this)))))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AllBinarySpriteRotationAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy))))

    
(unless (fboundp 'jm_initWH_2) (cl-defgeneric jm_initWH_2 (this p1 p2)))
(cl-defmethod jm_initWH_2 ((this AllBinarySpriteRotationAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (jm_init_2 this l_dx l_dy)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.i32 (+ (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (JR.idiv (JR.i32 (- (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width))) 5))))
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (JR.i32 (+ (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (JR.idiv (JR.i32 (- (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height))) 5)))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinarySpriteRotationAnimationFactory) l_instanceId)
  (let (l_sprite)
    (cl-block jreturn
        (setf l_sprite (jm_createImage_5 (JR.lexicalField this 'f_animationFactorySpriteScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (cl-return-from jreturn (AllBinaryAdjustedSpriteRotationAnimation.jnew_5 l_sprite (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (AllBinarySpriteRotationAnimation.jnew_3 l_sprite (jm_getImage_0 this) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getInstanceAnimation_1) (cl-defgeneric jm_getInstanceAnimation_1 (this p1)))
(cl-defmethod jm_getInstanceAnimation_1 ((this AllBinarySpriteRotationAnimationFactory) l_animationInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 this 0)))))
(JR.inheritStatics "AllBinarySpriteRotationAnimationFactory" "BaseImageAnimationFactory")
(JR.inheritStatics "AllBinarySpriteRotationAnimationFactory" "ProceduralAnimationInterfaceFactoryInterface")


(JR.classPackage "AllBinarySpriteRotationAnimationFactory" "org.allbinary.animation.image.sprite")

