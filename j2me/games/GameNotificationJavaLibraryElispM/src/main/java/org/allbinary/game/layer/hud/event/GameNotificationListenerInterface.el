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
;;;; package org.allbinary.game.layer.hud.event

(defclass GameNotificationListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote GameNotificationListenerInterface) (quote (EventListenerInterface )))

(defun GameNotificationListenerInterface.jnew_0 ()
  (let ((this (make-instance 'GameNotificationListenerInterface)))
    (GameNotificationListenerInterface.jinit_0 this)
    this))

(defun GameNotificationListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onGameNotificationEvent_1) (cl-defgeneric jm_onGameNotificationEvent_1 (this p1)))
(cl-defmethod jm_onGameNotificationEvent_1 ((this GameNotificationListenerInterface) l_gameNotificationEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onGameNotificationEvent")))
(JR.inheritStatics "GameNotificationListenerInterface" "EventListenerInterface")


(JR.classPackage "GameNotificationListenerInterface" "org.allbinary.game.layer.hud.event")

