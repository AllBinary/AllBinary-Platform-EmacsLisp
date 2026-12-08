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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameInputMappingInstructionsCanvas (GameCommandCanvas)
  ((f_drawStringUtil :initform nil)
   (f_TITLE :initform nil)
   (f_instructions :initform nil)
   (f_colorFillPaintable :initform nil)
   (f_anchor :initform 0)))

(defvar GameInputMappingInstructionsCanvas.jcell_DISPLAY :jnone)
(defun GameInputMappingInstructionsCanvas.jstatic_DISPLAY ()
  (when (eq GameInputMappingInstructionsCanvas.jcell_DISPLAY :jnone) (setq GameInputMappingInstructionsCanvas.jcell_DISPLAY nil) (setq GameInputMappingInstructionsCanvas.jcell_DISPLAY (Command.jnew_4 "Help" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  GameInputMappingInstructionsCanvas.jcell_DISPLAY)
(defun GameInputMappingInstructionsCanvas.jset_DISPLAY (value) (setq GameInputMappingInstructionsCanvas.jcell_DISPLAY value))
(gv-define-simple-setter GameInputMappingInstructionsCanvas.jstatic_DISPLAY GameInputMappingInstructionsCanvas.jset_DISPLAY)

(defvar GameInputMappingInstructionsCanvas.jcell_CLOSE :jnone)
(defun GameInputMappingInstructionsCanvas.jstatic_CLOSE ()
  (when (eq GameInputMappingInstructionsCanvas.jcell_CLOSE :jnone) (setq GameInputMappingInstructionsCanvas.jcell_CLOSE nil) (setq GameInputMappingInstructionsCanvas.jcell_CLOSE (Command.jnew_4 "Close" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 1)))
  GameInputMappingInstructionsCanvas.jcell_CLOSE)
(defun GameInputMappingInstructionsCanvas.jset_CLOSE (value) (setq GameInputMappingInstructionsCanvas.jcell_CLOSE value))
(gv-define-simple-setter GameInputMappingInstructionsCanvas.jstatic_CLOSE GameInputMappingInstructionsCanvas.jset_CLOSE)

(defvar GameInputMappingInstructionsCanvas.jcell_NAME :jnone)
(defun GameInputMappingInstructionsCanvas.jstatic_NAME ()
  (when (eq GameInputMappingInstructionsCanvas.jcell_NAME :jnone) (setq GameInputMappingInstructionsCanvas.jcell_NAME nil) (setq GameInputMappingInstructionsCanvas.jcell_NAME "GameInputMappingInstructionsCanvas"))
  GameInputMappingInstructionsCanvas.jcell_NAME)
(defun GameInputMappingInstructionsCanvas.jset_NAME (value) (setq GameInputMappingInstructionsCanvas.jcell_NAME value))
(gv-define-simple-setter GameInputMappingInstructionsCanvas.jstatic_NAME GameInputMappingInstructionsCanvas.jset_NAME)

    
(defun GameInputMappingInstructionsCanvas.jnew_2 (l_commandListener l_allBinaryGameLayerManager)
  (let ((this (make-instance 'GameInputMappingInstructionsCanvas)))
    (GameInputMappingInstructionsCanvas.jinit_2 this l_commandListener l_allBinaryGameLayerManager)
    this))

(defun GameInputMappingInstructionsCanvas.jinit_2 (this l_commandListener l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameCommandCanvas" 4 this l_commandListener (GameInputMappingInstructionsCanvas.jstatic_NAME) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
    (setf (slot-value this 'f_drawStringUtil) (DrawStringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_TITLE) "Input Instructions")
    (setf (slot-value this 'f_instructions) (vector "Add Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the '1' key to select the Fire action)" "2. Make the newly desired input for the selected action." "(Example: Press 'f' to add it to the selected action)" "Note: If the input is already mapped to another action then it will not be added. You" "will need to deleted from the other action before adding it to another." "Warning: Not all keys map for a given platform and show as Unknown." (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) "Remove Input Mapping:" "1. Select the desired action by generating a currently defined input for a given action." "(Example: Press the key '1' to select the Fire action)" "2. Select a mapped input for the selected action." "(Example: Press the key '1' to select the '1' key input for the selected Fire action)" "3. Press the Delete Key."))
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_colorFillPaintable) (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) nil))))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameInputMappingInstructionsCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (GameInputMappingInstructionsCanvas.jstatic_CLOSE))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GameInputMappingInstructionsCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_halfWidth l_beginWidth)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics)
        (setf l_halfWidth (jm_getLastHalfWidth_0 (JR.lexicalField this 'f_displayInfo)))
        (setf l_beginWidth (ash (jm_stringWidth_1 (jm_getFont_0 l_graphics) (JR.lexicalField this 'f_TITLE)) (- (logand 1 31))))
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_foregroundColor))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_TITLE) (JR.i32 (- l_halfWidth l_beginWidth)) (JR.lexicalField this 'f_fontHeight) (JR.lexicalField this 'f_anchor))
        (jm_drawCenterStrings_6 (JR.lexicalField this 'f_drawStringUtil) l_graphics (JR.lexicalField this 'f_instructions) (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_fontHeight) l_halfWidth (JR.i32 (* 3 (JR.lexicalField this 'f_fontHeight))))
        (JR.superCall (quote GameCommandCanvas) (function jm_paint_1) this l_graphics)))))
(JR.inheritStatics "GameInputMappingInstructionsCanvas" "GameCommandCanvas")


(JR.classPackage "GameInputMappingInstructionsCanvas" "org.allbinary.game.displayable.canvas")

