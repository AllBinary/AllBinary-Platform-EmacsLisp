;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.audio.music

(defclass MusicManager (JObject)
  ((f_commonStrings :initform nil)
   (f_commonSeps :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_playerStateUtil :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_playerListener :initform nil)
   (f_PLAY :initform nil)
   (f_SONG :initform nil)
   (f_NEXT_SONG :initform nil)
   (f_STOPPING :initform nil)
   (f_ENDING :initform nil)
   (f_WAITING_FOR_MEDIA_TO_END :initform nil)
   (f_ALREADY_PLAYING :initform nil)
   (f_ALREADY_ENDED :initform nil)
   (f_songList :initform nil)
   (f_currentSongSound :initform nil)
   (f_nextSongSound :initform nil)
   (f_reset :initform nil)
   (f_noDuration :initform nil)
   (f_stopped :initform nil)))

;Handle Media ending for Avian
(defclass MusicManager_MusicManagerPlayerListener (JObject)
  ((f_musicManager :initform nil)))

(JR.registerInterfaces (quote MusicManager_MusicManagerPlayerListener) (quote (PlayerListener )))

        
(defun MusicManager_MusicManagerPlayerListener.jnew_1 (l_musicManager)
  (let ((this (make-instance 'MusicManager_MusicManagerPlayerListener)))
    (JR.rememberOuter this)
    (MusicManager_MusicManagerPlayerListener.jinit_1 this l_musicManager)
    this))

(defun MusicManager_MusicManagerPlayerListener.jinit_1 (this l_musicManager)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_musicManager) l_musicManager)))
  this)

        
