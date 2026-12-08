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

(defclass AllBinaryScreenRelationalImageAnimationInterfaceFactory (BaseImageAnimationFactory)
  ((f_lastImage :initform nil)))

    
(defun AllBinaryScreenRelationalImageAnimationInterfaceFactory.jnew_2 (l_image l_animationBehaviorFactory)
  (let ((this (make-instance 'AllBinaryScreenRelationalImageAnimationInterfaceFactory)))
    (AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2 this l_image l_animationBehaviorFactory)
    this))

(defun AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2 (this l_image l_animationBehaviorFactory)
  (let (l_androidImageInterface l_scale)
    (cl-block jreturn
        (progn (JR.superInit "BaseImageAnimationFactory" 7 this l_image (PrimitiveIntUtil.jm_getArrayInstance_0) 0 0 0 0 l_animationBehaviorFactory)
    (setf (slot-value this 'f_lastImage) (NullImage.jstatic_NULL_IMAGE)) nil)
        (if (not (eq (JR.lexicalField this 'f_lastImage) (NullImage.jstatic_NULL_IMAGE)))
            (progn
            (setf l_androidImageInterface (JR.lexicalField this 'f_lastImage))
            (jm_recycle_0 (jm_getBitmap_0 l_androidImageInterface))))
        (setf l_scale (jm_getScaleImage_1 (ScreenRelationalUtil.jm_getInstance_0) l_image))
        (setf (JR.lexicalField this 'f_lastImage) (jm_createImage_5 (ImageScaleUtil.jm_getInstance_0) (GameFeatureImageCacheFactory.jm_getInstance_0) (jm_getImage_0 this) l_scale l_scale nil))))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this AllBinaryScreenRelationalImageAnimationInterfaceFactory) l_instanceId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageAnimation.jnew_2 (JR.lexicalField this 'f_lastImage) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))
(JR.inheritStatics "AllBinaryScreenRelationalImageAnimationInterfaceFactory" "BaseImageAnimationFactory")


(JR.classPackage "AllBinaryScreenRelationalImageAnimationInterfaceFactory" "org.allbinary.animation.image")

