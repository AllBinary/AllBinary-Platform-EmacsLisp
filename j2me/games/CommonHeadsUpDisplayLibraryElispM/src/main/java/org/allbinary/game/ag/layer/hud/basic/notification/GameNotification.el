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
;;;; package org.allbinary.game.ag.layer.hud.basic.notification

(defclass GameNotification (JObject)
  ((f_stringList :initform nil)
   (f_timeList :initform nil)
   (f_colorList :initform nil)))

(defvar GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT :jnone)
(defun GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT ()
  (when (eq GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT :jnone) (setq GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT nil) (setq GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT (GameNotificationEvent.jnew_5 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE))))
  GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT)
(defun GameNotification.jset_NULL_GAME_NOTIFICATION_EVENT (value) (setq GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT value))
(gv-define-simple-setter GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT GameNotification.jset_NULL_GAME_NOTIFICATION_EVENT)

(defun GameNotification.jnew_0 ()
  (let ((this (make-instance 'GameNotification)))
    (GameNotification.jinit_0 this)
    this))

(defun GameNotification.jinit_0 (this)
    (setf (slot-value this 'f_stringList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_timeList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_colorList) (BasicArrayListD.jnew_0))
  this)

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this GameNotification) l_string l_seconds l_basicColor)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_stringList) l_string))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_stringList) l_string)
            (jm_add_1 (JR.lexicalField this 'f_timeList) l_seconds)
            (jm_add_1 (JR.lexicalField this 'f_colorList) l_basicColor))))))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this GameNotification))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_stringList))
        (jm_clear_0 (JR.lexicalField this 'f_timeList))
        (jm_clear_0 (JR.lexicalField this 'f_colorList)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this GameNotification))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (JR.lexicalField this 'f_stringList))))))


(JR.classPackage "GameNotification" "org.allbinary.game.ag.layer.hud.basic.notification")

