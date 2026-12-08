;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.media.audio

(defclass NullClip (JObject)
  ())

(JR.registerInterfaces (quote NullClip) (quote (Clip )))

(defvar NullClip.jcell_NULL_CONTROL :jnone)
(defun NullClip.jstatic_NULL_CONTROL ()
  (when (eq NullClip.jcell_NULL_CONTROL :jnone) (setq NullClip.jcell_NULL_CONTROL nil) (setq NullClip.jcell_NULL_CONTROL (NullJ2SEControl.jnew_1 (slot-value (BooleanControl.jstatic_Type) 'f_MUTE))))
  NullClip.jcell_NULL_CONTROL)
(defun NullClip.jset_NULL_CONTROL (value) (setq NullClip.jcell_NULL_CONTROL value))
(gv-define-simple-setter NullClip.jstatic_NULL_CONTROL NullClip.jset_NULL_CONTROL)

(defun NullClip.jnew_0 ()
  (let ((this (make-instance 'NullClip)))
    (NullClip.jinit_0 this)
    this))

(defun NullClip.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_open_4) (cl-defgeneric jm_open_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_open_4 ((this NullClip) l_format l_data l_offset l_bufferSize)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_open_1) (cl-defgeneric jm_open_1 (this p1)))
(cl-defmethod jm_open_1 ((this NullClip) l_stream)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getFrameLength_0) (cl-defgeneric jm_getFrameLength_0 (this)))
(cl-defmethod jm_getFrameLength_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getMicrosecondLength_0) (cl-defgeneric jm_getMicrosecondLength_0 (this)))
(cl-defmethod jm_getMicrosecondLength_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setFramePosition_1) (cl-defgeneric jm_setFramePosition_1 (this p1)))
(cl-defmethod jm_setFramePosition_1 ((this NullClip) l_frames)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setMicrosecondPosition_1) (cl-defgeneric jm_setMicrosecondPosition_1 (this p1)))
(cl-defmethod jm_setMicrosecondPosition_1 ((this NullClip) l_microseconds)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setLoopPoints_2) (cl-defgeneric jm_setLoopPoints_2 (this p1 p2)))
(cl-defmethod jm_setLoopPoints_2 ((this NullClip) l_start l_end)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_loop_1) (cl-defgeneric jm_loop_1 (this p1)))
(cl-defmethod jm_loop_1 ((this NullClip) l_count)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_drain_0) (cl-defgeneric jm_drain_0 (this)))
(cl-defmethod jm_drain_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_flush_0) (cl-defgeneric jm_flush_0 (this)))
(cl-defmethod jm_flush_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isActive_0) (cl-defgeneric jm_isActive_0 (this)))
(cl-defmethod jm_isActive_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getFormat_0) (cl-defgeneric jm_getFormat_0 (this)))
(cl-defmethod jm_getFormat_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT)))))

    
(unless (fboundp 'jm_getBufferSize_0) (cl-defgeneric jm_getBufferSize_0 (this)))
(cl-defmethod jm_getBufferSize_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_available_0) (cl-defgeneric jm_available_0 (this)))
(cl-defmethod jm_available_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getFramePosition_0) (cl-defgeneric jm_getFramePosition_0 (this)))
(cl-defmethod jm_getFramePosition_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getLongFramePosition_0) (cl-defgeneric jm_getLongFramePosition_0 (this)))
(cl-defmethod jm_getLongFramePosition_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getMicrosecondPosition_0) (cl-defgeneric jm_getMicrosecondPosition_0 (this)))
(cl-defmethod jm_getMicrosecondPosition_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0.0))))

    
(unless (fboundp 'jm_getLineInfo_0) (cl-defgeneric jm_getLineInfo_0 (this)))
(cl-defmethod jm_getLineInfo_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Info.jnew_2 (JR.className this) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT))))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this NullClip))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isOpen_0) (cl-defgeneric jm_isOpen_0 (this)))
(cl-defmethod jm_isOpen_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getControls_0) (cl-defgeneric jm_getControls_0 (this)))
(cl-defmethod jm_getControls_0 ((this NullClip))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_isControlSupported_1) (cl-defgeneric jm_isControlSupported_1 (this p1)))
(cl-defmethod jm_isControlSupported_1 ((this NullClip) l_control)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getControl_1) (cl-defgeneric jm_getControl_1 (this p1)))
(cl-defmethod jm_getControl_1 ((this NullClip) l_control)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullClip.jstatic_NULL_CONTROL)))))

    
(unless (fboundp 'jm_addLineListener_1) (cl-defgeneric jm_addLineListener_1 (this p1)))
(cl-defmethod jm_addLineListener_1 ((this NullClip) l_listener)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeLineListener_1) (cl-defgeneric jm_removeLineListener_1 (this p1)))
(cl-defmethod jm_removeLineListener_1 ((this NullClip) l_listener)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullClip" "Clip")


(JR.classPackage "NullClip" "org.allbinary.media.audio")

