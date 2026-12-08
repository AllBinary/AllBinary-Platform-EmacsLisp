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

(defclass UpKeyEventHandler (UpKeyEventHandlerBase)
  ((f_playerInputIdFactory :initform nil)))

(defvar UpKeyEventHandler.jcell_instance :jnone)
(defun UpKeyEventHandler.jstatic_instance ()
  (when (eq UpKeyEventHandler.jcell_instance :jnone) (setq UpKeyEventHandler.jcell_instance nil) (setq UpKeyEventHandler.jcell_instance (UpKeyEventHandler.jnew_0)))
  UpKeyEventHandler.jcell_instance)
(defun UpKeyEventHandler.jset_instance (value) (setq UpKeyEventHandler.jcell_instance value))
(gv-define-simple-setter UpKeyEventHandler.jstatic_instance UpKeyEventHandler.jset_instance)

(defvar UpKeyEventHandler.jcell_instanceArray :jnone)
(defun UpKeyEventHandler.jstatic_instanceArray ()
  (when (eq UpKeyEventHandler.jcell_instanceArray :jnone) (setq UpKeyEventHandler.jcell_instanceArray nil) (setq UpKeyEventHandler.jcell_instanceArray (vector (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0) (UpKeyEventHandlerBase.jnew_0))))
  UpKeyEventHandler.jcell_instanceArray)
(defun UpKeyEventHandler.jset_instanceArray (value) (setq UpKeyEventHandler.jcell_instanceArray value))
(gv-define-simple-setter UpKeyEventHandler.jstatic_instanceArray UpKeyEventHandler.jset_instanceArray)

    
(defun UpKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UpKeyEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceForDevice_1) (cl-defgeneric jm_getInstanceForDevice_1 (this p1)))
(cl-defmethod jm_getInstanceForDevice_1 ((this UpKeyEventHandler) l_deviceId)
  (let (l_playerInputId)
    (cl-block jreturn
        (setf l_playerInputId (jm_getPlayerForDevice_1 (JR.lexicalField this 'f_playerInputIdFactory) l_deviceId))
        (cl-return-from jreturn (aref (UpKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(unless (fboundp 'jm_getInstanceForPlayer_1) (cl-defgeneric jm_getInstanceForPlayer_1 (this p1)))
(cl-defmethod jm_getInstanceForPlayer_1 ((this UpKeyEventHandler) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (UpKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(defun UpKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'UpKeyEventHandler)))
    (UpKeyEventHandler.jinit_0 this)
    this))

(defun UpKeyEventHandler.jinit_0 (this)
  (JR.superInit "UpKeyEventHandlerBase" 0 this)
    (setf (slot-value this 'f_playerInputIdFactory) (LocalPlayerInputIdFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this UpKeyEventHandler))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpKeyEventHandlerBase) (function jm_removeAllListeners_0) this)
        (progn
            (setf l_index (JR.i32 (- (length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (UpKeyEventHandler.jstatic_instanceArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this UpKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpKeyEventHandlerBase) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListenerSingleThreaded_1 (aref (UpKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this UpKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote UpKeyEventHandlerBase) (function jm_removeListener_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (UpKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListener_1 (aref (UpKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "UpKeyEventHandler" "UpKeyEventHandlerBase")


(JR.classPackage "UpKeyEventHandler" "org.allbinary.game.input.event")

