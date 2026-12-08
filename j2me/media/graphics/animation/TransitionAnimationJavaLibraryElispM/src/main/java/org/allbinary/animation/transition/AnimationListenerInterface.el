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
;;;; package org.allbinary.animation.transition

(defclass AnimationListenerInterface (JObject)
  ())

(defun AnimationListenerInterface.jnew_0 ()
  (let ((this (make-instance 'AnimationListenerInterface)))
    (AnimationListenerInterface.jinit_0 this)
    this))

(defun AnimationListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onPlatformAnimationStart_0) (cl-defgeneric jm_onPlatformAnimationStart_0 (this)))
(cl-defmethod jm_onPlatformAnimationStart_0 ((this AnimationListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onPlatformAnimationStart")))

    
(unless (fboundp 'jm_onPlatformAnimationEnd_0) (cl-defgeneric jm_onPlatformAnimationEnd_0 (this)))
(cl-defmethod jm_onPlatformAnimationEnd_0 ((this AnimationListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onPlatformAnimationEnd")))

    
(unless (fboundp 'jm_onPlatformAnimationRepeat_0) (cl-defgeneric jm_onPlatformAnimationRepeat_0 (this)))
(cl-defmethod jm_onPlatformAnimationRepeat_0 ((this AnimationListenerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "onPlatformAnimationRepeat")))


(JR.classPackage "AnimationListenerInterface" "org.allbinary.animation.transition")

