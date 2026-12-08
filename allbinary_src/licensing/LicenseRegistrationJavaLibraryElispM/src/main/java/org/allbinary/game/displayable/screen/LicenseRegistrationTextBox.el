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
;;;; package org.allbinary.game.displayable.screen

(defclass LicenseRegistrationTextBox (CustomTextBox)
  ((f_logUtil :initform nil)
   (f_pleaseWaitPaintable :initform nil)
   (f_paintable :initform nil)))

(defvar LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND :jnone)
(defun LicenseRegistrationTextBox.jstatic_DISPLAY_COMMAND ()
  (when (eq LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND :jnone) (setq LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND nil) (setq LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND (Command.jnew_4 "Register" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 3)))
  LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND)
(defun LicenseRegistrationTextBox.jset_DISPLAY_COMMAND (value) (setq LicenseRegistrationTextBox.jcell_DISPLAY_COMMAND value))
(gv-define-simple-setter LicenseRegistrationTextBox.jstatic_DISPLAY_COMMAND LicenseRegistrationTextBox.jset_DISPLAY_COMMAND)

(defvar LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND :jnone)
(defun LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND ()
  (when (eq LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND :jnone) (setq LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND nil) (setq LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND (Command.jnew_4 "Submit" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 3)))
  LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND)
(defun LicenseRegistrationTextBox.jset_SUBMIT_COMMAND (value) (setq LicenseRegistrationTextBox.jcell_SUBMIT_COMMAND value))
(gv-define-simple-setter LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND LicenseRegistrationTextBox.jset_SUBMIT_COMMAND)

    
(defun LicenseRegistrationTextBox.jnew_3 (l_cmdListener l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'LicenseRegistrationTextBox)))
    (LicenseRegistrationTextBox.jinit_3 this l_cmdListener l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun LicenseRegistrationTextBox.jinit_3 (this l_cmdListener l_backgrounBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CustomTextBox" 8 this l_cmdListener "Enter Registration Code:" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) 60 (TextField.jstatic_ANY) (Font.jm_getDefaultFont_0) l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pleaseWaitPaintable) (SimpleTextPaintable.jnew_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PLEASE_WAIT) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
    (setf (slot-value this 'f_paintable) (NullPaintable.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this LicenseRegistrationTextBox) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_TOGGLE_KEYBOARD))
        (jm_addCommand_1 this (LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this LicenseRegistrationTextBox))
  (let (l_virtualKeyboardEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
            (jm_fireEvent_1 l_virtualKeyboardEventHandler (slot-value l_virtualKeyboardEventHandler 'f_SHOW_EVENT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "open" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (JR.superCall (quote CustomTextBox) (function jm_open_0) this)
        (setf (JR.lexicalField this 'f_paintable) (NullPaintable.jm_getInstance_0))
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this LicenseRegistrationTextBox))
  (let (l_virtualKeyboardEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
            (jm_fireEvent_1 l_virtualKeyboardEventHandler (slot-value l_virtualKeyboardEventHandler 'f_HIDE_EVENT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "open" l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_pleaseWaitPaintable))
        (jm_repaint_0 this)
        (JR.superCall (quote CustomTextBox) (function jm_close_0) this))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this LicenseRegistrationTextBox) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CustomTextBox) (function jm_paint_1) this l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics)))))

    
(unless (fboundp 'jm_submit_0) (cl-defgeneric jm_submit_0 (this)))
(cl-defmethod jm_submit_0 ((this LicenseRegistrationTextBox))
  (let (l_commandListener)
    (cl-block jreturn
        (setf l_commandListener (jm_getCustomCommandListener_0 this))
        (jm_commandAction_2 l_commandListener (LicenseRegistrationTextBox.jstatic_SUBMIT_COMMAND) this))))
(JR.inheritStatics "LicenseRegistrationTextBox" "CustomTextBox")


(JR.classPackage "LicenseRegistrationTextBox" "org.allbinary.game.displayable.screen")

