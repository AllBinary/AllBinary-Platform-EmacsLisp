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
;;;; package org.allbinary.game.score.remote

(defclass RemoteHighScoresSubmissionProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_noCrypt :initform nil)))

(JR.registerInterfaces (quote RemoteHighScoresSubmissionProcessor) (quote (RemoteHighScoresSubmissionProcessorInterface )))

    
(defun RemoteHighScoresSubmissionProcessor.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresSubmissionProcessor)))
    (RemoteHighScoresSubmissionProcessor.jinit_0 this)
    this))

(defun RemoteHighScoresSubmissionProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_noCrypt) (NoCrypt.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this RemoteHighScoresSubmissionProcessor) l_remoteHighScores l_abeClientInformation l_highScore)
  (let (l_gameInfoData l_hashtable l_displayInfoSingleton l_resultHashtable)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Begin Remote HighScores Submission" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (setf l_gameInfoData (GameInfoData.jm_getInstance_0))
            (setf l_hashtable (jm_toHashtable_0 l_abeClientInformation))
            (jm_putAll_2 (HashtableUtil.jm_getInstance_0) (jm_toHashtable_0 (jm_getGameInfo_0 l_highScore)) l_hashtable)
            (jm_put_2 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_CUSTOMER_USER_NAME) "None")
            (jm_put_2 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_DISPLAY_NAME) (jm_getName_0 l_highScore))
            (jm_put_2 l_hashtable (slot-value l_gameInfoData 'f_SOFTWARE_INFORMATION) (JR.toString (jm_getSoftwareInformation_0 l_remoteHighScores)))
            (jm_put_2 l_hashtable (slot-value l_remoteHighScores 'f_ASCENDING) (JR.toString (jm_getAscending_0 l_remoteHighScores)))
            (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
            (jm_put_2 l_hashtable (slot-value l_displayInfoSingleton 'f_ORIENTATION) (jm_toStringb_1 (BooleanFactory.jm_getInstance_0) (jm_isPortrait_0 l_displayInfoSingleton)))
            (jm_put_2 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_GAME_CONFIGURATION) (jm_toString_0 (GameConfigurationCentral.jm_getInstance_0)))
            (jm_put_2 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_SCORE) (JR.str (jm_getScore_0 l_highScore)))
            (if (XmlRpcAbeClient.jstatic_isOnline)
                (progn
                (setf l_resultHashtable (jm_get_2 (XmlRpcRemoteHighScoresClient.jnew_3 l_abeClientInformation "highscoresubmissionservicessl.php" "HighScoreSubmissionService.process") l_hashtable (JR.lexicalField this 'f_noCrypt)))
                (jm_update_1 l_remoteHighScores l_resultHashtable)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "RemoteHighScoresSubmissionProcessor" "RemoteHighScoresSubmissionProcessorInterface")


(JR.classPackage "RemoteHighScoresSubmissionProcessor" "org.allbinary.game.score.remote")

