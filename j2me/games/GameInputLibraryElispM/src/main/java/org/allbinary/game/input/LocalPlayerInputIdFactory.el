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
;;;; package org.allbinary.game.input

(defclass LocalPlayerInputIdFactory (JObject)
  ((f_logUtil :initform nil)
   (f_MAX_NUMBER_OF_PLAYERS :initform 0)
   (f_MAX_FAST_DEVICEID :initform 0)
   (f_deviceIdToplayerId :initform nil)
   (f_playerIdToDeviceId :initform nil)
   (f_playersInPlay :initform nil)
   (f_totalDevicesMapped :initform 0)))

(defvar LocalPlayerInputIdFactory.jcell_instance :jnone)
(defun LocalPlayerInputIdFactory.jstatic_instance ()
  (when (eq LocalPlayerInputIdFactory.jcell_instance :jnone) (setq LocalPlayerInputIdFactory.jcell_instance nil) (setq LocalPlayerInputIdFactory.jcell_instance (LocalPlayerInputIdFactory.jnew_0)))
  LocalPlayerInputIdFactory.jcell_instance)
(defun LocalPlayerInputIdFactory.jset_instance (value) (setq LocalPlayerInputIdFactory.jcell_instance value))
(gv-define-simple-setter LocalPlayerInputIdFactory.jstatic_instance LocalPlayerInputIdFactory.jset_instance)

    
(defun LocalPlayerInputIdFactory.jnew_0 ()
  (let ((this (make-instance 'LocalPlayerInputIdFactory)))
    (LocalPlayerInputIdFactory.jinit_0 this)
    this))

(defun LocalPlayerInputIdFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_MAX_NUMBER_OF_PLAYERS) 6)
    (setf (slot-value this 'f_MAX_FAST_DEVICEID) 65)
    (setf (slot-value this 'f_deviceIdToplayerId) (JR.tagArray "I" (JR.newArray 0 (JR.lexicalField this 'f_MAX_FAST_DEVICEID))))
    (setf (slot-value this 'f_playerIdToDeviceId) (JR.tagArray "I" (JR.newArray 0 (JR.lexicalField this 'f_MAX_NUMBER_OF_PLAYERS))))
    (setf (slot-value this 'f_playersInPlay) (JR.tagArray "Z" (JR.newArray nil (JR.lexicalField this 'f_MAX_NUMBER_OF_PLAYERS))))
    (setf (slot-value this 'f_totalDevicesMapped) 0)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (JR.lexicalField this 'f_deviceIdToplayerId)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_deviceIdToplayerId) l_index) (JR.i32 (- 1))))
                (setf l_index (JR.i32 (- l_index 1))))))))
  this)

    
(defun LocalPlayerInputIdFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LocalPlayerInputIdFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getDeviceId_1) (cl-defgeneric jm_getDeviceId_1 (this p1)))
(cl-defmethod jm_getDeviceId_1 ((this LocalPlayerInputIdFactory) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_playerIdToDeviceId) l_playerInputId)))))

    
(unless (fboundp 'jm_getPlayerForDevice_1) (cl-defgeneric jm_getPlayerForDevice_1 (this p1)))
(cl-defmethod jm_getPlayerForDevice_1 ((this LocalPlayerInputIdFactory) l_deviceId)
  (let (l_index l_playerInputId)
    (cl-block jreturn
        (setf l_index 0)
        (if (< l_deviceId (JR.lexicalField this 'f_MAX_FAST_DEVICEID))
            (progn
            (setf l_playerInputId (aref (JR.lexicalField this 'f_deviceIdToplayerId) l_deviceId))
            (if (/= l_playerInputId (JR.i32 (- 1)))
                (progn
                (cl-return-from jreturn l_playerInputId))))
            (progn
            (progn
                (setf l_index (JR.i32 (- (JR.lexicalField this 'f_totalDevicesMapped) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (if (= (aref (JR.lexicalField this 'f_playerIdToDeviceId) l_index) l_deviceId)
                    (progn
                    (cl-return-from jreturn l_index))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (setf l_index (JR.lexicalField this 'f_totalDevicesMapped))
        (if (< l_deviceId (JR.lexicalField this 'f_MAX_FAST_DEVICEID))
            (progn
            (setf (aref (JR.lexicalField this 'f_deviceIdToplayerId) l_deviceId) l_index))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Added DeviceId: ") l_deviceId) " beyond fast Id list")) this "getPlayerForDevice")))
        (setf (aref (JR.lexicalField this 'f_playerIdToDeviceId) l_index) l_deviceId)
        (jm_addPlayer_1 (AnalogLocationInputFactory.jm_getInstance_0) (JR.lexicalField this 'f_totalDevicesMapped))
        (setf (JR.lexicalField this 'f_totalDevicesMapped) (JR.i32 (+ (JR.lexicalField this 'f_totalDevicesMapped) 1)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Added DeviceId: ") l_deviceId) " at: ") l_index) " Total: ") (JR.lexicalField this 'f_totalDevicesMapped))) this "getPlayerForDevice")
        (cl-return-from jreturn l_index))))

    
(unless (fboundp 'jm_getTotalDevicesInPlay_0) (cl-defgeneric jm_getTotalDevicesInPlay_0 (this)))
(cl-defmethod jm_getTotalDevicesInPlay_0 ((this LocalPlayerInputIdFactory))
  (let (l_total l_index)
    (cl-block jreturn
        (setf l_total 0)
        (progn
            (setf l_index (JR.i32 (- (JR.lexicalField this 'f_totalDevicesMapped) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (if (eq (aref (JR.lexicalField this 'f_playersInPlay) l_index) t)
                (progn
                (setf l_total (JR.i32 (+ l_total 1))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn l_total))))

    
(unless (fboundp 'jm_isPlayerInPlay_1) (cl-defgeneric jm_isPlayerInPlay_1 (this p1)))
(cl-defmethod jm_isPlayerInPlay_1 ((this LocalPlayerInputIdFactory) l_playerInputId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_playersInPlay) l_playerInputId)))))

    
(unless (fboundp 'jm_setPlayerInPlay_1) (cl-defgeneric jm_setPlayerInPlay_1 (this p1)))
(cl-defmethod jm_setPlayerInPlay_1 ((this LocalPlayerInputIdFactory) l_playerInputId)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Setting PlayerInPlay with playerInputId: ") l_playerInputId)) this "setPlayerInPlay")
        (setf (aref (JR.lexicalField this 'f_playersInPlay) l_playerInputId) t))))

    
(unless (fboundp 'jm_setPlayerOutOfPlay_1) (cl-defgeneric jm_setPlayerOutOfPlay_1 (this p1)))
(cl-defmethod jm_setPlayerOutOfPlay_1 ((this LocalPlayerInputIdFactory) l_playerInputId)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Setting PlayerOutOfPlay with playerInputId: ") l_playerInputId)) this "setPlayerOutOfPlay")
        (setf (aref (JR.lexicalField this 'f_playersInPlay) l_playerInputId) nil))))

    
(unless (fboundp 'jm_getPlayersInPlay_0) (cl-defgeneric jm_getPlayersInPlay_0 (this)))
(cl-defmethod jm_getPlayersInPlay_0 ((this LocalPlayerInputIdFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playersInPlay)))))


(JR.classPackage "LocalPlayerInputIdFactory" "org.allbinary.game.input")

