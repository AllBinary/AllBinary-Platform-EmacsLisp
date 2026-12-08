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
;;;; package org.allbinary.animation.transition.shake

(defclass ShakeAnimationListener (JObject)
  ())

(defun ShakeAnimationListener.jnew_0 ()
  (let ((this (make-instance 'ShakeAnimationListener)))
    (ShakeAnimationListener.jinit_0 this)
    this))

(defun ShakeAnimationListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onSmallShakeEvent_0) (cl-defgeneric jm_onSmallShakeEvent_0 (this)))
(cl-defmethod jm_onSmallShakeEvent_0 ((this ShakeAnimationListener))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onMediumShakeEvent_0) (cl-defgeneric jm_onMediumShakeEvent_0 (this)))
(cl-defmethod jm_onMediumShakeEvent_0 ((this ShakeAnimationListener))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onLargeShakeEvent_0) (cl-defgeneric jm_onLargeShakeEvent_0 (this)))
(cl-defmethod jm_onLargeShakeEvent_0 ((this ShakeAnimationListener))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onShakeEvent_1) (cl-defgeneric jm_onShakeEvent_1 (this p1)))
(cl-defmethod jm_onShakeEvent_1 ((this ShakeAnimationListener) l_shakeEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this ShakeAnimationListener))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "ShakeAnimationListener" "org.allbinary.animation.transition.shake")

