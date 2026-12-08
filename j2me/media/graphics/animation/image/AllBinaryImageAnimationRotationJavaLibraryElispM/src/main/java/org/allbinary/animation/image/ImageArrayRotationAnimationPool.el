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

(defclass ImageArrayRotationAnimationPool (BasicArrayListResetablePool)
  ())

(defvar ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL :jnone)
(defun ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL ()
  (when (eq ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL :jnone) (setq ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL nil) (setq ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL (ImageArrayRotationAnimationPool.jnew_1 (ImageArrayRotationAnimationCacheableInterfaceFactory.jnew_0))))
  ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL)
(defun ImageArrayRotationAnimationPool.jset_IMAGE_ROTATION_ANIMATION_POOL (value) (setq ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL value))
(gv-define-simple-setter ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL ImageArrayRotationAnimationPool.jset_IMAGE_ROTATION_ANIMATION_POOL)

    
(defun ImageArrayRotationAnimationPool.jnew_1 (l_cacheableInterfaceFactoryInterface)
  (let ((this (make-instance 'ImageArrayRotationAnimationPool)))
    (ImageArrayRotationAnimationPool.jinit_1 this l_cacheableInterfaceFactoryInterface)
    this))

(defun ImageArrayRotationAnimationPool.jinit_1 (this l_cacheableInterfaceFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicArrayListResetablePool" 1 this l_cacheableInterfaceFactoryInterface) nil)))
  this)

    
(defun ImageArrayRotationAnimationPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL)))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this ImageArrayRotationAnimationPool) l_key)
  (let (l_cacheableInterface l_allBinaryImageRotationAnimationInfo l_imageArrayRotationAnimationCacheable)
    (cl-block jreturn
        (setf l_cacheableInterface (JR.superCall (quote BasicArrayListResetablePool) (function jm_remove_1) this l_key))
        (setf l_allBinaryImageRotationAnimationInfo l_key)
        (setf l_imageArrayRotationAnimationCacheable l_cacheableInterface)
        (jm_setImageArray_1 l_imageArrayRotationAnimationCacheable (jm_getImageArray_0 l_allBinaryImageRotationAnimationInfo))
        (cl-return-from jreturn l_cacheableInterface))))
(JR.inheritStatics "ImageArrayRotationAnimationPool" "BasicArrayListResetablePool")


(JR.classPackage "ImageArrayRotationAnimationPool" "org.allbinary.animation.image")

