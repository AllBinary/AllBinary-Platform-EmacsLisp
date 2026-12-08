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
;;;; package org.allbinary.animation.image.sprite

(defclass ImageCaptionIndexedAnimationFactory (JObject)
  ((f_animationFactoryImageScaleUtil :initform nil)
   (f_animationFactorySpriteScaleUtil :initform nil)
   (f_captionImage :initform nil)
   (f_spriteMovieImage :initform nil)
   (f_frameWidth :initform 0)
   (f_frameHeight :initform 0)
   (f_captionDx :initform 0)
   (f_captionDy :initform 0)
   (f_dx :initform 0)
   (f_dy :initform 0)
   (f_time :initform 0)
   (f_soundInterface :initform nil)
   (f_scaleProperties :initform nil)
   (f_animationBehaviorFactory :initform nil)))

(JR.registerInterfaces (quote ImageCaptionIndexedAnimationFactory) (quote (AnimationInterfaceFactoryInterface )))

    
(defun ImageCaptionIndexedAnimationFactory.jnew_11 (l_captionImage l_spriteMovieImage l_soundInterface l_frameWidth l_frameHeight l_captionDx l_captionDy l_dx l_dy l_time l_animationBehaviorFactory)
  (let ((this (make-instance 'ImageCaptionIndexedAnimationFactory)))
    (ImageCaptionIndexedAnimationFactory.jinit_11 this l_captionImage l_spriteMovieImage l_soundInterface l_frameWidth l_frameHeight l_captionDx l_captionDy l_dx l_dy l_time l_animationBehaviorFactory)
    this))

(defun ImageCaptionIndexedAnimationFactory.jinit_11 (this l_captionImage l_spriteMovieImage l_soundInterface l_frameWidth l_frameHeight l_captionDx l_captionDy l_dx l_dy l_time l_animationBehaviorFactory)
    (setf (slot-value this 'f_animationFactoryImageScaleUtil) (AnimationFactoryImageScaleUtil.jm_getInstance_0))
    (setf (slot-value this 'f_animationFactorySpriteScaleUtil) (AnimationFactorySpriteScaleUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_scaleProperties) (ScaleProperties.jstatic_instance))
    
  (let ()
    (cl-block jreturn
        (if (eq l_animationBehaviorFactory (AnimationBehaviorFactory.jm_getInstance_0))
            (progn
            (ForcedLogUtil.jm_log_2 "Using default AnimationBehaviorFactory with IndexedAnimationFactory" this)))
        (setf (JR.lexicalField this 'f_captionImage) l_captionImage)
        (setf (JR.lexicalField this 'f_spriteMovieImage) l_spriteMovieImage)
        (setf (JR.lexicalField this 'f_frameWidth) l_frameWidth)
        (setf (JR.lexicalField this 'f_frameHeight) l_frameHeight)
        (setf (JR.lexicalField this 'f_captionDx) l_captionDx)
        (setf (JR.lexicalField this 'f_captionDy) l_captionDy)
        (setf (JR.lexicalField this 'f_dx) l_dx)
        (setf (JR.lexicalField this 'f_dy) l_dy)
        (setf (JR.lexicalField this 'f_time) l_time)
        (setf (JR.lexicalField this 'f_soundInterface) l_soundInterface)
        (setf (JR.lexicalField this 'f_animationBehaviorFactory) l_animationBehaviorFactory)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this ImageCaptionIndexedAnimationFactory) l_instanceId)
  (let (l_scaledImage l_animationInterface l_sprite l_movieIndexedAnimationInterface l_player)
    (cl-block jreturn
        (setf l_scaledImage (jm_createImage_5 (JR.lexicalField this 'f_animationFactoryImageScaleUtil) (JR.lexicalField this 'f_captionImage) (jm_getWidth_0 (JR.lexicalField this 'f_captionImage)) (jm_getHeight_0 (JR.lexicalField this 'f_captionImage)) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_animationInterface (ImageAnimation.jnew_2 l_scaledImage (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory))))
        (setf l_sprite (jm_createImage_5 (JR.lexicalField this 'f_animationFactorySpriteScaleUtil) (JR.lexicalField this 'f_spriteMovieImage) (JR.lexicalField this 'f_frameWidth) (JR.lexicalField this 'f_frameHeight) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleWidth) (slot-value (JR.lexicalField this 'f_scaleProperties) 'f_scaleHeight)))
        (setf l_movieIndexedAnimationInterface (SpriteIndexedAnimation.jnew_4 l_sprite (JR.lexicalField this 'f_spriteMovieImage) (slot-value (BasicColorUtil.jm_getInstance_0) 'f_ZERO_ARRAY) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory))))
        (setf l_player (jm_getPlayerP_0 (JR.lexicalField this 'f_soundInterface)))
        (if (null l_player)
            (progn
            (JR.throw (JR.newException "Exception" "Sound Was not Initialized"))))
        (cl-return-from jreturn (CaptionIndexedAnimation.jnew_9 l_animationInterface l_movieIndexedAnimationInterface l_player (JR.lexicalField this 'f_captionDx) (JR.lexicalField this 'f_captionDy) (JR.lexicalField this 'f_dx) (JR.lexicalField this 'f_dy) (JR.lexicalField this 'f_time) (jm_getOrCreateInstance_0 (JR.lexicalField this 'f_animationBehaviorFactory)))))))

    
(unless (fboundp 'jm_setInitialScale_1) (cl-defgeneric jm_setInitialScale_1 (this p1)))
(cl-defmethod jm_setInitialScale_1 ((this ImageCaptionIndexedAnimationFactory) l_scaleProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaleProperties) l_scaleProperties))))
(JR.inheritStatics "ImageCaptionIndexedAnimationFactory" "AnimationInterfaceFactoryInterface")


(JR.classPackage "ImageCaptionIndexedAnimationFactory" "org.allbinary.animation.image.sprite")

