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

(defclass GameNotificationHud (BasicHud)
  ((f_METHOD_NAME :initform nil)
   (f_lastGameNotificationEvent :initform nil)))

(JR.registerInterfaces (quote GameNotificationHud) (quote (GameNotificationListenerInterface )))

(defvar GameNotificationHud.jcell_NULL_GAME_NOTIFICATION :jnone)
(defun GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION ()
  (when (eq GameNotificationHud.jcell_NULL_GAME_NOTIFICATION :jnone) (setq GameNotificationHud.jcell_NULL_GAME_NOTIFICATION nil) (setq GameNotificationHud.jcell_NULL_GAME_NOTIFICATION (GameNotificationHud.jnew_4 (slot-value (BasicHudFactory.jm_getInstance_0) 'f_TOPCENTER) (slot-value (BasicHudFactory.jm_getInstance_0) 'f_HORIZONTAL) 0 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED))))
  GameNotificationHud.jcell_NULL_GAME_NOTIFICATION)
(defun GameNotificationHud.jset_NULL_GAME_NOTIFICATION (value) (setq GameNotificationHud.jcell_NULL_GAME_NOTIFICATION value))
(gv-define-simple-setter GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION GameNotificationHud.jset_NULL_GAME_NOTIFICATION)

    
(defun GameNotificationHud.jnew_4 (l_location l_direction l_bufferZone l_basicColor)
  (let ((this (make-instance 'GameNotificationHud)))
    (GameNotificationHud.jinit_4 this l_location l_direction l_bufferZone l_basicColor)
    this))

(defun GameNotificationHud.jinit_4 (this l_location l_direction l_bufferZone l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction l_bufferZone l_basicColor)
    (setf (slot-value this 'f_METHOD_NAME) "onGameNotificationEvent")
    (setf (slot-value this 'f_lastGameNotificationEvent) (GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT)) nil)))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameNotificationHud) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onGameNotificationEvent_1) (cl-defgeneric jm_onGameNotificationEvent_1 (this p1)))
(cl-defmethod jm_onGameNotificationEvent_1 ((this GameNotificationHud) l_gameNotificationEvent)
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_lastGameNotificationEvent) l_gameNotificationEvent))
            (progn
            (setf (JR.lexicalField this 'f_lastGameNotificationEvent) l_gameNotificationEvent)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getString_0 l_gameNotificationEvent) this (JR.lexicalField this 'f_METHOD_NAME))))
        (jm_add_4 this (jm_getString_0 l_gameNotificationEvent) (jm_getSeconds_0 l_gameNotificationEvent) (jm_getBasicColorP_0 l_gameNotificationEvent) (jm_getPermanent_0 l_gameNotificationEvent)))))

    
(unless (fboundp 'jm_add_4) (cl-defgeneric jm_add_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_add_4 ((this GameNotificationHud) l_string l_seconds l_basicColor l_permanent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processTick_0) (cl-defgeneric jm_processTick_0 (this)))
(cl-defmethod jm_processTick_0 ((this GameNotificationHud))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GameNotificationHud) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clear_0) (cl-defgeneric jm_clear_0 (this)))
(cl-defmethod jm_clear_0 ((this GameNotificationHud))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "GameNotificationHud" "BasicHud")
(JR.inheritStatics "GameNotificationHud" "GameNotificationListenerInterface")


(JR.classPackage "GameNotificationHud" "org.allbinary.game.ag.layer.hud.basic.notification")

