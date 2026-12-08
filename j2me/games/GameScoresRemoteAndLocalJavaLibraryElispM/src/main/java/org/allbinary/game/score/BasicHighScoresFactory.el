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
;;;; package org.allbinary.game.score

(defclass BasicHighScoresFactory (HighScoresBase)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_softwareInformation :initform nil)
   (f_highScoresArray :initform nil)
   (f_TOP :initform nil)
   (f_SCORES :initform nil)
   (f_PERSONAL_HIGH_SCORES :initform nil)
   (f_WORLD_TOP_SCORES :initform nil)
   (f_FETCH :initform nil)))

    
(defun BasicHighScoresFactory.jnew_2 (l_abeClientInformation l_softwareInformation)
  (let ((this (make-instance 'BasicHighScoresFactory)))
    (BasicHighScoresFactory.jinit_2 this l_abeClientInformation l_softwareInformation)
    this))

(defun BasicHighScoresFactory.jinit_2 (this l_abeClientInformation l_softwareInformation)
  (JR.superInit "HighScoresBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_highScoresArray) (JR.newArray nil 2))
    (setf (slot-value this 'f_TOP) "Top")
    (setf (slot-value this 'f_SCORES) "Scores")
    (setf (slot-value this 'f_PERSONAL_HIGH_SCORES) "Personal Top Scores")
    (setf (slot-value this 'f_WORLD_TOP_SCORES) "World Top Scores")
    (setf (slot-value this 'f_FETCH) "fetchHighScores")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_softwareInformation) l_softwareInformation)))
  this)

    
(unless (fboundp 'jm_fetchHighScores_2) (cl-defgeneric jm_fetchHighScores_2 (this p1 p2)))
(cl-defmethod jm_fetchHighScores_2 ((this BasicHighScoresFactory) l_gameInfo l_highScoresResultsListener)
  (if (or (and l_gameInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameInfo) (not (JR.instanceOf l_gameInfo 'GameInfo)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Getting Remote/Local HighScores" this (JR.lexicalField this 'f_FETCH))
        (jm_fetchHighScoresPreload_3 this l_gameInfo l_highScoresResultsListener t)))))

    
(unless (fboundp 'jm_fetchHighScoresPreload_3) (cl-defgeneric jm_fetchHighScoresPreload_3 (this p1 p2 p3)))
(cl-defmethod jm_fetchHighScoresPreload_3 ((this BasicHighScoresFactory) l_gameInfo l_highScoresResultsListener l_preload)
  (if (or (and l_gameInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'GameInfo) (not (JR.instanceOf l_gameInfo 'GameInfo)))) (cl-call-next-method)
  (let (l_logUtil l_gameType l_gameTypeFactory l_gameInfo2)
    (cl-block jreturn
        (jm_runTask_1 (SecondaryThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_score_BasicHighScoresFactory_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let (l_logUtil l_gameType l_gameTypeFactory l_gameInfo2)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (condition-case jcaught (progn
                    (jm_putF_3 l_logUtil (slot-value (slot-value (JR.enclosing this 'BasicHighScoresFactory) 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_FETCH))
                    (setf (aref (JR.lexicalField this 'f_highScoresArray) 0) (RecordStoreHighScores.jm_getInstance_6 (JR.lexicalField this 'f_abeClientInformation) l_gameInfo (JR.lexicalField this 'f_TOP) (JR.lexicalField this 'f_PERSONAL_HIGH_SCORES) (JR.lexicalField this 'f_SCORES) (ScoreComparator.jnew_1 t)))
                    (setf l_gameType (jm_getGameType_0 l_gameInfo))
                    (setf l_gameTypeFactory (GameTypeFactory.jm_getInstance_0))
                    (setf l_gameInfo2 l_gameInfo)
                    (if (or (eq l_gameType (slot-value l_gameTypeFactory 'f_SINGLE_PLAYER)) (eq l_gameType (slot-value l_gameTypeFactory 'f_BOT)))
                        (progn
                        (setf l_gameInfo2 (slot-value (BasicHighScoresGameInfoFactory.jm_getInstance_0) 'f_SINGLE_PLAYER_SERVER)))
                        (if (eq l_gameType (slot-value l_gameTypeFactory 'f_MULTI_PLAYER))
                        (progn
                        (setf l_gameInfo2 (slot-value (BasicHighScoresGameInfoFactory.jm_getInstance_0) 'f_MULTI_PLAYER_SERVER)))))
                    (setf (aref (JR.lexicalField this 'f_highScoresArray) 1) (RemoteHighScores.jm_getInstancePreload_7 (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_softwareInformation) l_gameInfo2 (JR.lexicalField this 'f_WORLD_TOP_SCORES) (JR.lexicalField this 'f_SCORES) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE) l_preload))
                    (jm_putF_3 l_logUtil (slot-value (slot-value (JR.enclosing this 'BasicHighScoresFactory) 'f_commonStrings) 'f_END) this (JR.lexicalField this 'f_FETCH))
                    (setf (slot-value (LastFetchHighScoresFactory.jm_getInstance_0) 'f_highScoresArray) (JR.lexicalField this 'f_highScoresArray))
                    (jm_setHighScoresArray_1 l_highScoresResultsListener (JR.lexicalField this 'f_highScoresArray))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_FETCH) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "ARunnable" 0 janon ) janon))))))

    
(unless (fboundp 'jm_createHighScoresHelper_0) (cl-defgeneric jm_createHighScoresHelper_0 (this)))
(cl-defmethod jm_createHighScoresHelper_0 ((this BasicHighScoresFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoresHelper2.jnew_0)))))

    
(defun BasicHighScoresFactory.jm_loaded_1 (l_index2)
  (let ()
    (cl-block jreturn
        (if (>= l_index2 0)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "BasicHighScoresFactory" "HighScoresBase")


(JR.classPackage "BasicHighScoresFactory" "org.allbinary.game.score")

(defclass JAnonymous_org_allbinary_game_score_BasicHighScoresFactory_1 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_score_BasicHighScoresFactory_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

