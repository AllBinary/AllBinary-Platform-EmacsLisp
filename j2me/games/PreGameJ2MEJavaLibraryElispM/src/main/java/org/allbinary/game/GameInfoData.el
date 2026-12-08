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
;;;; package org.allbinary.game

(defclass GameInfoData (JObject)
  ((f_GAME_TYPE :initform nil)
   (f_GAME_MODE :initform nil)
   (f_PLAYER_TYPE :initform nil)
   (f_HIGHEST_LEVEL :initform nil)
   (f_CURRENT_LEVEL :initform nil)
   (f_SOFTWARE_INFORMATION :initform nil)))

(defvar GameInfoData.jcell_instance :jnone)
(defun GameInfoData.jstatic_instance ()
  (when (eq GameInfoData.jcell_instance :jnone) (setq GameInfoData.jcell_instance nil) (setq GameInfoData.jcell_instance (GameInfoData.jnew_0)))
  GameInfoData.jcell_instance)
(defun GameInfoData.jset_instance (value) (setq GameInfoData.jcell_instance value))
(gv-define-simple-setter GameInfoData.jstatic_instance GameInfoData.jset_instance)

    
(defun GameInfoData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInfoData.jstatic_instance)))))

    
(defun GameInfoData.jnew_0 ()
  (let ((this (make-instance 'GameInfoData)))
    (GameInfoData.jinit_0 this)
    this))

(defun GameInfoData.jinit_0 (this)
    (setf (slot-value this 'f_GAME_TYPE) "GAME_TYPE")
    (setf (slot-value this 'f_GAME_MODE) "GAME_MODE")
    (setf (slot-value this 'f_PLAYER_TYPE) "PLAYER_TYPE")
    (setf (slot-value this 'f_HIGHEST_LEVEL) "HIGHEST_LEVEL")
    (setf (slot-value this 'f_CURRENT_LEVEL) "CURRENT_LEVEL")
    (setf (slot-value this 'f_SOFTWARE_INFORMATION) "SOFTWARE_INFORMATION")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GameInfoData" "org.allbinary.game")

