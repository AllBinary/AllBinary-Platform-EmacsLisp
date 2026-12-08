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

(defclass RemoteHighScoresProcessorFactory (JObject)
  ())

(defvar RemoteHighScoresProcessorFactory.jcell_SINGLETON :jnone)
(defun RemoteHighScoresProcessorFactory.jstatic_SINGLETON ()
  (when (eq RemoteHighScoresProcessorFactory.jcell_SINGLETON :jnone) (setq RemoteHighScoresProcessorFactory.jcell_SINGLETON nil) (setq RemoteHighScoresProcessorFactory.jcell_SINGLETON (RemoteHighScoresProcessor.jnew_0)))
  RemoteHighScoresProcessorFactory.jcell_SINGLETON)
(defun RemoteHighScoresProcessorFactory.jset_SINGLETON (value) (setq RemoteHighScoresProcessorFactory.jcell_SINGLETON value))
(gv-define-simple-setter RemoteHighScoresProcessorFactory.jstatic_SINGLETON RemoteHighScoresProcessorFactory.jset_SINGLETON)

(defun RemoteHighScoresProcessorFactory.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresProcessorFactory)))
    (RemoteHighScoresProcessorFactory.jinit_0 this)
    this))

(defun RemoteHighScoresProcessorFactory.jinit_0 (this)
  this)

    
(defun RemoteHighScoresProcessorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RemoteHighScoresProcessorFactory.jstatic_SINGLETON)))))


(JR.classPackage "RemoteHighScoresProcessorFactory" "org.allbinary.game.score.remote")

