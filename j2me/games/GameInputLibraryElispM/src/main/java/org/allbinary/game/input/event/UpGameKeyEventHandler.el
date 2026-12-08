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

(defclass UpGameKeyEventHandler (UpGameKeyEventHandlerBase)
  ((f_playerInputIdFactory :initform nil)))

(defvar UpGameKeyEventHandler.jcell_instance :jnone)
(defun UpGameKeyEventHandler.jstatic_instance ()
  (when (eq UpGameKeyEventHandler.jcell_instance :jnone) (setq UpGameKeyEventHandler.jcell_instance nil) (setq UpGameKeyEventHandler.jcell_instance (UpGameKeyEventHandler.jnew_0)))
  UpGameKeyEventHandler.jcell_instance)
(defun UpGameKeyEventHandler.jset_instance (value) (setq UpGameKeyEventHandler.jcell_instance value))
(gv-define-simple-setter UpGameKeyEventHandler.jstatic_instance UpGameKeyEventHandler.jset_instance)

(defvar UpGameKeyEventHandler.jcell_instanceArray :jnone)
(defun UpGameKeyEventHandler.jstatic_instanceArray ()
  (when (eq UpGameKeyEventHandler.jcell_instanceArray :jnone) (setq UpGameKeyEventHandler.jcell_instanceArray nil) (setq UpGameKeyEventHandler.jcell_instanceArray (vector (UpGameKeyEventHandlerBase.jnew_0) (UpGameKeyEventHandlerBase.jnew_0) (UpGameKeyEventHandlerBase.jnew_0) (UpGameKeyEventHandlerBase.jnew_0) (UpGameKeyEventHandlerBase.jnew_0) (UpGameKeyEventHandlerBase.jnew_0))))
  UpGameKeyEventHandler.jcell_instanceArray)
(defun UpGameKeyEventHandler.jset_instanceArray (value) (setq UpGameKeyEventHandler.jcell_instanceArray value))
(gv-define-simple-setter UpGameKeyEventHandler.jstatic_instanceArray UpGameKeyEventHandler.jset_instanceArray)

    
(defun UpGameKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UpGameKeyEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceForDevice_1) (cl-defgeneric jm_getInstanceForDevice_1 (this p1)))
(cl-defmethod jm_getInstanceForDevice_1 ((this UpGameKeyEventHandler) l_deviceId)
  (let (l_playerInputId)
    (cl-block jreturn
        (setf l_playerInputId (jm_getPlayerForDevice_1 (JR.lexicalField this 'f_playerInputIdFactory) l_deviceId))
        (cl-return-from jreturn (aref (UpGameKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(unless (fboundp 'jm_getInstanceForPlayer_1) (cl-defgeneric jm_getInstanceForPlayer_1 (this p1)))
(cl-defmethod jm_getInstanceForPlayer_1 ((this UpGameKeyEventHandler) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (UpGameKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(defun UpGameKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'UpGameKeyEventHandler)))
    (UpGameKeyEventHandler.jinit_0 this)
    this))

(defun UpGameKeyEventHandler.jinit_0 (this)
  (JR.superInit "UpGameKeyEventHandlerBase" 0 this)
    (setf (slot-value this 'f_playerInputIdFactory) (LocalPlayerInputIdFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this UpGameKeyEventHandler))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpGameKeyEventHandlerBase) (function jm_removeAllListeners_0) this)
        (progn
            (setf l_index (JR.i32 (- (length (UpGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (UpGameKeyEventHandler.jstatic_instanceArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this UpGameKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpGameKeyEventHandlerBase) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (UpGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListenerSingleThreaded_1 (aref (UpGameKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this UpGameKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpGameKeyEventHandlerBase) (function jm_removeListener_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (UpGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListener_1 (aref (UpGameKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "UpGameKeyEventHandler" "UpGameKeyEventHandlerBase")


(JR.classPackage "UpGameKeyEventHandler" "org.allbinary.game.input.event")

