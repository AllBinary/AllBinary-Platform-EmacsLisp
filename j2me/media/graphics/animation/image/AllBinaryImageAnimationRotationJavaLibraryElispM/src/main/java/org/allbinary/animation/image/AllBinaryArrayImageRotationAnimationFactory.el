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

(defclass AllBinaryArrayImageRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_imageArray :initform nil)
   (f_angleIncrement :initform 0)))

    
(defun AllBinaryArrayImageRotationAnimationFactory.jm_createFactory_3 (l_image l_dx l_dy)
  (let (l_arrayImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory.jnew_5 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) (JR.idiv (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getGameControlFidelity_0 (GameConfigurationCentral.jm_getInstance_0))) (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_initDXY_2 l_arrayImageRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_arrayImageRotationAnimationFactory))))

    
(defun AllBinaryArrayImageRotationAnimationFactory.jm_createFactoryA_4 (l_image l_dx l_dy l_angleIncrement)
  (let (l_arrayImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_arrayImageRotationAnimationFactory (AllBinaryArrayImageRotationAnimationFactory.jnew_5 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) l_angleIncrement (AnimationBehaviorFactory.jm_getInstance_0)))
        (jm_initDXY_2 l_arrayImageRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_arrayImageRotationAnimationFactory))))

    
(defun AllBinaryArrayImageRotationAnimationFactory.jnew_5 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ((this (make-instance 'AllBinaryArrayImageRotationAnimationFactory)))
    (AllBinaryArrayImageRotationAnimationFactory.jinit_5 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
    this))

(defun AllBinaryArrayImageRotationAnimationFactory.jinit_5 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
    (setf (slot-value this 'f_imageArray) (NullImage.jstatic_NULL_IMAGE_ARRAY))
     nil)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this AllBinaryArrayImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (jm_setImageArray_1 this (jm_generate_3 (ImageToRotationImageArrayUtil.jm_getInstance_0) (jm_getImage_0 this) (jm_getAngleIncrement_0 this) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)))))))

    
(unless (fboundp 'jm_initDXY_2) (cl-defgeneric jm_initDXY_2 (this p1 p2)))
(cl-defmethod jm_initDXY_2 ((this AllBinaryArrayImageRotationAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDy) l_dy))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryArrayImageRotationAnimationFactory) l_instanceId)
  (let (l_scaledImageArray l_size l_image l_index)
    (cl-block jreturn
        (setf l_scaledImageArray (JR.newArray nil (length (JR.lexicalField this 'f_imageArray))))
        (setf l_size (length l_scaledImageArray))
        (setf l_image (jm_getImage_0 this))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_scaledImageArray l_index) (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AdjustedImageArrayRotationAnimation.jnew_6 l_scaledImageArray (AngleInfo.jm_getInstance_1 (JR.i16 (jm_getAngleIncrement_0 this))) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (ImageArrayRotationAnimation.jnew_4 l_scaledImageArray (AngleInfo.jm_getInstance_1 (JR.i16 (jm_getAngleIncrement_0 this))) (JR.i32 (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE)) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_setImageArray_1) (cl-defgeneric jm_setImageArray_1 (this p1)))
(cl-defmethod jm_setImageArray_1 ((this AllBinaryArrayImageRotationAnimationFactory) l_imageArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this AllBinaryArrayImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))
(JR.inheritStatics "AllBinaryArrayImageRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "AllBinaryArrayImageRotationAnimationFactory" "org.allbinary.animation.image")

