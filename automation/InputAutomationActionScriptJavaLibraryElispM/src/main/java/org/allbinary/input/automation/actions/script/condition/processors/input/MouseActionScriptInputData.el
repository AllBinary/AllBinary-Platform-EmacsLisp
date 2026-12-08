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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass MouseActionScriptInputData (JObject)
  ())

(defvar MouseActionScriptInputData.jcell_NAME :jnone)
(defun MouseActionScriptInputData.jstatic_NAME ()
  (when (eq MouseActionScriptInputData.jcell_NAME :jnone) (setq MouseActionScriptInputData.jcell_NAME nil) (setq MouseActionScriptInputData.jcell_NAME "MOUSE_ACTION_INPUT_NAME"))
  MouseActionScriptInputData.jcell_NAME)
(defun MouseActionScriptInputData.jset_NAME (value) (setq MouseActionScriptInputData.jcell_NAME value))
(gv-define-simple-setter MouseActionScriptInputData.jstatic_NAME MouseActionScriptInputData.jset_NAME)

(defvar MouseActionScriptInputData.jcell_BUTTONS :jnone)
(defun MouseActionScriptInputData.jstatic_BUTTONS ()
  (when (eq MouseActionScriptInputData.jcell_BUTTONS :jnone) (setq MouseActionScriptInputData.jcell_BUTTONS nil) (setq MouseActionScriptInputData.jcell_BUTTONS "MOUSE_ACTION_INPUT_BUTTONS"))
  MouseActionScriptInputData.jcell_BUTTONS)
(defun MouseActionScriptInputData.jset_BUTTONS (value) (setq MouseActionScriptInputData.jcell_BUTTONS value))
(gv-define-simple-setter MouseActionScriptInputData.jstatic_BUTTONS MouseActionScriptInputData.jset_BUTTONS)

(defvar MouseActionScriptInputData.jcell_MOVE :jnone)
(defun MouseActionScriptInputData.jstatic_MOVE ()
  (when (eq MouseActionScriptInputData.jcell_MOVE :jnone) (setq MouseActionScriptInputData.jcell_MOVE nil) (setq MouseActionScriptInputData.jcell_MOVE "MOUSE_ACTION_INPUT_MOVE"))
  MouseActionScriptInputData.jcell_MOVE)
(defun MouseActionScriptInputData.jset_MOVE (value) (setq MouseActionScriptInputData.jcell_MOVE value))
(gv-define-simple-setter MouseActionScriptInputData.jstatic_MOVE MouseActionScriptInputData.jset_MOVE)

(defvar MouseActionScriptInputData.jcell_MOVE_X :jnone)
(defun MouseActionScriptInputData.jstatic_MOVE_X ()
  (when (eq MouseActionScriptInputData.jcell_MOVE_X :jnone) (setq MouseActionScriptInputData.jcell_MOVE_X nil) (setq MouseActionScriptInputData.jcell_MOVE_X "MOUSE_ACTION_INPUT_MOVE_X"))
  MouseActionScriptInputData.jcell_MOVE_X)
(defun MouseActionScriptInputData.jset_MOVE_X (value) (setq MouseActionScriptInputData.jcell_MOVE_X value))
(gv-define-simple-setter MouseActionScriptInputData.jstatic_MOVE_X MouseActionScriptInputData.jset_MOVE_X)

(defvar MouseActionScriptInputData.jcell_MOVE_Y :jnone)
(defun MouseActionScriptInputData.jstatic_MOVE_Y ()
  (when (eq MouseActionScriptInputData.jcell_MOVE_Y :jnone) (setq MouseActionScriptInputData.jcell_MOVE_Y nil) (setq MouseActionScriptInputData.jcell_MOVE_Y "MOUSE_ACTION_INPUT_MOVE_Y"))
  MouseActionScriptInputData.jcell_MOVE_Y)
(defun MouseActionScriptInputData.jset_MOVE_Y (value) (setq MouseActionScriptInputData.jcell_MOVE_Y value))
(gv-define-simple-setter MouseActionScriptInputData.jstatic_MOVE_Y MouseActionScriptInputData.jset_MOVE_Y)

    
(defun MouseActionScriptInputData.jnew_0 ()
  (let ((this (make-instance 'MouseActionScriptInputData)))
    (MouseActionScriptInputData.jinit_0 this)
    this))

(defun MouseActionScriptInputData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "MouseActionScriptInputData" "org.allbinary.input.automation.actions.script.condition.processors.input")

