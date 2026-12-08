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

(defclass BottomToTopImageAnimationFactory (BaseImageAnimationFactory)
  ())

    
(defun BottomToTopImageAnimationFactory.jnew_2 (l_image l_animationBehaviorFactory)
  (let ((this (make-instance 'BottomToTopImageAnimationFactory)))
    (BottomToTopImageAnimationFactory.jinit_2 this l_image l_animationBehaviorFactory)
    this))

(defun BottomToTopImageAnimationFactory.jinit_2 (this l_image l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BottomToTopImageAnimationFactory) l_instanceId)
  (let (l_scaledImage)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (cl-return-from jreturn (BottomToTopImageAnimation.jnew_2 l_scaledImage (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "BottomToTopImageAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "BottomToTopImageAnimationFactory" "org.allbinary.animation.image")

