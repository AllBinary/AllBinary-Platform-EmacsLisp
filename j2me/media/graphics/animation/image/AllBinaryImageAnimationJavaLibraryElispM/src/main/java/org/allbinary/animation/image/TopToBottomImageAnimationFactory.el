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

(defclass TopToBottomImageAnimationFactory (BaseImageAnimationFactory)
  ())

    
(defun TopToBottomImageAnimationFactory.jnew_3 (l_image l_sequenceArray l_animationBehaviorFactory)
  (let ((this (make-instance 'TopToBottomImageAnimationFactory)))
    (TopToBottomImageAnimationFactory.jinit_3 this l_image l_sequenceArray l_animationBehaviorFactory)
    this))

(defun TopToBottomImageAnimationFactory.jinit_3 (this l_image l_sequenceArray l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image l_sequenceArray (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) 0 0 l_animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this TopToBottomImageAnimationFactory) l_instanceId)
  (let (l_scaledImage)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (cl-return-from jreturn (TopToBottomImageAnimation.jnew_3 l_scaledImage (jm_getSequenceArray_0 this) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "TopToBottomImageAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "TopToBottomImageAnimationFactory" "org.allbinary.animation.image")

