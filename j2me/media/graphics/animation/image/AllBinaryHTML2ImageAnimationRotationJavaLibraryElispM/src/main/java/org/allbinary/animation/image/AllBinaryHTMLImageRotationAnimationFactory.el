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

(defclass AllBinaryHTMLImageRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_angleIncrement :initform 0)))

    
(defun AllBinaryHTMLImageRotationAnimationFactory.jm_createFactoryADXY_7 (l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
  (let (l_htmlImageRotationAnimationFactory)
    (cl-block jreturn
        (setf l_htmlImageRotationAnimationFactory (AllBinaryHTMLImageRotationAnimationFactory.jnew_5 l_image l_width l_height l_angleIncrement l_animationBehaviorFactory))
        (jm_init_2 l_htmlImageRotationAnimationFactory l_dx l_dy)
        (cl-return-from jreturn l_htmlImageRotationAnimationFactory))))

    
(defun AllBinaryHTMLImageRotationAnimationFactory.jnew_5 (l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ((this (make-instance 'AllBinaryHTMLImageRotationAnimationFactory)))
    (AllBinaryHTMLImageRotationAnimationFactory.jinit_5 this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
    this))

(defun AllBinaryHTMLImageRotationAnimationFactory.jinit_5 (this l_image l_width l_height l_angleIncrement l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
     nil)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AllBinaryHTMLImageRotationAnimationFactory) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_originalDy) l_dy))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryHTMLImageRotationAnimationFactory) l_instanceId)
  (let (l_scaledImage l_copyOfScaledImage)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_copyOfScaledImage (jm_createImage_1 (ImageCopyUtil.jm_getInstance_0) l_scaledImage))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AllBinaryAdjustedHTMLImageRotationAnimation.jnew_7 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (jm_getAngleIncrement_0 this)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (AllBinaryHTMLImageRotationAnimation.jnew_5 l_scaledImage l_copyOfScaledImage (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this AllBinaryHTMLImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))
(JR.inheritStatics "AllBinaryHTMLImageRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "AllBinaryHTMLImageRotationAnimationFactory" "org.allbinary.animation.image")

