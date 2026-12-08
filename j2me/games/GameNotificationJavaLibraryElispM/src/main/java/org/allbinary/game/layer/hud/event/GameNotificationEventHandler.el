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

(defclass GameNotificationEventHandler (BasicEventHandler)
  ((f_enabled :initform nil)))

(defvar GameNotificationEventHandler.jcell_instance :jnone)
(defun GameNotificationEventHandler.jstatic_instance ()
  (when (eq GameNotificationEventHandler.jcell_instance :jnone) (setq GameNotificationEventHandler.jcell_instance nil) (setq GameNotificationEventHandler.jcell_instance (GameNotificationEventHandler.jnew_0)))
  GameNotificationEventHandler.jcell_instance)
(defun GameNotificationEventHandler.jset_instance (value) (setq GameNotificationEventHandler.jcell_instance value))
(gv-define-simple-setter GameNotificationEventHandler.jstatic_instance GameNotificationEventHandler.jset_instance)

    
(defun GameNotificationEventHandler.jnew_0 ()
  (let ((this (make-instance 'GameNotificationEventHandler)))
    (GameNotificationEventHandler.jinit_0 this)
    this))

(defun GameNotificationEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
    (setf (slot-value this 'f_enabled) t)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this GameNotificationEventHandler))
  (let (l_eventListenerInterface l_list)
    (cl-block jreturn
        (setf l_eventListenerInterface (NullEventListener.jstatic_NULL_EVENT_LISTENER))
        (setf l_list (JR.lexicalField this 'f_eventListenerInterfaceList))
        (if (> (jm_size_0 l_list) 0)
            (progn
            (setf l_eventListenerInterface (aref (slot-value l_list 'f_objectArray) 0))))
        (JR.superCall (quote BasicEventHandler) (function jm_removeAllListeners_0) this)
        (if (not (eq l_eventListenerInterface (NullEventListener.jstatic_NULL_EVENT_LISTENER)))
            (progn
            (jm_addListenerInterface_1 this l_eventListenerInterface))))))

    
(defun GameNotificationEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameNotificationEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GameNotificationEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_gameNotificationListenerInterface)
    (cl-block jreturn
        (if (not (JR.lexicalField this 'f_enabled))
            (progn
            (cl-return-from jreturn)))
        (setf l_gameNotificationListenerInterface l_eventListenerInterface)
        (jm_onGameNotificationEvent_1 l_gameNotificationListenerInterface l_eventObject)))))
(JR.inheritStatics "GameNotificationEventHandler" "BasicEventHandler")


(JR.classPackage "GameNotificationEventHandler" "org.allbinary.game.layer.hud.event")

