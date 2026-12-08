;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio

(defclass AndroidMediaPlayerWrapperListener (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_androidMediaPlayerWrapper :initform nil)
   (f_mOnBufferingUpdateListener :initform nil)
   (f_mOnPreparedListener :initform nil)
   (f_mOnErrorListener :initform nil)
   (f_mOnCompletionListener :initform nil)))

(defclass AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener (JObject)
  ())

(JR.registerInterfaces (quote AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener) (quote (MediaPlayer_OnBufferingUpdateListener )))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jnew_0 ()
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_0 this)
    this))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_onBufferingUpdate_2) (cl-defgeneric jm_onBufferingUpdate_2 (this p1 p2)))
(cl-defmethod jm_onBufferingUpdate_2 ((this AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener) l_mediaPlayer l_i)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener" "MediaPlayer_OnBufferingUpdateListener")


(defclass AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener (JObject)
  ())

(JR.registerInterfaces (quote AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener) (quote (MediaPlayer_OnPreparedListener )))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jnew_0 ()
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_0 this)
    this))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_onPrepared_1) (cl-defgeneric jm_onPrepared_1 (this p1)))
(cl-defmethod jm_onPrepared_1 ((this AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener) l_mp)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener" "MediaPlayer_OnPreparedListener")


(defclass AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener (JObject)
  ())

(JR.registerInterfaces (quote AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener) (quote (MediaPlayer_OnErrorListener )))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jnew_0 ()
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_0 this)
    this))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_onError_3) (cl-defgeneric jm_onError_3 (this p1 p2 p3)))
(cl-defmethod jm_onError_3 ((this AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener) l_mp l_what l_extra)
  (let ()
    (cl-block jreturn
            (cl-return-from jreturn nil))))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener" "MediaPlayer_OnErrorListener")


(defclass AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener (JObject)
  ())

(JR.registerInterfaces (quote AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener) (quote (MediaPlayer_OnCompletionListener )))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jnew_0 ()
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_0 this)
    this))

(defun AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener.jinit_0 (this)
  this)

        
(unless (fboundp 'jm_onCompletion_1) (cl-defgeneric jm_onCompletion_1 (this p1)))
(cl-defmethod jm_onCompletion_1 ((this AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener) l_mp)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener" "MediaPlayer_OnCompletionListener")


(defclass AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener (AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener)
  ((f_ON_BUFFERING_UPDATE :initform nil)
   (f_androidMediaPlayerWrapperListener :initform nil)))

        
(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_1 (l_androidMediaPlayerWrapperListener)
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_1 this l_androidMediaPlayerWrapperListener)
    this))

(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_1 (this l_androidMediaPlayerWrapperListener)
  (JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener" 0 this)
        (setf (slot-value this 'f_ON_BUFFERING_UPDATE) "onBufferingUpdate()")
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) l_androidMediaPlayerWrapperListener)))
  this)

        
(unless (fboundp 'jm_onBufferingUpdate_2) (cl-defgeneric jm_onBufferingUpdate_2 (this p1 p2)))
(cl-defmethod jm_onBufferingUpdate_2 ((this AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener) l_mediaPlayer l_i)
  (let (l_logUtil)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_putF_3 l_logUtil (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Update buffer: ") l_i) "%")) this (JR.lexicalField this 'f_ON_BUFFERING_UPDATE))
            (jm_update_1 (slot-value (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) 'f_androidMediaPlayerWrapper) (PlayerListener.jstatic_DEVICE_UNAVAILABLE)))))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener" "AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener")


(defclass AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener (AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener)
  ((f_ON_PREPARE :initform nil)
   (f_androidMediaPlayerWrapperListener :initform nil)))

        
(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_1 (l_androidMediaPlayerWrapperListener)
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_1 this l_androidMediaPlayerWrapperListener)
    this))

(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_1 (this l_androidMediaPlayerWrapperListener)
  (JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener" 0 this)
        (setf (slot-value this 'f_ON_PREPARE) "onPrepare()")
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) l_androidMediaPlayerWrapperListener)))
  this)

        
(unless (fboundp 'jm_onPrepared_1) (cl-defgeneric jm_onPrepared_1 (this p1)))
(cl-defmethod jm_onPrepared_1 ((this AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener) l_mp)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) this (JR.lexicalField this 'f_ON_PREPARE))
            (jm_update_1 (slot-value (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) 'f_androidMediaPlayerWrapper) (PlayerListener.jstatic_DEVICE_AVAILABLE)))))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener" "AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener")


(defclass AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener (AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener)
  ((f_ON_ERROR :initform nil)
   (f_androidMediaPlayerWrapperListener :initform nil)))

        
(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_1 (l_androidMediaPlayerWrapperListener)
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_1 this l_androidMediaPlayerWrapperListener)
    this))

(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_1 (this l_androidMediaPlayerWrapperListener)
  (JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener" 0 this)
        (setf (slot-value this 'f_ON_ERROR) "onError()")
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) l_androidMediaPlayerWrapperListener)))
  this)

        
(unless (fboundp 'jm_onError_3) (cl-defgeneric jm_onError_3 (this p1 p2 p3)))
(cl-defmethod jm_onError_3 ((this AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener) l_mp l_what l_extra)
  (let (l_logUtil)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) "What: ") l_what) " Extra: ") l_extra)) this (JR.lexicalField this 'f_ON_ERROR))
            (jm_update_1 (slot-value (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) 'f_androidMediaPlayerWrapper) (PlayerListener.jstatic_ERROR))
            (cl-return-from jreturn t))))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener" "AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener")


(defclass AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener (AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener)
  ((f_ON_COMPLETE :initform nil)
   (f_androidMediaPlayerWrapperListener :initform nil)))

        
(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_1 (l_androidMediaPlayerWrapperListener)
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener)))
    (JR.rememberOuter this)
    (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_1 this l_androidMediaPlayerWrapperListener)
    this))

