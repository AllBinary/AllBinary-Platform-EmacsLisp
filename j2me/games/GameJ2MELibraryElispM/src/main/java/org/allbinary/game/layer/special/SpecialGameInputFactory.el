;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer.special

(defclass SpecialGameInputFactory (JObject)
  ())

(defvar SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT :jnone)
(defun SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT ()
  (when (eq SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT :jnone) (setq SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT nil) (setq SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT (SpecialGameInput.jnew_0)))
  SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT)
(defun SpecialGameInputFactory.jset_NO_SPECIAL_GAME_INPUT (value) (setq SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT value))
(gv-define-simple-setter SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT SpecialGameInputFactory.jset_NO_SPECIAL_GAME_INPUT)

(defun SpecialGameInputFactory.jnew_0 ()
  (let ((this (make-instance 'SpecialGameInputFactory)))
    (SpecialGameInputFactory.jinit_0 this)
    this))

(defun SpecialGameInputFactory.jinit_0 (this)
  this)


(JR.classPackage "SpecialGameInputFactory" "org.allbinary.game.layer.special")

