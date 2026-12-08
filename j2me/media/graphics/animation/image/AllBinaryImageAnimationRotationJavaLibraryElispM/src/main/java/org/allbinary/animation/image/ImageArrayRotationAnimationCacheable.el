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

(defclass ImageArrayRotationAnimationCacheable (AdjustedImageArrayRotationAnimation)
  ())

(JR.registerInterfaces (quote ImageArrayRotationAnimationCacheable) (quote (CacheableInterface )))

    
(defun ImageArrayRotationAnimationCacheable.jnew_2 (l_anyType l_animationBehavior)
  (let ((this (make-instance 'ImageArrayRotationAnimationCacheable)))
    (ImageArrayRotationAnimationCacheable.jinit_2 this l_anyType l_animationBehavior)
    this))

(defun ImageArrayRotationAnimationCacheable.jinit_2 (this l_anyType l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AdjustedImageArrayRotationAnimation" 6 this (jm_getImageArray_0 l_anyType) (jm_getAngleInfoP_0 l_anyType) (jm_getTotalAngle_0 l_anyType) (jm_getDx_0 l_anyType) (jm_getDy_0 l_anyType) l_animationBehavior) nil)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ImageArrayRotationAnimationCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this ImageArrayRotationAnimationCacheable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "ImageArrayRotationAnimationCacheable" "AdjustedImageArrayRotationAnimation")
(JR.inheritStatics "ImageArrayRotationAnimationCacheable" "CacheableInterface")


(JR.classPackage "ImageArrayRotationAnimationCacheable" "org.allbinary.animation.image")

