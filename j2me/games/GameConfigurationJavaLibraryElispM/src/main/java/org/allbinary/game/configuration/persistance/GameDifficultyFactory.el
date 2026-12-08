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
;;;; package org.allbinary.game.configuration.persistance

(defclass GameDifficultyFactory (JObject)
  ((f_level :initform 0)))

(defvar GameDifficultyFactory.jcell_instance :jnone)
(defun GameDifficultyFactory.jstatic_instance ()
  (when (eq GameDifficultyFactory.jcell_instance :jnone) (setq GameDifficultyFactory.jcell_instance nil) (setq GameDifficultyFactory.jcell_instance (GameDifficultyFactory.jnew_0)))
  GameDifficultyFactory.jcell_instance)
(defun GameDifficultyFactory.jset_instance (value) (setq GameDifficultyFactory.jcell_instance value))
(gv-define-simple-setter GameDifficultyFactory.jstatic_instance GameDifficultyFactory.jset_instance)

(defun GameDifficultyFactory.jnew_0 ()
  (let ((this (make-instance 'GameDifficultyFactory)))
    (GameDifficultyFactory.jinit_0 this)
    this))

(defun GameDifficultyFactory.jinit_0 (this)
    (setf (slot-value this 'f_level) 0)
  this)

    
(defun GameDifficultyFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameDifficultyFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this GameDifficultyFactory) l_level)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level))))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this GameDifficultyFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_level)))))


(JR.classPackage "GameDifficultyFactory" "org.allbinary.game.configuration.persistance")