(defun AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_1 (this l_androidMediaPlayerWrapperListener)
  (JR.superInit "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener" 0 this)
        (setf (slot-value this 'f_ON_COMPLETE) "onComplete()")
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) l_androidMediaPlayerWrapperListener)))
  this)

        
(unless (fboundp 'jm_onCompletion_1) (cl-defgeneric jm_onCompletion_1 (this p1)))
(cl-defmethod jm_onCompletion_1 ((this AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener) l_mp)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 l_logUtil (slot-value l_commonStrings 'f_START) this (JR.lexicalField this 'f_ON_COMPLETE))
            (jm_update_1 (slot-value (JR.lexicalField this 'f_androidMediaPlayerWrapperListener) 'f_androidMediaPlayerWrapper) (PlayerListener.jstatic_END_OF_MEDIA)))))
(JR.inheritStatics "AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener" "AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener")


    
(defun AndroidMediaPlayerWrapperListener.jnew_1 (l_androidMediaPlayerWrapper)
  (let ((this (make-instance 'AndroidMediaPlayerWrapperListener)))
    (AndroidMediaPlayerWrapperListener.jinit_1 this l_androidMediaPlayerWrapper)
    this))

(defun AndroidMediaPlayerWrapperListener.jinit_1 (this l_androidMediaPlayerWrapper)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_androidMediaPlayerWrapper) (AndroidMediaPlayerWrapper.jstatic_NULL_ANDROID_MEDIA_PLAYER_WRAPPER))
    (setf (slot-value this 'f_mOnBufferingUpdateListener) (let ((*JR.enclosingInstance* this)) (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jnew_1 this)))
    (setf (slot-value this 'f_mOnPreparedListener) (let ((*JR.enclosingInstance* this)) (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jnew_1 this)))
    (setf (slot-value this 'f_mOnErrorListener) (let ((*JR.enclosingInstance* this)) (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jnew_1 this)))
    (setf (slot-value this 'f_mOnCompletionListener) (let ((*JR.enclosingInstance* this)) (AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jnew_1 this)))
  (let (l_mediaPlayer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (setf (JR.lexicalField this 'f_androidMediaPlayerWrapper) l_androidMediaPlayerWrapper)
            (setf l_mediaPlayer (jm_getMediaPlayer_0 l_androidMediaPlayerWrapper))
            (jm_setOnCompletionListener_1 l_mediaPlayer (JR.lexicalField this 'f_mOnCompletionListener))
            (jm_setOnBufferingUpdateListener_1 l_mediaPlayer (JR.lexicalField this 'f_mOnBufferingUpdateListener))
            (jm_setOnPreparedListener_1 l_mediaPlayer (JR.lexicalField this 'f_mOnPreparedListener))
            (jm_setOnErrorListener_1 l_mediaPlayer (JR.lexicalField this 'f_mOnErrorListener))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)


(JR.classPackage "AndroidMediaPlayerWrapperListener" "org.allbinary.media.audio")

