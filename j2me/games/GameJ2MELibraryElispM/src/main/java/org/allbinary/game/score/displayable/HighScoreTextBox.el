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
;;;; package org.allbinary.game.score.displayable

(defclass HighScoreTextBox (CustomTextBox)
  ((f_virtualKeyboardEventHandler :initform nil)
   (f_highScoreUtil :initform nil)
   (f_pleaseWait :initform nil)
   (f_paintable :initform nil)
   (f_submitted :initform nil)))

    
(defun HighScoreTextBox.jnew_9 (l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'HighScoreTextBox)))
    (HighScoreTextBox.jinit_9 this l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun HighScoreTextBox.jinit_9 (this l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore l_backgrounBasicColor l_foregroundBasicColor)
  (let (l_operatingSystemInterface l_username)
    (cl-block jreturn
        (progn (JR.superInit "CustomTextBox" 8 this l_cmdListener "New High Score Enter Name:" l_name 12 (TextField.jstatic_ANY) (Font.jm_getDefaultFont_0) l_backgrounBasicColor l_foregroundBasicColor)
    (setf (slot-value this 'f_virtualKeyboardEventHandler) (VirtualKeyboardEventHandler.jm_getInstance_0))
    
    (setf (slot-value this 'f_pleaseWait) (SimpleTextPaintable.jnew_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PLEASE_WAIT) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
    (setf (slot-value this 'f_paintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_submitted) nil) nil)
        (setf (JR.lexicalField this 'f_highScoreUtil) (HighScoreUtil.jnew_7 l_highScoresFactoryInterface l_highScoresHelper l_abeClientInformation l_gameInfo l_cmdListener l_name l_highScore))
        (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
        (if (jm_isOverScan_0 l_operatingSystemInterface)
            (progn
            (setf l_username (jm_getUserName_0 (InApplicationPurchaseFactory.jm_getInstance_0)))
            (jm_setString_1 (jm_getTextFieldItem_0 this) l_username)))))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this HighScoreTextBox) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommands_1 (PostGameCommandFactory.jm_getInstance_0) this)
        (jm_addCommand_1 this (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this HighScoreTextBox))
  (let ()
    (cl-block jreturn
        (jm_open_0 (JR.lexicalField this 'f_virtualKeyboardEventHandler))
        (setf (JR.lexicalField this 'f_paintable) (NullPaintable.jm_getInstance_0))
        (JR.superCall (quote CustomTextBox) (function jm_open_0) this))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this HighScoreTextBox))
  (let ()
    (cl-block jreturn
        (jm_close_0 (JR.lexicalField this 'f_virtualKeyboardEventHandler))
        (setf (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_pleaseWait))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this)
        (JR.superCall (quote CustomTextBox) (function jm_close_0) this)
        (jm_removeCommand_1 this (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND))
        (jm_update_0 this)
        (if (JR.lexicalField this 'f_submitted)
            (progn
            (jm_saveHighScore_0 (JR.lexicalField this 'f_highScoreUtil)))
            (progn
            nil))
        (setf (JR.lexicalField this 'f_paintable) (NullPaintable.jm_getInstance_0))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this HighScoreTextBox))
  (let (l_name)
    (cl-block jreturn
        (setf l_name (jm_getString_0 (jm_getTextFieldItem_0 this)))
        (jm_update_1 (JR.lexicalField this 'f_highScoreUtil) l_name)
        (JR.superCall (quote CustomTextBox) (function jm_update_0) this))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HighScoreTextBox) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CustomTextBox) (function jm_paint_1) this l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics)))))

    
(unless (fboundp 'jm_saveHighScore_0) (cl-defgeneric jm_saveHighScore_0 (this)))
(cl-defmethod jm_saveHighScore_0 ((this HighScoreTextBox))
  (let ()
    (cl-block jreturn
        (jm_saveHighScore_0 (JR.lexicalField this 'f_highScoreUtil)))))

    
(unless (fboundp 'jm_submit_0) (cl-defgeneric jm_submit_0 (this)))
(cl-defmethod jm_submit_0 ((this HighScoreTextBox))
  (let ()
    (cl-block jreturn
        (jm_submit_1 (JR.lexicalField this 'f_highScoreUtil) this))))
(JR.inheritStatics "HighScoreTextBox" "CustomTextBox")


(JR.classPackage "HighScoreTextBox" "org.allbinary.game.score.displayable")

