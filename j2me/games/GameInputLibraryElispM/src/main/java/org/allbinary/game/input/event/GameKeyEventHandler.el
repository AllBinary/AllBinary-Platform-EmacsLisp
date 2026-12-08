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
;;;; package org.allbinary.game.input.event

(defclass GameKeyEventHandler (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_pressGameKeyEventHandler :initform nil)
   (f_upGameKeyEventHandler :initform nil)
   (f_downGameKeyEventHandler :initform nil)))

(defvar GameKeyEventHandler.jcell_instance :jnone)
(defun GameKeyEventHandler.jstatic_instance ()
  (when (eq GameKeyEventHandler.jcell_instance :jnone) (setq GameKeyEventHandler.jcell_instance nil) (setq GameKeyEventHandler.jcell_instance (GameKeyEventHandler.jnew_0)))
  GameKeyEventHandler.jcell_instance)
(defun GameKeyEventHandler.jset_instance (value) (setq GameKeyEventHandler.jcell_instance value))
(gv-define-simple-setter GameKeyEventHandler.jstatic_instance GameKeyEventHandler.jset_instance)

(defun GameKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'GameKeyEventHandler)))
    (GameKeyEventHandler.jinit_0 this)
    this))

(defun GameKeyEventHandler.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_pressGameKeyEventHandler) (PressGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upGameKeyEventHandler) (UpGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_downGameKeyEventHandler) (DownGameKeyEventHandler.jm_getInstance_0))
  this)

    
(defun GameKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameKeyEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this GameKeyEventHandler))
  (let ()
    (cl-block jreturn
        (jm_removeAllListeners_0 (JR.lexicalField this 'f_pressGameKeyEventHandler))
        (jm_removeAllListeners_0 (JR.lexicalField this 'f_upGameKeyEventHandler))
        (jm_removeAllListeners_0 (JR.lexicalField this 'f_downGameKeyEventHandler)))))

    
(unless (fboundp 'jm_addListenerForPlayer_2) (cl-defgeneric jm_addListenerForPlayer_2 (this p1 p2)))
(cl-defmethod jm_addListenerForPlayer_2 ((this GameKeyEventHandler) l_eventListenerInterface l_playerInputId)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_eventListenerInterface) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD_LISTENER))
        (jm_addListenerSingleThreaded_1 (JR.lexicalField this 'f_pressGameKeyEventHandler) l_eventListenerInterface)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_playerInputId) l_eventListenerInterface)
        (jm_addListenerSingleThreaded_1 (jm_getInstanceForPlayer_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_playerInputId) l_eventListenerInterface))))

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this GameKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_eventListenerInterface) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD_LISTENER))
        (jm_addListenerSingleThreaded_1 (JR.lexicalField this 'f_pressGameKeyEventHandler) l_eventListenerInterface)
        (jm_addListenerSingleThreaded_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_eventListenerInterface)
        (jm_addListenerSingleThreaded_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_eventListenerInterface))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this GameKeyEventHandler) l_eventListenerInterface)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_eventListenerInterface) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_REMOVE_LISTENER))
        (jm_removeListenerSingleThreaded_1 (JR.lexicalField this 'f_pressGameKeyEventHandler) l_eventListenerInterface)
        (jm_removeListenerSingleThreaded_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_eventListenerInterface)
        (jm_removeListenerSingleThreaded_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_eventListenerInterface))))


(JR.classPackage "GameKeyEventHandler" "org.allbinary.game.input.event")

