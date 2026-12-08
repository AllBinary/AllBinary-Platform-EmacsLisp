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
;;;; package org.allbinary.game.input

(defclass GameKey (Input)
  ())

(defvar GameKey.jcell_NULL_GAME_KEY :jnone)
(defun GameKey.jstatic_NULL_GAME_KEY ()
  (when (eq GameKey.jcell_NULL_GAME_KEY :jnone) (setq GameKey.jcell_NULL_GAME_KEY nil) (setq GameKey.jcell_NULL_GAME_KEY (GameKey.jnew_2 (JR.i32 (- 1)) (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
  GameKey.jcell_NULL_GAME_KEY)
(defun GameKey.jset_NULL_GAME_KEY (value) (setq GameKey.jcell_NULL_GAME_KEY value))
(gv-define-simple-setter GameKey.jstatic_NULL_GAME_KEY GameKey.jset_NULL_GAME_KEY)

    
(defun GameKey.jnew_2 (l_key l_name)
  (let ((this (make-instance 'GameKey)))
    (GameKey.jinit_2 this l_key l_name)
    this))

(defun GameKey.jinit_2 (this l_key l_name)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Input" 2 this l_key l_name) nil)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameKey))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "GameKey ") (JR.superCall (quote Input) (function jm_toString_0) this)))))))
(JR.inheritStatics "GameKey" "Input")


(JR.classPackage "GameKey" "org.allbinary.game.input")

