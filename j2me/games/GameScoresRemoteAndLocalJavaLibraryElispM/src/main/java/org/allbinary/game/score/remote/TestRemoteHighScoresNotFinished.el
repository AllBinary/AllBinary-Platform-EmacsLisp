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

(defclass TestRemoteHighScoresNotFinished (JObject)
  ())

(defvar TestRemoteHighScoresNotFinished.jcell_PATH :jnone)
(defun TestRemoteHighScoresNotFinished.jstatic_PATH ()
  (when (eq TestRemoteHighScoresNotFinished.jcell_PATH :jnone) (setq TestRemoteHighScoresNotFinished.jcell_PATH nil) (setq TestRemoteHighScoresNotFinished.jcell_PATH (JR.unescape "G:\\\\mnt\\\\bc\\\\mydev\\\\work\\\\allbinary_src\\\\licensing\\\\data\\\\")))
  TestRemoteHighScoresNotFinished.jcell_PATH)
(defun TestRemoteHighScoresNotFinished.jset_PATH (value) (setq TestRemoteHighScoresNotFinished.jcell_PATH value))
(gv-define-simple-setter TestRemoteHighScoresNotFinished.jstatic_PATH TestRemoteHighScoresNotFinished.jset_PATH)

    
(defun TestRemoteHighScoresNotFinished.jnew_0 ()
  (let ((this (make-instance 'TestRemoteHighScoresNotFinished)))
    (TestRemoteHighScoresNotFinished.jinit_0 this)
    this))

(defun TestRemoteHighScoresNotFinished.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TestRemoteHighScoresNotFinished.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (TestRemoteHighScoresNotFinished.jnew_0))))


(JR.classPackage "TestRemoteHighScoresNotFinished" "org.allbinary.game.score.remote")

