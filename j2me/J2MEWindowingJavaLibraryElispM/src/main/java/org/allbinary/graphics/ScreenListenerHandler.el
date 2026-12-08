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
;;;; package org.allbinary.graphics

(defclass ScreenListenerHandler (JObject)
  ((f_screenListenerInterface :initform nil)))

(defvar ScreenListenerHandler.jcell_instance :jnone)
(defun ScreenListenerHandler.jstatic_instance ()
  (when (eq ScreenListenerHandler.jcell_instance :jnone) (setq ScreenListenerHandler.jcell_instance nil) (setq ScreenListenerHandler.jcell_instance (ScreenListenerHandler.jnew_0)))
  ScreenListenerHandler.jcell_instance)
(defun ScreenListenerHandler.jset_instance (value) (setq ScreenListenerHandler.jcell_instance value))
(gv-define-simple-setter ScreenListenerHandler.jstatic_instance ScreenListenerHandler.jset_instance)

(defun ScreenListenerHandler.jnew_0 ()
  (let ((this (make-instance 'ScreenListenerHandler)))
    (ScreenListenerHandler.jinit_0 this)
    this))

(defun ScreenListenerHandler.jinit_0 (this)
    (setf (slot-value this 'f_screenListenerInterface) (ScreenEmptyListener.jnew_0))
  this)

    
(defun ScreenListenerHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScreenListenerHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_setListener_1) (cl-defgeneric jm_setListener_1 (this p1)))
(cl-defmethod jm_setListener_1 ((this ScreenListenerHandler) l_screenListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_screenListenerInterface) l_screenListenerInterface))))

    
(unless (fboundp 'jm_fireWithState_1) (cl-defgeneric jm_fireWithState_1 (this p1)))
(cl-defmethod jm_fireWithState_1 ((this ScreenListenerHandler) l_isFullScreen)
  (let ()
    (cl-block jreturn
        (jm_onFullScreen_1 (JR.lexicalField this 'f_screenListenerInterface) l_isFullScreen))))

    
(unless (fboundp 'jm_fire_0) (cl-defgeneric jm_fire_0 (this)))
(cl-defmethod jm_fire_0 ((this ScreenListenerHandler))
  (let ()
    (cl-block jreturn
        (jm_onFullScreenDisplay_0 (JR.lexicalField this 'f_screenListenerInterface)))))


(JR.classPackage "ScreenListenerHandler" "org.allbinary.graphics")

