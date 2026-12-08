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

(defclass NullHighScoresSingletonFactory (JObject)
  ())

(defvar NullHighScoresSingletonFactory.jcell_SINGLETON :jnone)
(defun NullHighScoresSingletonFactory.jstatic_SINGLETON ()
  (when (eq NullHighScoresSingletonFactory.jcell_SINGLETON :jnone) (setq NullHighScoresSingletonFactory.jcell_SINGLETON nil) (setq NullHighScoresSingletonFactory.jcell_SINGLETON (HighScores.jnew_3 (slot-value (CommonStrings.jm_getInstance_0) 'f_LOADING) "High Scores Not Loaded" (slot-value (CommonStrings.jm_getInstance_0) 'f_PERIODS))))
  NullHighScoresSingletonFactory.jcell_SINGLETON)
(defun NullHighScoresSingletonFactory.jset_SINGLETON (value) (setq NullHighScoresSingletonFactory.jcell_SINGLETON value))
(gv-define-simple-setter NullHighScoresSingletonFactory.jstatic_SINGLETON NullHighScoresSingletonFactory.jset_SINGLETON)

(defun NullHighScoresSingletonFactory.jnew_0 ()
  (let ((this (make-instance 'NullHighScoresSingletonFactory)))
    (NullHighScoresSingletonFactory.jinit_0 this)
    this))

(defun NullHighScoresSingletonFactory.jinit_0 (this)
  this)

    
(defun NullHighScoresSingletonFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullHighScoresSingletonFactory.jstatic_SINGLETON)))))


(JR.classPackage "NullHighScoresSingletonFactory" "org.allbinary.game.score")

