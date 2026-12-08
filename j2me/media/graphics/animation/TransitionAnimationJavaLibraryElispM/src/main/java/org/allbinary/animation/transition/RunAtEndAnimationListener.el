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

(defclass RunAtEndAnimationListener (JObject)
  ((f_runnable :initform nil)))

(JR.registerInterfaces (quote RunAtEndAnimationListener) (quote (AnimationListenerInterface )))

    
(defun RunAtEndAnimationListener.jnew_1 (l_runnable)
  (let ((this (make-instance 'RunAtEndAnimationListener)))
    (RunAtEndAnimationListener.jinit_1 this l_runnable)
    this))

(defun RunAtEndAnimationListener.jinit_1 (this l_runnable)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runnable) l_runnable)))
  this)

    
(unless (fboundp 'jm_onPlatformAnimationStart_0) (cl-defgeneric jm_onPlatformAnimationStart_0 (this)))
(cl-defmethod jm_onPlatformAnimationStart_0 ((this RunAtEndAnimationListener))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onPlatformAnimationEnd_0) (cl-defgeneric jm_onPlatformAnimationEnd_0 (this)))
(cl-defmethod jm_onPlatformAnimationEnd_0 ((this RunAtEndAnimationListener))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onPlatformAnimationRepeat_0) (cl-defgeneric jm_onPlatformAnimationRepeat_0 (this)))
(cl-defmethod jm_onPlatformAnimationRepeat_0 ((this RunAtEndAnimationListener))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "RunAtEndAnimationListener" "AnimationListenerInterface")


(JR.classPackage "RunAtEndAnimationListener" "org.allbinary.animation.transition")

