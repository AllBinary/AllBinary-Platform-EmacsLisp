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

(defclass PlayerTypesFactory (JObject)
  ((f_PLAYER_TYPE_ONE :initform nil)
   (f_PLAYER_TYPE_TWO :initform nil)
   (f_PLAYER_TYPE_THREE :initform nil)))

(defvar PlayerTypesFactory.jcell_SINGLETON :jnone)
(defun PlayerTypesFactory.jstatic_SINGLETON ()
  (when (eq PlayerTypesFactory.jcell_SINGLETON :jnone) (setq PlayerTypesFactory.jcell_SINGLETON nil) (setq PlayerTypesFactory.jcell_SINGLETON (PlayerTypesFactory.jnew_0)))
  PlayerTypesFactory.jcell_SINGLETON)
(defun PlayerTypesFactory.jset_SINGLETON (value) (setq PlayerTypesFactory.jcell_SINGLETON value))
(gv-define-simple-setter PlayerTypesFactory.jstatic_SINGLETON PlayerTypesFactory.jset_SINGLETON)

(defun PlayerTypesFactory.jnew_0 ()
  (let ((this (make-instance 'PlayerTypesFactory)))
    (PlayerTypesFactory.jinit_0 this)
    this))

(defun PlayerTypesFactory.jinit_0 (this)
    (setf (slot-value this 'f_PLAYER_TYPE_ONE) (PlayerType.jnew_2 "Player Type One" 0))
    (setf (slot-value this 'f_PLAYER_TYPE_TWO) (PlayerType.jnew_2 "Player Type Two" 1))
    (setf (slot-value this 'f_PLAYER_TYPE_THREE) (PlayerType.jnew_2 "Player Type Three" 2))
  this)

    
(defun PlayerTypesFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlayerTypesFactory.jstatic_SINGLETON)))))


(JR.classPackage "PlayerTypesFactory" "org.allbinary.game")

