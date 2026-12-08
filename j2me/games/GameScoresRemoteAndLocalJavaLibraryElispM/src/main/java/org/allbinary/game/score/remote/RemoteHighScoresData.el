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

(defclass RemoteHighScoresData (JObject)
  ((f_HIGH_SCORES :initform nil)
   (f_CUSTOMER_USER_NAME :initform nil)
   (f_DISPLAY_NAME :initform nil)
   (f_SCORE :initform nil)
   (f_GAME_INFO :initform nil)
   (f_GAME_CONFIGURATION :initform nil)))

(defvar RemoteHighScoresData.jcell_SINGLETON :jnone)
(defun RemoteHighScoresData.jstatic_SINGLETON ()
  (when (eq RemoteHighScoresData.jcell_SINGLETON :jnone) (setq RemoteHighScoresData.jcell_SINGLETON nil) (setq RemoteHighScoresData.jcell_SINGLETON (RemoteHighScoresData.jnew_0)))
  RemoteHighScoresData.jcell_SINGLETON)
(defun RemoteHighScoresData.jset_SINGLETON (value) (setq RemoteHighScoresData.jcell_SINGLETON value))
(gv-define-simple-setter RemoteHighScoresData.jstatic_SINGLETON RemoteHighScoresData.jset_SINGLETON)

(defun RemoteHighScoresData.jnew_0 ()
  (let ((this (make-instance 'RemoteHighScoresData)))
    (RemoteHighScoresData.jinit_0 this)
    this))

(defun RemoteHighScoresData.jinit_0 (this)
    (setf (slot-value this 'f_HIGH_SCORES) "HIGH_SCORES")
    (setf (slot-value this 'f_CUSTOMER_USER_NAME) "CUSTOMER_USER_NAME")
    (setf (slot-value this 'f_DISPLAY_NAME) "DISPLAY_NAME")
    (setf (slot-value this 'f_SCORE) "SCORE")
    (setf (slot-value this 'f_GAME_INFO) "GAME_INFO")
    (setf (slot-value this 'f_GAME_CONFIGURATION) "GAME_CONFIGURATION")
  this)

    
(defun RemoteHighScoresData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RemoteHighScoresData.jstatic_SINGLETON)))))


(JR.classPackage "RemoteHighScoresData" "org.allbinary.game.score.remote")

