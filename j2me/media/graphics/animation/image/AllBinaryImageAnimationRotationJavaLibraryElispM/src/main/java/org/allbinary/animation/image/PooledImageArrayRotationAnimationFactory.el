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

;TWB - Adjustments should be done in the resource creation and not at the animation level
(defclass PooledImageArrayRotationAnimationFactory (JObject)
  ((f_allBinaryImageRotationAnimationInfo :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote PooledImageArrayRotationAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun PooledImageArrayRotationAnimationFactory.jm_createFactory_2 (l_image l_animationBehaviorFactory)
  (let (l_totalAngle l_angleIncrement)
    (cl-block jreturn
        (setf l_totalAngle (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)))
        (setf l_angleIncrement (JR.idiv l_totalAngle (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0))))
        (cl-return-from jreturn (PooledImageArrayRotationAnimationFactory.jnew_7 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) (JR.i32 (- (ash (jm_getWidth_0 l_image) (- (logand 2 31))))) (JR.i32 (- (ash (jm_getHeight_0 l_image) (- (logand 2 31))))) l_angleIncrement l_animationBehaviorFactory)))))

    
(defun PooledImageArrayRotationAnimationFactory.jm_createDXY_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_totalAngle l_angleIncrement)
    (cl-block jreturn
        (setf l_totalAngle (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)))
        (setf l_angleIncrement (JR.idiv l_totalAngle (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0))))
        (cl-return-from jreturn (PooledImageArrayRotationAnimationFactory.jnew_7 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) l_dx l_dy l_angleIncrement l_animationBehaviorFactory)))))

    
(defun PooledImageArrayRotationAnimationFactory.jnew_7 (l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
  (let ((this (make-instance 'PooledImageArrayRotationAnimationFactory)))
    (PooledImageArrayRotationAnimationFactory.jinit_7 this l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
    this))

(defun PooledImageArrayRotationAnimationFactory.jinit_7 (this l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
    (setf (slot-value this 'f_allBinaryImageRotationAnimationInfo) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    
  (let (l_totalAngle l_imageArray)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)
        (setf l_totalAngle (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)))
        (setf l_imageArray (jm_generate_3 (ImageToRotationImageArrayUtil.jm_getInstance_0) l_image l_angleIncrement l_totalAngle))
        (setf (JR.lexicalField this 'f_allBinaryImageRotationAnimationInfo) (ImageArrayRotationAnimationInfo.jnew_5 l_imageArray l_angleIncrement l_totalAngle l_dx l_dy))))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PooledImageArrayRotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jm_createAdjustedImageArrayRotationAnimationInfo_2 (JR.lexicalField this 'f_allBinaryImageRotationAnimationInfo) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this PooledImageArrayRotationAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "PooledImageArrayRotationAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "PooledImageArrayRotationAnimationFactory" "org.allbinary.animation.image")

