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

(defclass SaveGameForm (CommandForm)
  ((f_meUtil :initform nil)))

(defvar SaveGameForm.jcell_FORM :jnone)
(defun SaveGameForm.jstatic_FORM ()
  (when (eq SaveGameForm.jcell_FORM :jnone) (setq SaveGameForm.jcell_FORM nil) (setq SaveGameForm.jcell_FORM (CommandForm.jm_getNullCommandForm_0)))
  SaveGameForm.jcell_FORM)
(defun SaveGameForm.jset_FORM (value) (setq SaveGameForm.jcell_FORM value))
(gv-define-simple-setter SaveGameForm.jstatic_FORM SaveGameForm.jset_FORM)

    
(defun SaveGameForm.jm_createForm_4 (l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (setf (SaveGameForm.jstatic_FORM) (SaveGameForm.jnew_4 l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor))
        (cl-return-from jreturn (SaveGameForm.jstatic_FORM)))))

    
(defun SaveGameForm.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SaveGameForm.jstatic_FORM)))))

    
(defun SaveGameForm.jnew_4 (l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'SaveGameForm)))
    (SaveGameForm.jinit_4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun SaveGameForm.jinit_4 (this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_timeString)
    (cl-block jreturn
        (progn (JR.superInit "CommandForm" 4 this l_commandListener l_title l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_meUtil) (MIDPUtil.jm_getInstance_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_timeString (JR.str (jm_currentTimeMillis_0 (ABSystemWrapper.jm_getInstance_0))))
        (jm_appendItem_2 (JR.lexicalField this 'f_meUtil) this (TextField.jnew_4 "Name: " l_timeString 30 (TextField.jstatic_ANY)))
        (jm_initCommands_1 this l_commandListener)))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this SaveGameForm) l_cmdListener)
  (let (l_gameCommandsFactory)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_SAVE))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_setCommandListener_1 this l_cmdListener))))
(JR.inheritStatics "SaveGameForm" "CommandForm")


(JR.classPackage "SaveGameForm" "org.allbinary.game.configuration")

