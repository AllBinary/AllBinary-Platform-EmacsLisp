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

(defclass RemoteHighScoresProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_noCrypt :initform nil)))

(JR.registerInterfaces (quote RemoteHighScoresProcessor) (quote (RemoteHighScoresProcessorInterface )))

    
(defun RemoteHighScoresProcessor.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresProcessor)))
    (RemoteHighScoresProcessor.jinit_0 this)
    this))

(defun RemoteHighScoresProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_noCrypt) (NoCrypt.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this RemoteHighScoresProcessor) l_remoteHighScores l_abeClientInformation l_gameInfo)
  (let (l_gameInfoData l_hashtable l_displayInfoSingleton l_resultHashtable)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Begin Remote HighScores Retrieval" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (setf l_gameInfoData (GameInfoData.jm_getInstance_0))
        (setf l_hashtable (jm_toHashtable_0 l_abeClientInformation))
        (jm_putAll_2 (HashtableUtil.jm_getInstance_0) (jm_toHashtable_0 l_gameInfo) l_hashtable)
        (jm_put_2 l_hashtable (slot-value l_gameInfoData 'f_SOFTWARE_INFORMATION) (JR.toString (jm_getSoftwareInformation_0 l_remoteHighScores)))
        (jm_put_2 l_hashtable (slot-value l_remoteHighScores 'f_ASCENDING) (JR.toString (jm_getAscending_0 l_remoteHighScores)))
        (setf l_displayInfoSingleton (DisplayInfoSingleton.jm_getInstance_0))
        (jm_put_2 l_hashtable (slot-value l_displayInfoSingleton 'f_ORIENTATION) (jm_toStringb_1 (BooleanFactory.jm_getInstance_0) (jm_isPortrait_0 l_displayInfoSingleton)))
        (jm_put_2 l_hashtable (slot-value (RemoteHighScoresData.jm_getInstance_0) 'f_GAME_CONFIGURATION) (jm_toString_0 (GameConfigurationCentral.jm_getInstance_0)))
        (if (XmlRpcAbeClient.jstatic_isOnline)
            (progn
            (setf l_resultHashtable (jm_get_2 (XmlRpcRemoteHighScoresClient.jnew_3 l_abeClientInformation "highscoresservicessl.php" "HighScoresService.process") l_hashtable (JR.lexicalField this 'f_noCrypt)))
            (jm_update_1 l_remoteHighScores l_resultHashtable))))))
(JR.inheritStatics "RemoteHighScoresProcessor" "RemoteHighScoresProcessorInterface")


(JR.classPackage "RemoteHighScoresProcessor" "org.allbinary.game.score.remote")

