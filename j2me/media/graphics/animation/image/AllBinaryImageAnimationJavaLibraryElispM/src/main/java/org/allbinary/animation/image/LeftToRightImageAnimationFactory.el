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

(defclass LeftToRightImageAnimationFactory (BaseImageAnimationFactory)
  ())

    
(defun LeftToRightImageAnimationFactory.jnew_5 (l_image l_sequenceArray l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'LeftToRightImageAnimationFactory)))
    (LeftToRightImageAnimationFactory.jinit_5 this l_image l_sequenceArray l_dx l_dy l_animationBehaviorFactory)
    this))

(defun LeftToRightImageAnimationFactory.jinit_5 (this l_image l_sequenceArray l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image l_sequenceArray (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) l_dx l_dy l_animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this LeftToRightImageAnimationFactory) l_instanceId)
  (let (l_scaledImage)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AdjustedLeftToRightImageAnimation.jnew_5 l_scaledImage (jm_getSequenceArray_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (LeftToRightImageAnimation.jnew_3 l_scaledImage (jm_getSequenceArray_0 this) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))
(JR.inheritStatics "LeftToRightImageAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "LeftToRightImageAnimationFactory" "org.allbinary.animation.image")

