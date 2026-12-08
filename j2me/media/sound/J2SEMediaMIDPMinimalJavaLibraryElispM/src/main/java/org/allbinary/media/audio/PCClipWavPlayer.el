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

(defclass PCClipWavPlayer (BasicPlayer)
  ((f_logUtil :initform nil)
   (f_audioInputStream :initform nil)
   (f_clip :initform nil)))

(JR.registerInterfaces (quote PCClipWavPlayer) (quote (LineListener )))

    
(defun PCClipWavPlayer.jnew_1 (l_inputStream)
  (let ((this (make-instance 'PCClipWavPlayer)))
    (PCClipWavPlayer.jinit_1 this l_inputStream)
    this))

(defun PCClipWavPlayer.jinit_1 (this l_inputStream)
  (JR.superInit "BasicPlayer" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_audioInputStream l_clip)
    (cl-block jreturn
        (setf l_audioInputStream (AudioInputStream.jnew_3 (ByteArrayInputStream.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT) 0))
        (setf l_clip (NullClip.jnew_0))
        (condition-case jcaught (progn
            (setf l_audioInputStream (AudioSystem.jm_getAudioInputStream_1 l_inputStream))
            (setf l_clip (jm_create_1 this l_audioInputStream))
            (if (null l_clip)
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Clip was null" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) (JR.newException "Exception"))
                (JR.throw (JR.newException "RuntimeException"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_audioInputStream) l_audioInputStream)
        (setf (JR.lexicalField this 'f_clip) l_clip)))
  this)

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let ()
    (cl-block jreturn
                (condition-case jcaught (progn
                    (jm_close2_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_close2_0) (cl-defgeneric jm_close2_0 (this)))
(cl-defmethod jm_close2_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_drain_0 (JR.lexicalField this 'f_clip))
        (jm_flush_0 (JR.lexicalField this 'f_clip))
        (jm_close_0 (JR.lexicalField this 'f_clip)))))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let ()
    (cl-block jreturn
                (condition-case jcaught (progn
                    (jm_start2_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_start2_0) (cl-defgeneric jm_start2_0 (this)))
(cl-defmethod jm_start2_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_setFramePosition_1 (JR.lexicalField this 'f_clip) 0)
        (jm_loop_1 (JR.lexicalField this 'f_clip) (jm_getLoopCount_0 this))
        (jm_start_0 (JR.lexicalField this 'f_clip))
        (JR.superCall (quote BasicPlayer) (function jm_start_0) this))))

    
(unless (fboundp 'jm_create_1) (cl-defgeneric jm_create_1 (this p1)))
(cl-defmethod jm_create_1 ((this PCClipWavPlayer) l_audioInputStream)
  (let (l_clip)
    (cl-block jreturn
        (setf l_clip (AudioSystem.jm_getClip_0))
        (jm_addLineListener_1 l_clip this)
        (jm_open_1 l_clip l_audioInputStream)
        (cl-return-from jreturn l_clip))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let ()
    (cl-block jreturn
                (condition-case jcaught (progn
                    (jm_stop2_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_stop2_0) (cl-defgeneric jm_stop2_0 (this)))
(cl-defmethod jm_stop2_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (jm_stop_0 (JR.lexicalField this 'f_clip))
        (JR.superCall (quote BasicPlayer) (function jm_stop_0) this))))

    
(unless (fboundp 'jm_getControl_1) (cl-defgeneric jm_getControl_1 (this p1)))
(cl-defmethod jm_getControl_1 ((this PCClipWavPlayer) l_controlType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullControl.jnew_0)))))

    
(unless (fboundp 'jm_getControls_0) (cl-defgeneric jm_getControls_0 (this)))
(cl-defmethod jm_getControls_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_setVolume_2) (cl-defgeneric jm_setVolume_2 (this p1 p2)))
(cl-defmethod jm_setVolume_2 ((this PCClipWavPlayer) l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn
        (jm_setVolumeF_1 this (/ (float l_leftVolume) 100.0)))))

    
(unless (fboundp 'jm_getVolume_0) (cl-defgeneric jm_getVolume_0 (this)))
(cl-defmethod jm_getVolume_0 ((this PCClipWavPlayer))
  (let (l_masterGainFloatControl)
    (cl-block jreturn
        (setf l_masterGainFloatControl (jm_getControl_1 (JR.lexicalField this 'f_clip) (slot-value (FloatControl.jstatic_Type) 'f_MASTER_GAIN)))
        (cl-return-from jreturn (float (JR.math_pow 10.0 (/ (jm_getValue_0 l_masterGainFloatControl) 20.0)))))))

    
(unless (fboundp 'jm_setVolumeF_1) (cl-defgeneric jm_setVolumeF_1 (this p1)))
(cl-defmethod jm_setVolumeF_1 ((this PCClipWavPlayer) l_volume)
  (let (l_masterGainFloatControl)
    (cl-block jreturn
        (if (or (< l_volume 0.0) (> l_volume 1.0))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Volume: " (JR.float l_volume))))))
        (setf l_masterGainFloatControl (jm_getControl_1 (JR.lexicalField this 'f_clip) (slot-value (FloatControl.jstatic_Type) 'f_MASTER_GAIN)))
        (jm_setValue_1 l_masterGainFloatControl (* 20.0 (float (JR.math_log10 l_volume)))))))

    
(unless (fboundp 'jm_getDuration_0) (cl-defgeneric jm_getDuration_0 (this)))
(cl-defmethod jm_getDuration_0 ((this PCClipWavPlayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getMicrosecondLength_0 (JR.lexicalField this 'f_clip)) 1000)))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this PCClipWavPlayer) l_event)
  (let (l_size l_listener l_index)
    (cl-block jreturn
        (if (jm_equals_1 (jm_getType_0 l_event) (slot-value (LineEvent.jstatic_Type) 'f_STOP))
            (progn
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_listenersList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_listener (jm_get_1 (JR.lexicalField this 'f_listenersList) l_size))
                (jm_playerUpdate_3 l_listener this (PlayerListener.jstatic_END_OF_MEDIA) nil))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))
(JR.inheritStatics "PCClipWavPlayer" "BasicPlayer")
(JR.inheritStatics "PCClipWavPlayer" "LineListener")


(JR.classPackage "PCClipWavPlayer" "org.allbinary.media.audio")

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

