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
;;;; package org.allbinary.game.configuration

(defclass InGameOptionsForm (CommandForm)
  ())

(defvar InGameOptionsForm.jcell_DISPLAY :jnone)
(defun InGameOptionsForm.jstatic_DISPLAY ()
  (when (eq InGameOptionsForm.jcell_DISPLAY :jnone) (setq InGameOptionsForm.jcell_DISPLAY nil) (setq InGameOptionsForm.jcell_DISPLAY (Command.jnew_4 "Options In Game" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_DISPLAY)
(defun InGameOptionsForm.jset_DISPLAY (value) (setq InGameOptionsForm.jcell_DISPLAY value))
(gv-define-simple-setter InGameOptionsForm.jstatic_DISPLAY InGameOptionsForm.jset_DISPLAY)

(defvar InGameOptionsForm.jcell_SAVE :jnone)
(defun InGameOptionsForm.jstatic_SAVE ()
  (when (eq InGameOptionsForm.jcell_SAVE :jnone) (setq InGameOptionsForm.jcell_SAVE nil) (setq InGameOptionsForm.jcell_SAVE (Command.jnew_4 "Save" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_SAVE)
(defun InGameOptionsForm.jset_SAVE (value) (setq InGameOptionsForm.jcell_SAVE value))
(gv-define-simple-setter InGameOptionsForm.jstatic_SAVE InGameOptionsForm.jset_SAVE)

(defvar InGameOptionsForm.jcell_DEFAULT :jnone)
(defun InGameOptionsForm.jstatic_DEFAULT ()
  (when (eq InGameOptionsForm.jcell_DEFAULT :jnone) (setq InGameOptionsForm.jcell_DEFAULT nil) (setq InGameOptionsForm.jcell_DEFAULT (Command.jnew_4 "Default" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  InGameOptionsForm.jcell_DEFAULT)
(defun InGameOptionsForm.jset_DEFAULT (value) (setq InGameOptionsForm.jcell_DEFAULT value))
(gv-define-simple-setter InGameOptionsForm.jstatic_DEFAULT InGameOptionsForm.jset_DEFAULT)

    
(defun InGameOptionsForm.jnew_4 (l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'InGameOptionsForm)))
    (InGameOptionsForm.jinit_4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun InGameOptionsForm.jinit_4 (this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_gameFeatureFormUtil)
    (cl-block jreturn
        (progn (JR.superInit "CommandForm" 4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_gameFeatureFormUtil (GameFeatureFormUtil.jm_getInstance_0))
        (jm_addChoiceGroup_3 l_gameFeatureFormUtil this (jm_get_0 (InGameFeatureChoiceGroups.jm_getExclusiveInstance_0)) (Choice.jstatic_EXCLUSIVE))
        (jm_addChoiceGroup_3 l_gameFeatureFormUtil this (jm_get_0 (InGameFeatureChoiceGroups.jm_getMultipleInstance_0)) (Choice.jstatic_MULTIPLE))
        (jm_initCommands_1 this l_commandListener)))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this InGameOptionsForm) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_addCommand_1 this (InGameOptionsForm.jstatic_DEFAULT))
        (jm_setCommandListener_1 this l_cmdListener))))
(JR.inheritStatics "InGameOptionsForm" "CommandForm")


(JR.classPackage "InGameOptionsForm" "org.allbinary.game.configuration")

