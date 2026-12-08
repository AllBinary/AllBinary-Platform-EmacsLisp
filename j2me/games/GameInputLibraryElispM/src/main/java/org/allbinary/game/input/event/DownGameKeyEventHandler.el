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

(defclass DownGameKeyEventHandler (DownGameKeyEventHandlerBase)
  ((f_playerInputIdFactory :initform nil)))

(defvar DownGameKeyEventHandler.jcell_instance :jnone)
(defun DownGameKeyEventHandler.jstatic_instance ()
  (when (eq DownGameKeyEventHandler.jcell_instance :jnone) (setq DownGameKeyEventHandler.jcell_instance nil) (setq DownGameKeyEventHandler.jcell_instance (DownGameKeyEventHandler.jnew_0)))
  DownGameKeyEventHandler.jcell_instance)
(defun DownGameKeyEventHandler.jset_instance (value) (setq DownGameKeyEventHandler.jcell_instance value))
(gv-define-simple-setter DownGameKeyEventHandler.jstatic_instance DownGameKeyEventHandler.jset_instance)

(defvar DownGameKeyEventHandler.jcell_instanceArray :jnone)
(defun DownGameKeyEventHandler.jstatic_instanceArray ()
  (when (eq DownGameKeyEventHandler.jcell_instanceArray :jnone) (setq DownGameKeyEventHandler.jcell_instanceArray nil) (setq DownGameKeyEventHandler.jcell_instanceArray (vector (DownGameKeyEventHandlerBase.jnew_0) (DownGameKeyEventHandlerBase.jnew_0) (DownGameKeyEventHandlerBase.jnew_0) (DownGameKeyEventHandlerBase.jnew_0) (DownGameKeyEventHandlerBase.jnew_0) (DownGameKeyEventHandlerBase.jnew_0))))
  DownGameKeyEventHandler.jcell_instanceArray)
(defun DownGameKeyEventHandler.jset_instanceArray (value) (setq DownGameKeyEventHandler.jcell_instanceArray value))
(gv-define-simple-setter DownGameKeyEventHandler.jstatic_instanceArray DownGameKeyEventHandler.jset_instanceArray)

    
(defun DownGameKeyEventHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DownGameKeyEventHandler.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceForDevice_1) (cl-defgeneric jm_getInstanceForDevice_1 (this p1)))
(cl-defmethod jm_getInstanceForDevice_1 ((this DownGameKeyEventHandler) l_deviceId)
  (let (l_playerInputId)
    (cl-block jreturn
        (setf l_playerInputId (jm_getPlayerForDevice_1 (JR.lexicalField this 'f_playerInputIdFactory) l_deviceId))
        (cl-return-from jreturn (aref (DownGameKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(unless (fboundp 'jm_getInstanceForPlayer_1) (cl-defgeneric jm_getInstanceForPlayer_1 (this p1)))
(cl-defmethod jm_getInstanceForPlayer_1 ((this DownGameKeyEventHandler) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (DownGameKeyEventHandler.jstatic_instanceArray) l_playerInputId)))))

    
(defun DownGameKeyEventHandler.jnew_0 ()
  (let ((this (make-instance 'DownGameKeyEventHandler)))
    (DownGameKeyEventHandler.jinit_0 this)
    this))

(defun DownGameKeyEventHandler.jinit_0 (this)
  (JR.superInit "DownGameKeyEventHandlerBase" 0 this)
    (setf (slot-value this 'f_playerInputIdFactory) (LocalPlayerInputIdFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_removeAllListeners_0) (cl-defgeneric jm_removeAllListeners_0 (this)))
(cl-defmethod jm_removeAllListeners_0 ((this DownGameKeyEventHandler))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownGameKeyEventHandlerBase) (function jm_removeAllListeners_0) this)
        (progn
            (setf l_index (JR.i32 (- (length (DownGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (DownGameKeyEventHandler.jstatic_instanceArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListenerSingleThreaded_1) (cl-defgeneric jm_removeListenerSingleThreaded_1 (this p1)))
(cl-defmethod jm_removeListenerSingleThreaded_1 ((this DownGameKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownGameKeyEventHandlerBase) (function jm_removeListenerSingleThreaded_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (DownGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListenerSingleThreaded_1 (aref (DownGameKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeListener_1) (cl-defgeneric jm_removeListener_1 (this p1)))
(cl-defmethod jm_removeListener_1 ((this DownGameKeyEventHandler) l_eventListenerInterface)
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote DownGameKeyEventHandlerBase) (function jm_removeListener_1) this l_eventListenerInterface)
        (progn
            (setf l_index (JR.i32 (- (length (DownGameKeyEventHandler.jstatic_instanceArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeListener_1 (aref (DownGameKeyEventHandler.jstatic_instanceArray) l_index) l_eventListenerInterface))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "DownGameKeyEventHandler" "DownGameKeyEventHandlerBase")


(JR.classPackage "DownGameKeyEventHandler" "org.allbinary.game.input.event")

