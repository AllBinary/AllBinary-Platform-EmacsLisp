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

(defclass RemoteHighScoresSubmissionProcessorFactory (JObject)
  ())

(defvar RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON :jnone)
(defun RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON ()
  (when (eq RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON :jnone) (setq RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON nil) (setq RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON (RemoteHighScoresSubmissionProcessor.jnew_0)))
  RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON)
(defun RemoteHighScoresSubmissionProcessorFactory.jset_SINGLETON (value) (setq RemoteHighScoresSubmissionProcessorFactory.jcell_SINGLETON value))
(gv-define-simple-setter RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON RemoteHighScoresSubmissionProcessorFactory.jset_SINGLETON)

(defun RemoteHighScoresSubmissionProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresSubmissionProcessorFactory)))
    (RemoteHighScoresSubmissionProcessorFactory.jinit_0 this)
    this))

(defun RemoteHighScoresSubmissionProcessorFactory.jinit_0 (this)
  this)

    
(defun RemoteHighScoresSubmissionProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RemoteHighScoresSubmissionProcessorFactory.jstatic_SINGLETON)))))


(JR.classPackage "RemoteHighScoresSubmissionProcessorFactory" "org.allbinary.game.score.remote")

