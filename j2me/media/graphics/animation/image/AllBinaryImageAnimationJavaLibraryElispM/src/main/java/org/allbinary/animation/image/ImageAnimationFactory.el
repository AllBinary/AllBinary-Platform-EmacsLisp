;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass ImageAnimationFactory (BaseImageAnimationFactory)
  ())

    
(defun ImageAnimationFactory.jm_createFactory_1 (l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageAnimationFactory.jnew_6 l_image (jm_getWidth_0 l_image) (jm_getHeight_0 l_image) 0 0 (AnimationBehaviorFactory.jm_getInstance_0))))))

    
(defun ImageAnimationFactory.jnew_6 (l_image l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ((this (make-instance 'ImageAnimationFactory)))
    (ImageAnimationFactory.jinit_6 this l_image l_width l_height l_dx l_dy l_animationBehaviorFactory)
    this))

(defun ImageAnimationFactory.jinit_6 (this l_image l_width l_height l_dx l_dy l_animationBehaviorFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) l_width l_height l_dx l_dy l_animationBehaviorFactory) nil)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ImageAnimationFactory) l_instanceId)
  (let (l_scaledImage l_openGLUtil)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (jm_getImage_0 this) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_width) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_height) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_openGLUtil (OpenGLUtil.jm_getInstance_0))
        (setf l_scaledImage (jm_addImage_1 l_openGLUtil l_scaledImage))
        (if (or (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) 0) (/= (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) 0))
            (progn
            (jm_processAdjust_1 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) this)
            (cl-return-from jreturn (AdjustedImageAnimation.jnew_4 l_scaledImage (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dx) (slot-value (JR.lexicalField this 'f_animationFactoryInitializationVisitor) 'f_dy) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))
            (progn
            (cl-return-from jreturn (ImageAnimation.jnew_2 l_scaledImage (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))))
(JR.inheritStatics "ImageAnimationFactory" "BaseImageAnimationFactory")


(JR.classPackage "ImageAnimationFactory" "org.allbinary.animation.image")

