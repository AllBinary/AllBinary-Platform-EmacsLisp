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

(defclass NoGameGameNotificationHud (GameNotificationHud)
  ())

    
(defun NoGameGameNotificationHud.jnew_0 ()
  (let ((this (make-instance 'NoGameGameNotificationHud)))
    (NoGameGameNotificationHud.jinit_0 this)
    this))

(defun NoGameGameNotificationHud.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameNotificationHud" 4 this (slot-value (BasicHudFactory.jm_getInstance_0) 'f_TOPCENTER) (slot-value (BasicHudFactory.jm_getInstance_0) 'f_HORIZONTAL) 2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED)) nil)
        (setf (JR.lexicalField this 'f_updateMaxWidth) 40)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 14)))
  this)
(JR.inheritStatics "NoGameGameNotificationHud" "GameNotificationHud")


(JR.classPackage "NoGameGameNotificationHud" "org.allbinary.game.ag.layer.hud.basic.notification")

