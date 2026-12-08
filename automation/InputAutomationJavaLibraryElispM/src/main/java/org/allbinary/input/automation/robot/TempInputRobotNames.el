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
;;;; package org.allbinary.input.automation.robot

(defclass TempInputRobotNames (JObject)
  ())

(defvar TempInputRobotNames.jcell_LOW_NAME :jnone)
(defun TempInputRobotNames.jstatic_LOW_NAME ()
  (when (eq TempInputRobotNames.jcell_LOW_NAME :jnone) (setq TempInputRobotNames.jcell_LOW_NAME nil) (setq TempInputRobotNames.jcell_LOW_NAME "Low Level"))
  TempInputRobotNames.jcell_LOW_NAME)
(defun TempInputRobotNames.jset_LOW_NAME (value) (setq TempInputRobotNames.jcell_LOW_NAME value))
(gv-define-simple-setter TempInputRobotNames.jstatic_LOW_NAME TempInputRobotNames.jset_LOW_NAME)

(defvar TempInputRobotNames.jcell_SYS_NAME :jnone)
(defun TempInputRobotNames.jstatic_SYS_NAME ()
  (when (eq TempInputRobotNames.jcell_SYS_NAME :jnone) (setq TempInputRobotNames.jcell_SYS_NAME nil) (setq TempInputRobotNames.jcell_SYS_NAME "System Drivers"))
  TempInputRobotNames.jcell_SYS_NAME)
(defun TempInputRobotNames.jset_SYS_NAME (value) (setq TempInputRobotNames.jcell_SYS_NAME value))
(gv-define-simple-setter TempInputRobotNames.jstatic_SYS_NAME TempInputRobotNames.jset_SYS_NAME)

(defvar TempInputRobotNames.jcell_DX_NAME :jnone)
(defun TempInputRobotNames.jstatic_DX_NAME ()
  (when (eq TempInputRobotNames.jcell_DX_NAME :jnone) (setq TempInputRobotNames.jcell_DX_NAME nil) (setq TempInputRobotNames.jcell_DX_NAME "DirectX"))
  TempInputRobotNames.jcell_DX_NAME)
(defun TempInputRobotNames.jset_DX_NAME (value) (setq TempInputRobotNames.jcell_DX_NAME value))
(gv-define-simple-setter TempInputRobotNames.jstatic_DX_NAME TempInputRobotNames.jset_DX_NAME)

    
(defun TempInputRobotNames.jnew_0 ()
  (let ((this (make-instance 'TempInputRobotNames)))
    (TempInputRobotNames.jinit_0 this)
    this))

(defun TempInputRobotNames.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TempInputRobotNames" "org.allbinary.input.automation.robot")

