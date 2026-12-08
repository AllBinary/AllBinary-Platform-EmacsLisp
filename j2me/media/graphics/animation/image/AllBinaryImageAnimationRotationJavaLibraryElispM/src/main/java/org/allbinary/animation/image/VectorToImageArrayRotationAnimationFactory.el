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

(defclass VectorToImageArrayRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_imageArray :initform nil)
   (f_angleIncrement :initform 0)))

    
(defun VectorToImageArrayRotationAnimationFactory.jnew_3 (l_vectorInfo l_basicColor l_animationBehaviorFactory)
  (let ((this (make-instance 'VectorToImageArrayRotationAnimationFactory)))
    (VectorToImageArrayRotationAnimationFactory.jinit_3 this l_vectorInfo l_basicColor l_animationBehaviorFactory)
    this))

(defun VectorToImageArrayRotationAnimationFactory.jinit_3 (this l_vectorInfo l_basicColor l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this (jm_getInstanceTranslate_3 (AnimationFrameToImageUtil.jm_getInstance_0) (jm_getWidth_0 l_vectorInfo) (jm_getHeight_0 l_vectorInfo) (VectorAnimation.jm_createVectorAnimation_3 (jm_getPoints_0 l_vectorInfo) l_basicColor (jm_getOrCreateInstance_0 l_animationBehaviorFactory))) (PrimitiveIntUtil.jm_getArrayInstance_0) 0 0 0 0 l_animationBehaviorFactory)
    (setf (slot-value this 'f_imageArray) (NullImage.jstatic_NULL_IMAGE_ARRAY))
     nil)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this VectorToImageArrayRotationAnimationFactory))
  (let (l_angleFactory)
    (cl-block jreturn
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_angleIncrement) (JR.idiv (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE)) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0))))
        (setf (JR.lexicalField this 'f_imageArray) (jm_generate_3 (ImageToRotationImageArrayUtil.jm_getInstance_0) (jm_getImage_0 this) (jm_getAngleIncrement_0 this) (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE)))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this VectorToImageArrayRotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jnew_6 (JR.lexicalField this 'f_imageArray) (AngleInfo.jm_getInstance_1 (JR.i16 (jm_getAngleIncrement_0 this))) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jm_createAnimation_4 (JR.lexicalField this 'f_imageArray) (AngleInfo.jm_getInstance_1 (JR.i16 (JR.lexicalField this 'f_angleIncrement))) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this VectorToImageArrayRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this VectorToImageArrayRotationAnimationFactory) l_scaleProperties)
  (if (or (and l_scaleProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'ScaleProperties) (not (JR.instanceOf l_scaleProperties 'ScaleProperties)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "VectorToImageArrayRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "VectorToImageArrayRotationAnimationFactory" "org.allbinary.animation.image")

