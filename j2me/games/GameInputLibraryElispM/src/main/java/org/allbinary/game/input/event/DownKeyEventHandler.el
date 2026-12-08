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

(defclass DownKeyEventHandler (DownKeyEventHandlerBase)
  ((f_playerInputIdFactory :initform nil)))

(defvar DownKeyEventHandler.jcell_instance :jnone)
(defun DownKeyEventHandler.jstatic_instance ()
  (when (eq DownKeyEventHandler.jcell_instance :jnone) (setq DownKeyEventHandler.jcell_instance nil) (setq DownKeyEventHandler.jcell_instance (DownKeyEventHandler.jnew_0)))
  DownKeyEventHandler.jcell_instance)
(defun DownKeyEventHandler.jset_instance (value) (setq DownKeyEventHandler.jcell_instance value))
(gv-define-simple-setter DownKeyEventHandler.jstatic_instance DownKeyEventHandler.jset_instance)

(defvar DownKeyEventHandler.jcell_instanceArray :jnone)
(defun DownKeyEventHandler.jstatic_instanceArray ()
  (when (eq DownKeyEventHandler.jcell_instanceArray :jnone) (setq DownKeyEventHandler.jcell_instanceArray nil) (setq DownKeyEventHandler.jcell_instanceArray (vector (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0) (DownKeyEventHandlerBase.jnew_0))))
  DownKeyEventHandler.jcell_instanceArray)
(defun DownKeyEventHandler.jset_instanceArray (value) (setq DownKeyEventHandler.jcell_instanceArray value))
(gv-define-simple-setter DownKeyEventHandler.jstatic_instanceArray DownKeyEventHandler.jset_instanceArray)

    
(defun DownKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DownKeyEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceForDevice_1) (cl-defgeneric jm_getInstanceForDevice_1 (this p1)))
(cl-defmethod jm_getInstanceForDevice_1 ((this DownKeyEventHandler) l_deviceId)
  (let (l_playerInputId)
    (cl-block jreturn
        (setf l_playerInputId (jm_getPlayerForDevice_1 (JR.lexicalField this 'f_playerInputIdFactory) l_deviceId))
        (cl-return-from jreturn (aref (DownKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(unless (fboundp 'jm_getInstanceForPlayer_1) (cl-defgeneric jm_getInstanceForPlayer_1 (this p1)))
(cl-defmethod jm_getInstanceForPlayer_1 ((this DownKeyEventHandler) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (DownKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(defun DownKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'DownKeyEventHandler)))
    (DownKeyEventHandler.jinit_0 this)
    this))

(defun DownKeyEventHandler.jinit_0 (this)
  (JR.superInit "DownKeyEventHandlerBase" 0 this)
    (setf (slot-value this 'f_playerInputIdFactory) (LocalPlayerInputIdFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this DownKeyEventHandler))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownKeyEventHandlerBase) (function jm_removeAllListeners_0) this)
        (progn
            (setf l_index (JR.i32 (- (length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (DownKeyEventHandler.jstatic_instanceArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this DownKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownKeyEventHandlerBase) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListenerSingleThreaded_1 (aref (DownKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this DownKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownKeyEventHandlerBase) (function jm_removeListener_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (DownKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListener_1 (aref (DownKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "DownKeyEventHandler" "DownKeyEventHandlerBase")


(JR.classPackage "DownKeyEventHandler" "org.allbinary.game.input.event")

