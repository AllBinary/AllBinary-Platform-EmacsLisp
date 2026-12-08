;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio.music

(defclass MusicManager (JObject)
  ((f_PLAY :initform nil)
   (f_FOR :initform nil)
   (f_commonStrings :initform nil)
   (f_musicStrings :initform nil)
   (f_commonStateStrings :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_resourceUtil :initform nil)
   (f_androidServicesUtil :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_timeDelayHelper2 :initform nil)
   (f_songList :initform nil)
   (f_currentSongSound :initform nil)
   (f_nextSongSound :initform nil)
   (f_leftVolume :initform 0)
   (f_rightVolume :initform 0)
   (f_musicServiceClass :initform nil)
   (f_currentIntent :initform nil)))

    
(defun MusicManager.jnew_2 (l_musicServiceClass l_songList)
  (let ((this (make-instance 'MusicManager)))
    (MusicManager.jinit_2 this l_musicServiceClass l_songList)
    this))

(defun MusicManager.jinit_2 (this l_musicServiceClass l_songList)
    (setf (slot-value this 'f_PLAY) "Play ")
    (setf (slot-value this 'f_FOR) " for: ")
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_musicStrings) (MusicStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonStateStrings) (CommonStateStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_resourceUtil) (ResourceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_androidServicesUtil) (AndroidServicesUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_timeDelayHelper2) (TimeDelayHelper.jnew_1 1200))
    
    (setf (slot-value this 'f_currentSongSound) (NoSound.jm_getInstance_0))
    (setf (slot-value this 'f_nextSongSound) (NoSound.jm_getInstance_0))
    (setf (slot-value this 'f_leftVolume) 100)
    (setf (slot-value this 'f_rightVolume) 100)
    
    
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (JR.concat (slot-value (JR.lexicalField this 'f_commonStateStrings) 'f_CONTEXT) (JR.str (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_musicServiceClass) l_musicServiceClass)
        (setf (JR.lexicalField this 'f_currentIntent) (Intent.jnew_2 (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)) l_musicServiceClass))
        (setf (JR.lexicalField this 'f_songList) l_songList)))
  this)

    
(unless (fboundp 'jm_nextSong_3) (cl-defgeneric jm_nextSong_3 (this p1 p2 p3)))
(cl-defmethod jm_nextSong_3 ((this MusicManager) l_nextSongSound l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn
        (if (null l_nextSongSound)
            (progn
            (setf l_nextSongSound (NoSound.jm_getInstance_0))))
        (setf (JR.lexicalField this 'f_nextSongSound) l_nextSongSound)
        (setf (JR.lexicalField this 'f_leftVolume) l_leftVolume)
        (setf (JR.lexicalField this 'f_rightVolume) l_rightVolume)
        (jm_reset_0 this))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this MusicManager))
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) 0))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this MusicManager))
  (let ()
    (cl-block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_songList)) 0)
            (progn
            (cl-return-from jreturn)))
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (jm_startNewSong_0 this)
            (cl-return-from jreturn)))
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper2) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
            (progn
            (if (jm_isServiceRunning_1 (JR.lexicalField this 'f_androidServicesUtil) (jm_getName_0 (JR.lexicalField this 'f_musicServiceClass)))
                (progn
                nil)
                (progn
                (jm_startNewSong_0 this))))))))

    
(unless (fboundp 'jm_show_0) (cl-defgeneric jm_show_0 (this)))
(cl-defmethod jm_show_0 ((this MusicManager))
  (let (l_sound l_duration l_index)
    (cl-block jreturn
        (progn
            (setf l_index (jm_size_0 (JR.lexicalField this 'f_songList)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_sound (jm_get_1 (JR.lexicalField this 'f_songList) l_index))
            (setf l_duration (JR.i64 (jm_getDuration_0 l_sound)))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_PLAY)) (jm_getResource_0 l_sound)) (JR.lexicalField this 'f_FOR)) l_duration)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS)))))))))

    
(unless (fboundp 'jm_startNewSong_0) (cl-defgeneric jm_startNewSong_0 (this)))
(cl-defmethod jm_startNewSong_0 ((this MusicManager))
  (let (l_duration l_resource)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_stopService_1 (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)) (JR.lexicalField this 'f_currentIntent))
            (if (eq (JR.lexicalField this 'f_nextSongSound) (NoSound.jm_getInstance_0))
                (progn
                (setf (JR.lexicalField this 'f_currentSongSound) (jm_getRandom_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_songList))))
                (progn
                (setf (JR.lexicalField this 'f_currentSongSound) (JR.lexicalField this 'f_nextSongSound))
                (setf (JR.lexicalField this 'f_nextSongSound) (NoSound.jm_getInstance_0))))
            (setf l_duration (JR.i64 (jm_getDuration_0 (JR.lexicalField this 'f_currentSongSound))))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_PLAY)) (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound))) (JR.lexicalField this 'f_FOR)) l_duration)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) (JR.i32 l_duration))
            (jm_putExtra_2 (JR.lexicalField this 'f_currentIntent) (slot-value (JR.lexicalField this 'f_musicStrings) 'f_SONG_EXTRA) (jm_intValue_0 (jm_getResourceId_1 (JR.lexicalField this 'f_resourceUtil) (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound)))))
            (jm_putExtra_2 (JR.lexicalField this 'f_currentIntent) (slot-value (JR.lexicalField this 'f_musicStrings) 'f_LEFT_VOLUME) (JR.lexicalField this 'f_leftVolume))
            (jm_putExtra_2 (JR.lexicalField this 'f_currentIntent) (slot-value (JR.lexicalField this 'f_musicStrings) 'f_RIGHT_VOLUME) (JR.lexicalField this 'f_rightVolume))
            (jm_startService_1 (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)) (JR.lexicalField this 'f_currentIntent))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_resource (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (not (null (JR.lexicalField this 'f_currentSongSound)))
                (progn
                (setf l_resource (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound)))))
            (PreLogUtil.jm_putOE_4 (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) l_resource) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this MusicManager))
  (let ()
    (cl-block jreturn
        (jm_stopService_1 (jm_getContext_0 (JR.lexicalField this 'f_resourceUtil)) (JR.lexicalField this 'f_currentIntent)))))

    
(defun MusicManager.jm_pause_2 (l_activity l_musicServiceClass)
  (let (l_commonStateStrings l_musicPauseIntent)
    (cl-block jreturn
        (setf l_commonStateStrings (CommonStateStrings.jm_getInstance_0))
        (setf l_musicPauseIntent (Intent.jnew_2 l_activity l_musicServiceClass))
        (jm_putExtra_2 l_musicPauseIntent (slot-value l_commonStateStrings 'f_ON_START_COMMAND) 1)
        (jm_startService_1 l_activity l_musicPauseIntent))))

    
(defun MusicManager.jm_resume_2 (l_activity l_musicServiceClass)
  (let (l_commonStateStrings l_musicResumeIntent)
    (cl-block jreturn
        (if (jm_isServiceRunning_1 (AndroidServicesUtil.jm_getInstance_0) (jm_getName_0 l_musicServiceClass))
            (progn
            (setf l_commonStateStrings (CommonStateStrings.jm_getInstance_0))
            (setf l_musicResumeIntent (Intent.jnew_2 l_activity l_musicServiceClass))
            (jm_putExtra_2 l_musicResumeIntent (slot-value l_commonStateStrings 'f_ON_START_COMMAND) 2)
            (jm_startService_1 l_activity l_musicResumeIntent))))))


(JR.classPackage "MusicManager" "org.allbinary.media.audio.music")

