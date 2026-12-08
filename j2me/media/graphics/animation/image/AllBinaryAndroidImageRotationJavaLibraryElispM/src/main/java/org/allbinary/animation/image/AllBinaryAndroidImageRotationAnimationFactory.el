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

(defclass AllBinaryAndroidImageRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_angleIncrement :initform 0)
   (f_resizeCanvasForRotation :initform nil)))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jm_createFactory_4 (l_image l_width l_height l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 l_image l_width l_height (JR.i16 (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0)))) l_animationBehaviorFactory nil)))))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryA_5 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 l_image l_width l_height l_angleIncrement l_animationBehaviorFactory nil)))))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryU_2 (l_image l_animationBehaviorFactory)
  (let (l_androidImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) (JR.i16 (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0)))) l_animationBehaviorFactory nil))
        (jm_init_2 l_androidImageRotationAnimationFactory (JR.i32 (- (ash (jm_getWidth_0 l_image) (- (logand 2 31))))) (JR.i32 (- (ash (jm_getHeight_0 l_image) (- (logand 2 31))))))
        (cl-return-from jreturn l_androidImageRotationAnimationFactory))))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryDXYU_4 (l_image l_dx l_dy l_animationBehaviorFactory)
  (let (l_androidImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) (JR.i16 (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0)))) l_animationBehaviorFactory nil))
        (jm_init_2 l_androidImageRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_androidImageRotationAnimationFactory))))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jm_createFactoryADXY_8 (l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let (l_androidImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_androidImageRotationAnimationFactory (AllBinaryAndroidImageRotationAnimationFactory.jnew_6 l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation))
        (jm_init_2 l_androidImageRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_androidImageRotationAnimationFactory))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AllBinaryAndroidImageRotationAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDy) l_dy))))

    
(defun AllBinaryAndroidImageRotationAnimationFactory.jnew_6 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ((this (make-instance 'AllBinaryAndroidImageRotationAnimationFactory)))
    (AllBinaryAndroidImageRotationAnimationFactory.jinit_6 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
    this))

(defun AllBinaryAndroidImageRotationAnimationFactory.jinit_6 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
    
     nil)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (setf (JR.lexicalField this 'f_resizeCanvasForRotation) l_resizeCanvasForRotation)))
  this)

    
(unless (fboundp 'jm_getCanvasImage_0) (cl-defgeneric jm_getCanvasImage_0 (this)))
(cl-defmethod jm_getCanvasImage_0 ((this AllBinaryAndroidImageRotationAnimationFactory))
  (let (l_features)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (and (JR.lexicalField this 'f_resizeCanvasForRotation) (not (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
            (progn
            (cl-return-from jreturn (jm_createImageScale_3 (ImageCopyUtil.jm_getInstance_0) (jm_getImage_0 this) 1.44 nil)))
            (progn
            (cl-return-from jreturn (jm_getImage_0 this)))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryAndroidImageRotationAnimationFactory) l_instanceId)
  (let (l_canvasImage l_scaledImage l_copyOfScaledImage)
    (cl-block jreturn
        (setf l_canvasImage (jm_getCanvasImage_0 this))
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) l_canvasImage (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_copyOfScaledImage (jm_createImage_1 (ImageCopyUtil.jm_getInstance_0) l_scaledImage))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AllBinaryAdjustedAndroidImageRotationAnimation.jnew_7 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (AllBinaryFlickerAndroidImageRotationAnimation.jnew_5 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))
(JR.inheritStatics "AllBinaryAndroidImageRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "AllBinaryAndroidImageRotationAnimationFactory" "org.allbinary.animation.image")

