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

(defclass ImageRotationAnimationFactory (BaseImageAnimationFactory)
  ((f_angleIncrement :initform 0)))

    
(defun ImageRotationAnimationFactory.jnew_7 (l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
  (let ((this (make-instance 'ImageRotationAnimationFactory)))
    (ImageRotationAnimationFactory.jinit_7 this l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
    this))

(defun ImageRotationAnimationFactory.jinit_7 (this l_image l_width l_height l_dx l_dy l_angleIncrement l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height 0 0 l_animationBehaviorFactory)
     nil)
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) l_dx)
        (setf (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) l_dy)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ImageRotationAnimationFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AdjustedImageBaseRotationAnimation.jnew_6 (jm_getImage_0 this) (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (ImageBaseRotationAnimation.jnew_4 (jm_getImage_0 this) (AngleInfo.jm_getInstance_1 (JR.lexicalField this 'f_angleIncrement)) (slot-value (AngleFactory.jm_getInstance_0) 'f_TOTAL_ANGLE) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))

    
(unless (fboundp 'jm_getAngleIncrementP_0) (cl-defgeneric jm_getAngleIncrementP_0 (this)))
(cl-defmethod jm_getAngleIncrementP_0 ((this ImageRotationAnimationFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))
(JR.inheritStatics "ImageRotationAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "ImageRotationAnimationFactory" "org.allbinary.animation.image")

