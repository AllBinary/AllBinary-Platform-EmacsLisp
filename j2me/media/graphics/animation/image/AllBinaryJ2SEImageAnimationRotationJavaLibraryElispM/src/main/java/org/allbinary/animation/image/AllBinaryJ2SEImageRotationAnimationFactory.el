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

(defclass AllBinaryJ2SEImageRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_angleIncrementP :initform 0)
   (f_resizeCanvasForRotation :initform nil)))

    
(defun AllBinaryJ2SEImageRotationAnimationFactory.jm_createDXY_8 (l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let (l_imageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_imageRotationAnimationFactory (AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation))
        (setf (slot-value (slot-value l_imageRotationAnimationFactory 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (slot-value l_imageRotationAnimationFactory 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)
        (setf (slot-value (slot-value l_imageRotationAnimationFactory 'f_animationFactoryInitializationVisitor) 'f_originalDx) l_dx)
        (setf (slot-value (slot-value l_imageRotationAnimationFactory 'f_animationFactoryInitializationVisitor) 'f_originalDy) l_dy)
        (cl-return-from jreturn l_imageRotationAnimationFactory))))

    
(defun AllBinaryJ2SEImageRotationAnimationFactory.jnew_6 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ((this (make-instance 'AllBinaryJ2SEImageRotationAnimationFactory)))
    (AllBinaryJ2SEImageRotationAnimationFactory.jinit_6 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
    this))

(defun AllBinaryJ2SEImageRotationAnimationFactory.jinit_6 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory l_resizeCanvasForRotation)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
    
     nil)
        (setf (JR.lexicalField this 'f_angleIncrementP) l_angleIncrement)
        (setf (JR.lexicalField this 'f_resizeCanvasForRotation) l_resizeCanvasForRotation)))
  this)

    
(unless (fboundp 'jm_getCanvasImage_0) (cl-defgeneric jm_getCanvasImage_0 (this)))
(cl-defmethod jm_getCanvasImage_0 ((this AllBinaryJ2SEImageRotationAnimationFactory))
  (let (l_features)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (and (JR.lexicalField this 'f_resizeCanvasForRotation) (not (jm_isDefault_1 l_features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
            (progn
            (cl-return-from jreturn (jm_createImageScale_3 (ImageCopyUtil.jm_getInstance_0) (jm_getImage_0 this) 1.44 nil)))
            (progn
            (cl-return-from jreturn (jm_getImage_0 this)))))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryJ2SEImageRotationAnimationFactory) l_instanceId)
  (let (l_imageCopyUtil l_canvasImage l_scaledImage l_openGLUtil l_copyOfScaledImage)
    (cl-block jreturn
        (setf l_imageCopyUtil (ImageCopyUtil.jm_getInstance_0))
        (setf l_canvasImage (jm_getCanvasImage_0 this))
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) l_canvasImage (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_openGLUtil (OpenGLUtil.jm_getInstance_0))
        (setf l_scaledImage (jm_addImage_1 l_openGLUtil l_scaledImage))
        (setf l_copyOfScaledImage (jm_createImageForRotation_1 l_imageCopyUtil l_scaledImage))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AllBinaryAdjustedJ2SEImageRotationAnimation.jnew_7 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrementP)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (AllBinaryJ2SEImageRotationAnimation.jnew_5 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrementP)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this AllBinaryJ2SEImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrementP)))))
(JR.inheritStatics "AllBinaryJ2SEImageRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "AllBinaryJ2SEImageRotationAnimationFactory" "org.allbinary.animation.image")

