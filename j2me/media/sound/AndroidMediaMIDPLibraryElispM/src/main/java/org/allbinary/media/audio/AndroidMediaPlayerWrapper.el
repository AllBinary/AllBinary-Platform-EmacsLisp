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

(defclass AndroidMediaPlayerWrapper (BasicPlayer)
  ((f_logUtil :initform nil)
   (f_mediaPlayer :initform nil)))

(defvar AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER :jnone)
(defun AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER ()
  (when (eq AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER :jnone) (setq AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER nil) (setq AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER (AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0)))
  AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)
(defun AndroidMediaPlayerWrapper.jset_NULL_ANDROID_MEDIA_PLAYER_WRAPPER (value) (setq AndroidMediaPlayerWrapper.jcell_NULL_ANDROID_MEDIA_PLAYER_WRAPPER value))
(gv-define-simple-setter AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER AndroidMediaPlayerWrapper.jset_NULL_ANDROID_MEDIA_PLAYER_WRAPPER)

    
(defun AndroidMediaPlayerWrapper.jm_createPlayerWrapper_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (AndroidMediaPlayerWrapper.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AndroidMediaPlayerWrapper.jnew_1 (l_resource)
  (let ((this (make-instance 'AndroidMediaPlayerWrapper)))
    (AndroidMediaPlayerWrapper.jinit_1 this l_resource)
    this))

(defun AndroidMediaPlayerWrapper.jinit_1 (this l_resource)
  (JR.superInit "BasicPlayer" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_mediaPlayer) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))
  (let (l_resourceUtil l_mediaPlayer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq l_resource (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
                (progn
                nil)
                (progn
                (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
                (setf l_mediaPlayer (MediaPlayer.jm_create_2 (jm_getContext_0 l_resourceUtil) (jm_intValue_0 (jm_getResourceId_1 l_resourceUtil l_resource))))
                (if (null l_mediaPlayer)
                    (progn
                    (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Failed to create media player for: ") l_resource) " with id: ") (JR.toString (jm_getResourceId_1 l_resourceUtil l_resource))))))))
                (jm_setMediaPlayer_1 this l_mediaPlayer)
                (jm_setLooping_1 (JR.lexicalField this 'f_mediaPlayer) nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) l_resource) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_setLoopCount_1) (cl-defgeneric jm_setLoopCount_1 (this p1)))
(cl-defmethod jm_setLoopCount_1 ((this AndroidMediaPlayerWrapper) l_count)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicPlayer) (function jm_setLoopCount_1) this l_count)
        (if (and (not (eq (JR.lexicalField this 'f_mediaPlayer) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (not (null (JR.lexicalField this 'f_mediaPlayer))))
            (progn
            (if (= l_count 0)
                (progn
                (jm_setLooping_1 (JR.lexicalField this 'f_mediaPlayer) nil))
                (progn
                nil)))))))

    
(unless (fboundp 'jm_addPlayerListener_1) (cl-defgeneric jm_addPlayerListener_1 (this p1)))
(cl-defmethod jm_addPlayerListener_1 ((this AndroidMediaPlayerWrapper) l_playerListener)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicPlayer) (function jm_addPlayerListener_1) this l_playerListener))))

    
(unless (fboundp 'jm_removePlayerListener_1) (cl-defgeneric jm_removePlayerListener_1 (this p1)))
(cl-defmethod jm_removePlayerListener_1 ((this AndroidMediaPlayerWrapper) l_playerListener)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicPlayer) (function jm_removePlayerListener_1) this l_playerListener))))

    
(unless (fboundp 'jm_getState_0) (cl-defgeneric jm_getState_0 (this)))
(cl-defmethod jm_getState_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (if (jm_isPlaying_0 (JR.lexicalField this 'f_mediaPlayer))
            (progn
            (cl-return-from jreturn (Player.jstatic_STARTED)))
            (progn
            (cl-return-from jreturn (Player.jstatic_PREFETCHED)))))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_release_0 (JR.lexicalField this 'f_mediaPlayer))
            (setf (JR.lexicalField this 'f_mediaPlayer) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isPlaying_0 (JR.lexicalField this 'f_mediaPlayer))
                (progn
                (jm_pause_0 (JR.lexicalField this 'f_mediaPlayer))
                (jm_seekTo_1 (JR.lexicalField this 'f_mediaPlayer) 0)))
            (jm_start_0 (JR.lexicalField this 'f_mediaPlayer))
            (JR.superCall (quote BasicPlayer) (function jm_start_0) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_stop_0 (JR.lexicalField this 'f_mediaPlayer))
            (jm_prepare_0 (JR.lexicalField this 'f_mediaPlayer))
            (JR.superCall (quote BasicPlayer) (function jm_stop_0) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "stop" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this AndroidMediaPlayerWrapper) l_event)
  (let (l_size l_listener l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "LineEvent: " l_event) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_listenersList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_listener (aref (slot-value (JR.lexicalField this 'f_listenersList) 'f_objectArray) l_index))
            (jm_playerUpdate_3 l_listener this l_event (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setVolume_2) (cl-defgeneric jm_setVolume_2 (this p1 p2)))
(cl-defmethod jm_setVolume_2 ((this AndroidMediaPlayerWrapper) l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn
        (jm_setVolume_2 (JR.lexicalField this 'f_mediaPlayer) (/ (float l_leftVolume) 100.0) (/ (float l_rightVolume) 100.0)))))

    
(unless (fboundp 'jm_getDuration_0) (cl-defgeneric jm_getDuration_0 (this)))
(cl-defmethod jm_getDuration_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (jm_getDuration_0 (JR.lexicalField this 'f_mediaPlayer)))))))

    
(unless (fboundp 'jm_setMediaPlayer_1) (cl-defgeneric jm_setMediaPlayer_1 (this p1)))
(cl-defmethod jm_setMediaPlayer_1 ((this AndroidMediaPlayerWrapper) l_mediaPlayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mediaPlayer) l_mediaPlayer))))

    
(unless (fboundp 'jm_getMediaPlayer_0) (cl-defgeneric jm_getMediaPlayer_0 (this)))
(cl-defmethod jm_getMediaPlayer_0 ((this AndroidMediaPlayerWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mediaPlayer)))))
(JR.inheritStatics "AndroidMediaPlayerWrapper" "BasicPlayer")


(JR.classPackage "AndroidMediaPlayerWrapper" "org.allbinary.media.audio")

