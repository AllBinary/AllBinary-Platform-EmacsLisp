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

(defclass AllBinaryFlickerAndroidImageRotationAnimationFactory (JObject)
  ((f_image :initform nil)
   (f_angleIncrement :initform 0)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote AllBinaryFlickerAndroidImageRotationAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun AllBinaryFlickerAndroidImageRotationAnimationFactory.jnew_5 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ((this (make-instance 'AllBinaryFlickerAndroidImageRotationAnimationFactory)))
    (AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
    this))

(defun AllBinaryFlickerAndroidImageRotationAnimationFactory.jinit_5 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
    (setf (slot-value this 'f_image) (NullImage.jstatic_NULL_IMAGE))
    
    
  (let ()
    (cl-block jreturn
        (jm_setImage_1 this l_image)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryFlickerAndroidImageRotationAnimationFactory) l_instanceId)
  (let (l_image)
    (cl-block jreturn
        (setf l_image (jm_createImage_1 (ImageCopyUtil.jm_getInstance_0) (jm_getImage_0 this)))
        (cl-return-from jreturn (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5 (jm_getImage_0 this) l_image (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this AllBinaryFlickerAndroidImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))

    
(unless (fboundp 'jm_setImage_1) (cl-defgeneric jm_setImage_1 (this p1)))
(cl-defmethod jm_setImage_1 ((this AllBinaryFlickerAndroidImageRotationAnimationFactory) l_image)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_image) l_image))))

    
(unless (fboundp 'jm_getImage_0) (cl-defgeneric jm_getImage_0 (this)))
(cl-defmethod jm_getImage_0 ((this AllBinaryFlickerAndroidImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_image)))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this AllBinaryFlickerAndroidImageRotationAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AllBinaryFlickerAndroidImageRotationAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "AllBinaryFlickerAndroidImageRotationAnimationFactory" "org.allbinary.animation.image")

