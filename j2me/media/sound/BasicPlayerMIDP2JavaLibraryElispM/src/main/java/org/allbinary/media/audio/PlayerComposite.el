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

;BasicPlayerMIDP2
(defclass PlayerComposite (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_player :initform nil)
   (f_timeElapsedHelper :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)))

(JR.registerInterfaces (quote PlayerComposite) (quote (Controllable Player )))

    
(defun PlayerComposite.jnew_2 (l_player l_repeatTime)
  (let ((this (make-instance 'PlayerComposite)))
    (PlayerComposite.jinit_2 this l_player l_repeatTime)
    this))

(defun PlayerComposite.jinit_2 (this l_player l_repeatTime)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_timeElapsedHelper) (TimeDelayHelper.jnew_1 0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_player) l_player)
        (setf (slot-value (JR.lexicalField this 'f_timeElapsedHelper) 'f_delay) l_repeatTime)))
  this)

    
(unless (fboundp 'jm_addPlayerListener_1) (cl-defgeneric jm_addPlayerListener_1 (this p1)))
(cl-defmethod jm_addPlayerListener_1 ((this PlayerComposite) l_playerListener)
  (let ()
    (cl-block jreturn
        (jm_addPlayerListener_1 (JR.lexicalField this 'f_player) l_playerListener))))

    
(unless (fboundp 'jm_removePlayerListener_1) (cl-defgeneric jm_removePlayerListener_1 (this p1)))
(cl-defmethod jm_removePlayerListener_1 ((this PlayerComposite) l_playerListener)
  (let ()
    (cl-block jreturn
        (jm_removePlayerListener_1 (JR.lexicalField this 'f_player) l_playerListener))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (jm_close_0 (JR.lexicalField this 'f_player)))))

    
(unless (fboundp 'jm_deallocate_0) (cl-defgeneric jm_deallocate_0 (this)))
(cl-defmethod jm_deallocate_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (jm_deallocate_0 (JR.lexicalField this 'f_player)))))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getContentType_0 (JR.lexicalField this 'f_player))))))

    
(unless (fboundp 'jm_getDuration_0) (cl-defgeneric jm_getDuration_0 (this)))
(cl-defmethod jm_getDuration_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDuration_0 (JR.lexicalField this 'f_player))))))

    
(unless (fboundp 'jm_getMediaTime_0) (cl-defgeneric jm_getMediaTime_0 (this)))
(cl-defmethod jm_getMediaTime_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMediaTime_0 (JR.lexicalField this 'f_player))))))

    
(unless (fboundp 'jm_getTimeBase_0) (cl-defgeneric jm_getTimeBase_0 (this)))
(cl-defmethod jm_getTimeBase_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTimeBase_0 (JR.lexicalField this 'f_player))))))

    
(unless (fboundp 'jm_setTimeBase_1) (cl-defgeneric jm_setTimeBase_1 (this p1)))
(cl-defmethod jm_setTimeBase_1 ((this PlayerComposite) l_timeBase)
  (let ()
    (cl-block jreturn
        (jm_setTimeBase_1 (JR.lexicalField this 'f_player) l_timeBase))))

    
(unless (fboundp 'jm_prefetch_0) (cl-defgeneric jm_prefetch_0 (this)))
(cl-defmethod jm_prefetch_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_prefetch_0 (JR.lexicalField this 'f_player))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "prefetch" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_realize_0) (cl-defgeneric jm_realize_0 (this)))
(cl-defmethod jm_realize_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_realize_0 (JR.lexicalField this 'f_player))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "realize" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getState_0) (cl-defgeneric jm_getState_0 (this)))
(cl-defmethod jm_getState_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getState_0 (JR.lexicalField this 'f_player))))))

    
(unless (fboundp 'jm_setLoopCount_1) (cl-defgeneric jm_setLoopCount_1 (this p1)))
(cl-defmethod jm_setLoopCount_1 ((this PlayerComposite) l_count)
  (let ()
    (cl-block jreturn
        (jm_setLoopCount_1 (JR.lexicalField this 'f_player) l_count))))

    
(unless (fboundp 'jm_setMediaTime_1) (cl-defgeneric jm_setMediaTime_1 (this p1)))
(cl-defmethod jm_setMediaTime_1 ((this PlayerComposite) l_now)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_setMediaTime_1 (JR.lexicalField this 'f_player) l_now))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setMediaTime" l_e)
            (cl-return-from jreturn (JR.i64 (JR.i32 (- 1)))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isTime_1 (JR.lexicalField this 'f_timeElapsedHelper) (slot-value (JR.lexicalField this 'f_gameTickTimeDelayHelper) 'f_startTime))
                (progn
                (jm_start_0 (JR.lexicalField this 'f_player))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_stop_0 (JR.lexicalField this 'f_player))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "stop" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getControl_1) (cl-defgeneric jm_getControl_1 (this p1)))
(cl-defmethod jm_getControl_1 ((this PlayerComposite) l_controlType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getControl_1 (JR.lexicalField this 'f_player) l_controlType)))))

    
(unless (fboundp 'jm_getControls_0) (cl-defgeneric jm_getControls_0 (this)))
(cl-defmethod jm_getControls_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setVolume_2) (cl-defgeneric jm_setVolume_2 (this p1 p2)))
(cl-defmethod jm_setVolume_2 ((this PlayerComposite) l_leftVolume l_rightVolume)
  (let (l_controllable2)
    (cl-block jreturn
        (setf l_controllable2 (JR.lexicalField this 'f_player))
        (jm_setVolume_2 l_controllable2 l_leftVolume l_rightVolume))))

    
(unless (fboundp 'jm_getPlayerP_0) (cl-defgeneric jm_getPlayerP_0 (this)))
(cl-defmethod jm_getPlayerP_0 ((this PlayerComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_player)))))
(JR.inheritStatics "PlayerComposite" "Controllable")
(JR.inheritStatics "PlayerComposite" "Player")


(JR.classPackage "PlayerComposite" "org.allbinary.media.audio")

