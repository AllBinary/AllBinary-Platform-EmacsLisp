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
;;;; package org.allbinary.media.audio

;BasicPlayerMIDP2JavaLibrary
(defclass BasicPlayer (JObject)
  ((f_listenersList :initform nil)
   (f_timeBase :initform nil)
   (f_stateP :initform 0)
   (f_loopCountP :initform 0)))

(JR.registerInterfaces (quote BasicPlayer) (quote (Player TimeBaseInterface Controllable2 )))

(defvar BasicPlayer.jcell_CONTROL_TYPE :jnone)
(defun BasicPlayer.jstatic_CONTROL_TYPE ()
  (when (eq BasicPlayer.jcell_CONTROL_TYPE :jnone) (setq BasicPlayer.jcell_CONTROL_TYPE nil) (setq BasicPlayer.jcell_CONTROL_TYPE "ToneControl"))
  BasicPlayer.jcell_CONTROL_TYPE)
(defun BasicPlayer.jset_CONTROL_TYPE (value) (setq BasicPlayer.jcell_CONTROL_TYPE value))
(gv-define-simple-setter BasicPlayer.jstatic_CONTROL_TYPE BasicPlayer.jset_CONTROL_TYPE)

    
(defun BasicPlayer.jnew_0 ()
  (let ((this (make-instance 'BasicPlayer)))
    (BasicPlayer.jinit_0 this)
    this))

(defun BasicPlayer.jinit_0 (this)
    (setf (slot-value this 'f_listenersList) (BasicArrayListD.jnew_0))
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setLoopCount_1 this 0)
        (jm_setState_1 this (Player.jstatic_UNREALIZED))))
  this)

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_getControl_1) (cl-defgeneric jm_getControl_1 (this p1)))
(cl-defmethod jm_getControl_1 ((this BasicPlayer) l_controlType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullControl.jnew_0)))))

    
(unless (fboundp 'jm_getControls_0) (cl-defgeneric jm_getControls_0 (this)))
(cl-defmethod jm_getControls_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addPlayerListener_1) (cl-defgeneric jm_addPlayerListener_1 (this p1)))
(cl-defmethod jm_addPlayerListener_1 ((this BasicPlayer) l_playerListener)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_listenersList) l_playerListener))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_listenersList) l_playerListener))))))

    
(unless (fboundp 'jm_removePlayerListener_1) (cl-defgeneric jm_removePlayerListener_1 (this p1)))
(cl-defmethod jm_removePlayerListener_1 ((this BasicPlayer) l_playerListener)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_listenersList) l_playerListener))))

    
(unless (fboundp 'jm_getState_0) (cl-defgeneric jm_getState_0 (this)))
(cl-defmethod jm_getState_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_stateP)))))

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this BasicPlayer) l_state)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_stateP) l_state))))

    
(unless (fboundp 'jm_getDuration_0) (cl-defgeneric jm_getDuration_0 (this)))
(cl-defmethod jm_getDuration_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getMediaTime_0) (cl-defgeneric jm_getMediaTime_0 (this)))
(cl-defmethod jm_getMediaTime_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getTimeBase_0) (cl-defgeneric jm_getTimeBase_0 (this)))
(cl-defmethod jm_getTimeBase_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeBase)))))

    
(unless (fboundp 'jm_setTimeBase_1) (cl-defgeneric jm_setTimeBase_1 (this p1)))
(cl-defmethod jm_setTimeBase_1 ((this BasicPlayer) l_timeBase)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeBase) l_timeBase))))

    
(unless (fboundp 'jm_deallocate_0) (cl-defgeneric jm_deallocate_0 (this)))
(cl-defmethod jm_deallocate_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_prefetch_0) (cl-defgeneric jm_prefetch_0 (this)))
(cl-defmethod jm_prefetch_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_realize_0) (cl-defgeneric jm_realize_0 (this)))
(cl-defmethod jm_realize_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setLoopCount_1) (cl-defgeneric jm_setLoopCount_1 (this p1)))
(cl-defmethod jm_setLoopCount_1 ((this BasicPlayer) l_count)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loopCountP) l_count))))

    
(unless (fboundp 'jm_getLoopCount_0) (cl-defgeneric jm_getLoopCount_0 (this)))
(cl-defmethod jm_getLoopCount_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_loopCountP)))))

    
(unless (fboundp 'jm_setMediaTime_1) (cl-defgeneric jm_setMediaTime_1 (this p1)))
(cl-defmethod jm_setMediaTime_1 ((this BasicPlayer) l_now)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (jm_setState_1 this (Player.jstatic_STARTED)))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this BasicPlayer))
  (let ()
    (cl-block jreturn
        (jm_setState_1 this (Player.jstatic_PREFETCHED)))))

    
(unless (fboundp 'jm_setVolume_2) (cl-defgeneric jm_setVolume_2 (this p1 p2)))
(cl-defmethod jm_setVolume_2 ((this BasicPlayer) l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BasicPlayer" "Player")
(JR.inheritStatics "BasicPlayer" "TimeBaseInterface")
(JR.inheritStatics "BasicPlayer" "Controllable2")


(JR.classPackage "BasicPlayer" "org.allbinary.media.audio")

