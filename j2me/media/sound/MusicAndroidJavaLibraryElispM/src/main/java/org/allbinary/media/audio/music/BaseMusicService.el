;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio.music

(defclass BaseMusicService (Service)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonStateStrings :initform nil)
   (f_ALREADY_PLAYING :initform nil)
   (f_WAITING_FOR_MUSIC_TO_END :initform nil)
   (f_player :initform nil)
   (f_songId :initform 0)
   (f_leftVolume :initform 0)
   (f_rightVolume :initform 0)))

;A member class instead of a local class using the method's player and intent since most of the converted languages do not have local classes.
(defclass BaseMusicService_MusicRunnable (ARunnable)
  ((f_baseMusicService :initform nil)
   (f_player :initform nil)
   (f_intent :initform nil)))

        
(defun BaseMusicService_MusicRunnable.jnew_3 (l_baseMusicService l_player l_intent)
  (let ((this (make-instance 'BaseMusicService_MusicRunnable)))
    (JR.rememberOuter this)
    (BaseMusicService_MusicRunnable.jinit_3 this l_baseMusicService l_player l_intent)
    this))

(defun BaseMusicService_MusicRunnable.jinit_3 (this l_baseMusicService l_player l_intent)
  (JR.superInit "ARunnable" 0 this)
        
        
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_baseMusicService) l_baseMusicService)
            (setf (JR.lexicalField this 'f_player) l_player)
            (setf (JR.lexicalField this 'f_intent) l_intent)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this BaseMusicService_MusicRunnable))
  (let (l_logUtil l_commonStrings l_commonStateStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (setf l_commonStateStrings (CommonStateStrings.jm_getInstance_0))
            (condition-case jcaught (progn
                (cl-block jbreak (while (jm_isPlaying_0 (JR.lexicalField this 'f_player))
                        (cl-block jcontinue
                    (jm_putF_3 l_logUtil (slot-value (JR.lexicalField this 'f_baseMusicService) 'f_WAITING_FOR_MUSIC_TO_END) this (slot-value l_commonStateStrings 'f_ON_START_COMMAND))
                    (Thread.jm_sleep_1 1200))))
                (jm_onStartCommandIntent_1 (JR.lexicalField this 'f_baseMusicService) (JR.lexicalField this 'f_intent))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStateStrings 'f_ON_START_COMMAND) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BaseMusicService_MusicRunnable" "ARunnable")


(defun BaseMusicService.jnew_0 ()
  (let ((this (make-instance 'BaseMusicService)))
    (BaseMusicService.jinit_0 this)
    this))

(defun BaseMusicService.jinit_0 (this)
  (JR.superInit "Service" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonStateStrings) (CommonStateStrings.jm_getInstance_0))
    (setf (slot-value this 'f_ALREADY_PLAYING) "This is one song per music service")
    (setf (slot-value this 'f_WAITING_FOR_MUSIC_TO_END) "Waiting for music to end")
    (setf (slot-value this 'f_player) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))
    (setf (slot-value this 'f_songId) (JR.i32 (- 1)))
    (setf (slot-value this 'f_leftVolume) (JR.i32 (- 1)))
    (setf (slot-value this 'f_rightVolume) (JR.i32 (- 1)))
  this)

    
(unless (fboundp 'jm_onBind_1) (cl-defgeneric jm_onBind_1 (this p1)))
(cl-defmethod jm_onBind_1 ((this BaseMusicService) l_intent)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_BIND))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_onCreate_0) (cl-defgeneric jm_onCreate_0 (this)))
(cl-defmethod jm_onCreate_0 ((this BaseMusicService))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_CREATE)))))

    
(unless (fboundp 'jm_onDestroy_0) (cl-defgeneric jm_onDestroy_0 (this)))
(cl-defmethod jm_onDestroy_0 ((this BaseMusicService))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_DESTROY))
        (if (not (eq (JR.lexicalField this 'f_player) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_PAUSE))
            (jm_stop_0 (JR.lexicalField this 'f_player))
            (jm_reset_0 (JR.lexicalField this 'f_player))
            (jm_release_0 (JR.lexicalField this 'f_player)))))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this BaseMusicService))
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_player) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_PAUSE))
            (jm_pause_0 (JR.lexicalField this 'f_player)))))))

    
(unless (fboundp 'jm_resume_0) (cl-defgeneric jm_resume_0 (this)))
(cl-defmethod jm_resume_0 ((this BaseMusicService))
  (let ()
    (cl-block jreturn
        (if (and (not (eq (JR.lexicalField this 'f_player) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (not (jm_isPlaying_0 (JR.lexicalField this 'f_player))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_RESUME))
            (jm_start_0 (JR.lexicalField this 'f_player)))))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this BaseMusicService))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_player) (MediaPlayer.jm_create_2 this (JR.lexicalField this 'f_songId)))
        (jm_setVolume_2 (JR.lexicalField this 'f_player) (/ (float (JR.lexicalField this 'f_leftVolume)) 100.0) (/ (float (JR.lexicalField this 'f_rightVolume)) 100.0))
        (jm_setLooping_1 (JR.lexicalField this 'f_player) nil)
        (jm_start_0 (JR.lexicalField this 'f_player)))))

    
(unless (fboundp 'jm_onStart_2) (cl-defgeneric jm_onStart_2 (this p1 p2)))
(cl-defmethod jm_onStart_2 ((this BaseMusicService) l_intent l_startid)
  (let ()
    (cl-block jreturn
        (jm_onStartCommandIntent_1 this l_intent)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_START)))))

    
(unless (fboundp 'jm_onStartCommand_3) (cl-defgeneric jm_onStartCommand_3 (this p1 p2 p3)))
(cl-defmethod jm_onStartCommand_3 ((this BaseMusicService) l_intent l_flags l_startId)
  (let ()
    (cl-block jreturn
        (jm_onStartCommandIntent_1 this l_intent)
        (cl-return-from jreturn (Service.jstatic_START_STICKY)))))

    
(unless (fboundp 'jm_onStartCommandIntent_1) (cl-defgeneric jm_onStartCommandIntent_1 (this p1)))
(cl-defmethod jm_onStartCommandIntent_1 ((this BaseMusicService) l_intent)
  (let (l_musicStrings l_command l_player l_runnable l_thread)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_ON_START_COMMAND))
        (setf l_musicStrings (MusicStrings.jm_getInstance_0))
        (if (not (null l_intent))
            (progn
            (setf l_command (jm_getIntExtra_2 l_intent (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_ON_START_COMMAND) (JR.i32 (- 1))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_COMMAND_LABEL) (JR.str l_command)) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_ON_START_COMMAND))
            (if (= l_command 1)
                (progn
                (jm_pause_0 this)
                (cl-return-from jreturn))
                (if (= l_command 2)
                (progn
                (jm_resume_0 this)
                (cl-return-from jreturn))
                (progn
                (setf (JR.lexicalField this 'f_songId) (jm_getIntExtra_2 l_intent (slot-value l_musicStrings 'f_SONG_EXTRA) (JR.i32 (- 1))))
                (setf (JR.lexicalField this 'f_leftVolume) (jm_getIntExtra_2 l_intent (slot-value l_musicStrings 'f_LEFT_VOLUME) (JR.i32 (- 1))))
                (setf (JR.lexicalField this 'f_rightVolume) (jm_getIntExtra_2 l_intent (slot-value l_musicStrings 'f_RIGHT_VOLUME) (JR.i32 (- 1))))))))
            (progn
            (JR.throw (JR.newException "RuntimeException" "Started service without intent"))))
        (if (/= (JR.lexicalField this 'f_songId) (JR.i32 (- 1)))
            (progn
            (System.jm_gc_0)
            (if (and (not (eq (JR.lexicalField this 'f_player) (NullAndroidCanvas.jstatic_NULL_MEDIA_PLAYER))) (jm_isPlaying_0 (JR.lexicalField this 'f_player)))
                (progn
                (setf l_player (JR.lexicalField this 'f_player))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.lexicalField this 'f_ALREADY_PLAYING) this (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_ON_START_COMMAND))
                (setf l_runnable (let ((*JR.enclosingInstance* this)) (BaseMusicService_MusicRunnable.jnew_3 this l_player l_intent)))
                (setf l_thread (Thread.jnew_1 l_runnable))
                (jm_start_0 l_thread)
                (cl-return-from jreturn)))
            (jm_start_0 this))))))
(JR.inheritStatics "BaseMusicService" "Service")


(JR.classPackage "BaseMusicService" "org.allbinary.media.audio.music")

