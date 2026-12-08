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

(defclass RemoteHighScoresSubmissionProcessorInterface (JObject)
  ())

(defun RemoteHighScoresSubmissionProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresSubmissionProcessorInterface)))
    (RemoteHighScoresSubmissionProcessorInterface.jinit_0 this)
    this))

(defun RemoteHighScoresSubmissionProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this RemoteHighScoresSubmissionProcessorInterface) l_remoteHighScores l_abeClientInformation l_highScore)
  (JR.throw (JR.newException "AbstractMethodError" "process")))


(JR.classPackage "RemoteHighScoresSubmissionProcessorInterface" "org.allbinary.game.score.remote")