(unless (fboundp 'jm_playerUpdate_3) (cl-defgeneric jm_playerUpdate_3 (this p1 p2 p3)))
(cl-defmethod jm_playerUpdate_3 ((this MusicManager_MusicManagerPlayerListener) l_player l_event l_eventData)
  (let ()
    (cl-block jreturn
            (PreLogUtil.jm_put_3 l_event this (slot-value (slot-value (JR.lexicalField this 'f_musicManager) 'f_commonStrings) 'f_PROCESS))
            (if (or (or (eq l_event (PlayerListener.jstatic_END_OF_MEDIA)) (eq l_event (PlayerListener.jstatic_STOPPED))) (eq l_event (PlayerListener.jstatic_CLOSED)))
                (progn
                (jm_reset_0 (JR.lexicalField this 'f_musicManager)))))))
(JR.inheritStatics "MusicManager_MusicManagerPlayerListener" "PlayerListener")


    
(defun MusicManager.jnew_2 (l_musicServiceClass l_songList)
  (let ((this (make-instance 'MusicManager)))
    (MusicManager.jinit_2 this l_musicServiceClass l_songList)
    this))

(defun MusicManager.jinit_2 (this l_musicServiceClass l_songList)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_playerStateUtil) (PlayerStateUtil.jm_getInstance_0))
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_playerListener) (let ((*JR.enclosingInstance* this)) (MusicManager_MusicManagerPlayerListener.jnew_1 this)))
    (setf (slot-value this 'f_PLAY) "Play ")
    (setf (slot-value this 'f_SONG) " for: ")
    (setf (slot-value this 'f_NEXT_SONG) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT) " Song: "))
    (setf (slot-value this 'f_STOPPING) "Stopping Current Song: ")
    (setf (slot-value this 'f_ENDING) "Ending Current Song: ")
    (setf (slot-value this 'f_WAITING_FOR_MEDIA_TO_END) "Waiting for media to end")
    (setf (slot-value this 'f_ALREADY_PLAYING) "Already Playing: ")
    (setf (slot-value this 'f_ALREADY_ENDED) "Last Song already ended: ")
    
    (setf (slot-value this 'f_currentSongSound) (NoSound.jm_getInstance_0))
    (setf (slot-value this 'f_nextSongSound) (NoSound.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_stopped) t)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_songList) l_songList)))
  this)

    
(unless (fboundp 'jm_startNewSong_0) (cl-defgeneric jm_startNewSong_0 (this)))
(cl-defmethod jm_startNewSong_0 ((this MusicManager))
  (let (l_randomSongSound)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_nextSongSound) (NoSound.jm_getInstance_0))
            (progn
            (setf l_randomSongSound (jm_getRandom_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_songList)))
            (jm_nextSong_3 this l_randomSongSound 0 0)))
        (jm_process_0 this))))

    
(unless (fboundp 'jm_nextSong_3) (cl-defgeneric jm_nextSong_3 (this p1 p2 p3)))
(cl-defmethod jm_nextSong_3 ((this MusicManager) l_nextSongSound l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_NEXT_SONG)) (jm_getResource_0 l_nextSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf (JR.lexicalField this 'f_nextSongSound) l_nextSongSound)
        (jm_reset_0 this)
        (setf (JR.lexicalField this 'f_stopped) nil))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this MusicManager))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_reset) t))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this MusicManager))
  (let (l_endingCurrentSongSound l_nextSongSound l_startingCurrentSongSound l_duration l_NO_DURATION_FOR l_resource)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (JR.lexicalField this 'f_stopped)
                (progn
                (cl-return-from jreturn)))
            (if (= (jm_size_0 (JR.lexicalField this 'f_songList)) 0)
                (progn
                (cl-return-from jreturn)))
            (if (or (and (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime)) (not (JR.lexicalField this 'f_noDuration))) (JR.lexicalField this 'f_reset))
                (progn
                (setf (JR.lexicalField this 'f_reset) nil)
                (setf (JR.lexicalField this 'f_noDuration) nil)
                (setf l_endingCurrentSongSound (JR.lexicalField this 'f_currentSongSound))
                (setf l_nextSongSound (JR.lexicalField this 'f_nextSongSound))
                (setf (JR.lexicalField this 'f_nextSongSound) (NoSound.jm_getInstance_0))
                (if (eq l_nextSongSound (NoSound.jm_getInstance_0))
                    (progn
                    (setf (JR.lexicalField this 'f_currentSongSound) (jm_getRandom_1 (BasicArrayListUtil.jm_getInstance_0) (JR.lexicalField this 'f_songList))))
                    (progn
                    (setf (JR.lexicalField this 'f_currentSongSound) l_nextSongSound)))
                (setf l_startingCurrentSongSound (JR.lexicalField this 'f_currentSongSound))
                (setf l_duration (JR.i64 (jm_getDuration_0 (JR.lexicalField this 'f_currentSongSound))))
                (setf (slot-value (JR.lexicalField this 'f_timeDelayHelper) 'f_delay) (JR.i32 l_duration))
                (if (<= l_duration 0)
                    (progn
                    (setf l_NO_DURATION_FOR "No Duration for: ")
                    (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_NO_DURATION_FOR) (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (jm_addPlayerListener_1 (jm_getPlayerP_0 (JR.lexicalField this 'f_currentSongSound)) (JR.lexicalField this 'f_playerListener))
                    (setf (JR.lexicalField this 'f_noDuration) t)))
                (if (not (eq l_endingCurrentSongSound (NoSound.jm_getInstance_0)))
                    (progn
                    (if (and (eq l_endingCurrentSongSound l_startingCurrentSongSound) (= (jm_getState_0 (jm_getPlayerP_0 l_endingCurrentSongSound)) (Player.jstatic_STARTED)))
                        (progn
                        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_ALREADY_PLAYING)) (jm_getResource_0 l_endingCurrentSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_STOPPING)) (jm_getResource_0 l_endingCurrentSongSound)) (JR.lexicalField this 'f_SONG)) l_duration)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                        (jm_stop_0 (jm_getPlayerP_0 l_endingCurrentSongSound))
                        (jm_waitForStateChange_2 this l_endingCurrentSongSound l_startingCurrentSongSound))
                        (progn
                        (if (= (jm_getState_0 (jm_getPlayerP_0 l_endingCurrentSongSound)) (Player.jstatic_STARTED))
                            (progn
                            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_STOPPING)) (jm_getResource_0 l_endingCurrentSongSound)) (JR.lexicalField this 'f_SONG)) l_duration)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                            (jm_stop_0 (jm_getPlayerP_0 l_endingCurrentSongSound))
                            (jm_waitForStateChange_2 this l_endingCurrentSongSound l_startingCurrentSongSound))
                            (progn
                            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_ALREADY_ENDED)) (JR.lexicalField this 'f_PLAY)) (jm_getResource_0 l_startingCurrentSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                            (if (AvianUtil.jm_isAvian_0)
                                (progn
                                (jm_stop_0 (jm_getPlayerP_0 l_endingCurrentSongSound))
                                (jm_stop_0 (jm_getPlayerP_0 l_startingCurrentSongSound))))
                            (jm_start_0 (jm_getPlayerP_0 l_startingCurrentSongSound)))))))
                    (progn
                    (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendlong_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_PLAY)) (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound))) (JR.lexicalField this 'f_SONG)) l_duration)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                    (jm_start_0 (jm_getPlayerP_0 (JR.lexicalField this 'f_currentSongSound)))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_resource (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (not (eq (JR.lexicalField this 'f_currentSongSound) (NoSound.jm_getInstance_0)))
                (progn
                (setf l_resource (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound)))))
            (PreLogUtil.jm_putOE_4 (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) l_resource) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_waitForStateChange_2) (cl-defgeneric jm_waitForStateChange_2 (this p1 p2)))
(cl-defmethod jm_waitForStateChange_2 ((this MusicManager) l_endingCurrentSongSound l_startingCurrentSongSound)
  (let ()
    (cl-block jreturn
        (cl-block jbreak (while (= (jm_getState_0 (jm_getPlayerP_0 l_endingCurrentSongSound)) (Player.jstatic_STARTED))
                (cl-block jcontinue
            (PreLogUtil.jm_put_3 (JR.lexicalField this 'f_WAITING_FOR_MEDIA_TO_END) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (Thread.jm_sleep_1 100))))
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_convert_1 (JR.lexicalField this 'f_playerStateUtil) (jm_getState_0 (jm_getPlayerP_0 l_endingCurrentSongSound)))) (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE)) (JR.lexicalField this 'f_PLAY)) (jm_getResource_0 l_startingCurrentSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (jm_start_0 (jm_getPlayerP_0 l_startingCurrentSongSound)))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this MusicManager))
  (let (l_currentSongSound l_resource)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_currentSongSound (JR.lexicalField this 'f_currentSongSound))
            (if (not (eq l_currentSongSound (NoSound.jm_getInstance_0)))
                (progn
                (setf (JR.lexicalField this 'f_stopped) t)
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_ENDING)) (jm_getResource_0 l_currentSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
                (jm_stop_0 (jm_getPlayerP_0 l_currentSongSound))))
            (jm_setStartTime_1 (JR.lexicalField this 'f_timeDelayHelper) 0)
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END)) (jm_toString_1 (StringUtil.jm_getInstance_0) l_currentSongSound))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_resource (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (not (eq (JR.lexicalField this 'f_currentSongSound) (NoSound.jm_getInstance_0)))
                (progn
                (setf l_resource (jm_getResource_0 (JR.lexicalField this 'f_currentSongSound)))))
            (PreLogUtil.jm_putOE_4 (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) l_resource) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "MusicManager" "org.allbinary.media.audio.music")

