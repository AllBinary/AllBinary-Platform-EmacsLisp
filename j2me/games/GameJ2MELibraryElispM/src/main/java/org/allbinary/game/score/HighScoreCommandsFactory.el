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

(defclass HighScoreCommandsFactory (HighScoreCommandsBaseFactory)
  ())

(defvar HighScoreCommandsFactory.jcell_instance :jnone)
(defun HighScoreCommandsFactory.jstatic_instance ()
  (when (eq HighScoreCommandsFactory.jcell_instance :jnone) (setq HighScoreCommandsFactory.jcell_instance nil) (setq HighScoreCommandsFactory.jcell_instance (HighScoreCommandsFactory.jnew_0)))
  HighScoreCommandsFactory.jcell_instance)
(defun HighScoreCommandsFactory.jset_instance (value) (setq HighScoreCommandsFactory.jcell_instance value))
(gv-define-simple-setter HighScoreCommandsFactory.jstatic_instance HighScoreCommandsFactory.jset_instance)

    
(defun HighScoreCommandsFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HighScoreCommandsFactory.jstatic_instance)))))

    
(defun HighScoreCommandsFactory.jnew_0 ()
  (let ((this (make-instance 'HighScoreCommandsFactory)))
    (HighScoreCommandsFactory.jinit_0 this)
    this))

(defun HighScoreCommandsFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HighScoreCommandsBaseFactory" 1 this (vector (slot-value (HighScoreCommands.jm_getInstance_0) 'f_PERSONAL) (slot-value (HighScoreCommands.jm_getInstance_0) 'f_WORLD))) nil)))
  this)
(JR.inheritStatics "HighScoreCommandsFactory" "HighScoreCommandsBaseFactory")


(JR.classPackage "HighScoreCommandsFactory" "org.allbinary.game.score")

