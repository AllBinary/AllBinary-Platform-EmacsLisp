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
;;;; package org.allbinary.game.input

(defclass TextNotificationUtil (JObject)
  ((f_TWO :initform nil)
   (f_FALSE :initform nil)
   (f_gameNotificationEventHandler :initform nil)))

(defvar TextNotificationUtil.jcell_instance :jnone)
(defun TextNotificationUtil.jstatic_instance ()
  (when (eq TextNotificationUtil.jcell_instance :jnone) (setq TextNotificationUtil.jcell_instance nil) (setq TextNotificationUtil.jcell_instance (TextNotificationUtil.jnew_0)))
  TextNotificationUtil.jcell_instance)
(defun TextNotificationUtil.jset_instance (value) (setq TextNotificationUtil.jcell_instance value))
(gv-define-simple-setter TextNotificationUtil.jstatic_instance TextNotificationUtil.jset_instance)

(defun TextNotificationUtil.jnew_0 ()
  (let ((this (make-instance 'TextNotificationUtil)))
    (TextNotificationUtil.jinit_0 this)
    this))

(defun TextNotificationUtil.jinit_0 (this)
    (setf (slot-value this 'f_TWO) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2))
    (setf (slot-value this 'f_FALSE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE))
    (setf (slot-value this 'f_gameNotificationEventHandler) (GameNotificationEventHandler.jm_getInstance_0))
  this)

    
(defun TextNotificationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TextNotificationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_fireError_1) (cl-defgeneric jm_fireError_1 (this p1)))
(cl-defmethod jm_fireError_1 ((this TextNotificationUtil) l_message)
  (let ()
    (cl-block jreturn
        (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (ErrorSound.jm_getInstance_0))
        (jm_fire_1 this l_message))))

    
(unless (fboundp 'jm_fireNew_1) (cl-defgeneric jm_fireNew_1 (this p1)))
(cl-defmethod jm_fireNew_1 ((this TextNotificationUtil) l_message)
  (let ()
    (cl-block jreturn
        (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
        (jm_fire_1 this l_message))))

    
(unless (fboundp 'jm_fireSuccess_1) (cl-defgeneric jm_fireSuccess_1 (this p1)))
(cl-defmethod jm_fireSuccess_1 ((this TextNotificationUtil) l_message)
  (let ()
    (cl-block jreturn
        (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
        (jm_fire_1 this l_message))))

    
(unless (fboundp 'jm_fire_1) (cl-defgeneric jm_fire_1 (this p1)))
(cl-defmethod jm_fire_1 ((this TextNotificationUtil) l_message)
  (let (l_gameNotificationEvent)
    (cl-block jreturn
        (setf l_gameNotificationEvent (GameNotificationEvent.jnew_5 this l_message (JR.lexicalField this 'f_TWO) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (JR.lexicalField this 'f_FALSE)))
        (jm_fireEvent_1 (JR.lexicalField this 'f_gameNotificationEventHandler) l_gameNotificationEvent))))


(JR.classPackage "TextNotificationUtil" "org.allbinary.game.input")

