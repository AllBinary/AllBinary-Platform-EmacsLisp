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

(defclass GameInputMappingCanvas (GameCommandCanvas)
  ((f_paintable :initform nil)
   (f_helpPaintable :initform nil)
   (f_colorFillPaintable :initform nil)
   (f_inputMapping :initform nil)
   (f_NONE :initform nil)
   (f_abeClientInformation :initform nil)
   (f_selectedGameKey :initform nil)
   (f_selectedInput :initform nil)
   (f_inputFactory :initform nil)))

(JR.registerInterfaces (quote GameInputMappingCanvas) (quote (InputMappingInterface )))

(defvar GameInputMappingCanvas.jcell_NAME :jnone)
(defun GameInputMappingCanvas.jstatic_NAME ()
  (when (eq GameInputMappingCanvas.jcell_NAME :jnone) (setq GameInputMappingCanvas.jcell_NAME nil) (setq GameInputMappingCanvas.jcell_NAME "GameInputMappingCanvas"))
  GameInputMappingCanvas.jcell_NAME)
(defun GameInputMappingCanvas.jset_NAME (value) (setq GameInputMappingCanvas.jcell_NAME value))
(gv-define-simple-setter GameInputMappingCanvas.jstatic_NAME GameInputMappingCanvas.jset_NAME)

(defvar GameInputMappingCanvas.jcell_DISPLAY :jnone)
(defun GameInputMappingCanvas.jstatic_DISPLAY ()
  (when (eq GameInputMappingCanvas.jcell_DISPLAY :jnone) (setq GameInputMappingCanvas.jcell_DISPLAY nil) (setq GameInputMappingCanvas.jcell_DISPLAY (Command.jnew_4 "Controls" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 2)))
  GameInputMappingCanvas.jcell_DISPLAY)
(defun GameInputMappingCanvas.jset_DISPLAY (value) (setq GameInputMappingCanvas.jcell_DISPLAY value))
(gv-define-simple-setter GameInputMappingCanvas.jstatic_DISPLAY GameInputMappingCanvas.jset_DISPLAY)

(defvar GameInputMappingCanvas.jcell_DEFAULT :jnone)
(defun GameInputMappingCanvas.jstatic_DEFAULT ()
  (when (eq GameInputMappingCanvas.jcell_DEFAULT :jnone) (setq GameInputMappingCanvas.jcell_DEFAULT nil) (setq GameInputMappingCanvas.jcell_DEFAULT (Command.jnew_4 "Default" (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Command.jstatic_SCREEN) 2)))
  GameInputMappingCanvas.jcell_DEFAULT)
(defun GameInputMappingCanvas.jset_DEFAULT (value) (setq GameInputMappingCanvas.jcell_DEFAULT value))
(gv-define-simple-setter GameInputMappingCanvas.jstatic_DEFAULT GameInputMappingCanvas.jset_DEFAULT)

    
(defun GameInputMappingCanvas.jnew_4 (l_abeClientInformation l_commandListener l_allBinaryGameLayerManager l_helpPaintable)
  (let ((this (make-instance 'GameInputMappingCanvas)))
    (GameInputMappingCanvas.jinit_4 this l_abeClientInformation l_commandListener l_allBinaryGameLayerManager l_helpPaintable)
    this))

(defun GameInputMappingCanvas.jinit_4 (this l_abeClientInformation l_commandListener l_allBinaryGameLayerManager l_helpPaintable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameCommandCanvas" 4 this l_commandListener (GameInputMappingCanvas.jstatic_NAME) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
    
    
    
    
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE))
    
    (setf (slot-value this 'f_selectedGameKey) (JR.lexicalField this 'f_NONE))
    (setf (slot-value this 'f_selectedInput) (JR.lexicalField this 'f_NONE))
    (setf (slot-value this 'f_inputFactory) (InputFactory.jm_getInstance_0)) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (if (null l_helpPaintable)
            (progn
            (JR.throw (JR.newException "Exception" "Help Paintable Exception"))))
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (setf (JR.lexicalField this 'f_helpPaintable) l_helpPaintable)
        (setf (JR.lexicalField this 'f_inputMapping) (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_paintable) (ProcessPaintable.jnew_0))
        (setf (JR.lexicalField this 'f_colorFillPaintable) (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) nil))))
  this)

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this GameInputMappingCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote GameCommandCanvas) (function jm_close_0) this)
        (jm_process_0 (JR.lexicalField this 'f_paintable))
        (setf (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_NONE))
        (setf (JR.lexicalField this 'f_selectedInput) (JR.lexicalField this 'f_NONE))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameInputMappingCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_addCommand_1 this (GameInputMappingCanvas.jstatic_DEFAULT))
        (jm_addCommand_1 this (GameInputMappingInstructionsCanvas.jstatic_DISPLAY))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this GameInputMappingCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this GameInputMappingCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyRepeated_1) (cl-defgeneric jm_keyRepeated_1 (this p1)))
(cl-defmethod jm_keyRepeated_1 ((this GameInputMappingCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyRepeatedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this GameInputMappingCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_addGameKey_2 this l_keyCode nil)
        (JR.superCall (quote GameCommandCanvas) (function jm_keyPressedByDevice_2) this l_keyCode 0))))

    
(unless (fboundp 'jm_addGameKey_2) (cl-defgeneric jm_addGameKey_2 (this p1 p2)))
(cl-defmethod jm_addGameKey_2 ((this GameInputMappingCanvas) l_keyCode l_repeated)
  (let (l_gameKey l_input)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Raw Device Key Code: ") (Integer.jm_toHexString_1 l_keyCode))) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT))
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) this l_keyCode))
            (setf l_input (jm_getInstanceById_1 (JR.lexicalField this 'f_inputFactory) l_keyCode))
            (jm_processInputMapping_2 this l_gameKey l_input)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processInputMapping_2) (cl-defgeneric jm_processInputMapping_2 (this p1 p2)))
(cl-defmethod jm_processInputMapping_2 ((this GameInputMappingCanvas) l_gameKey l_input)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Start Passed GameKey: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_gameKey))
        (jm_append_1 l_stringBuffer " Input: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_input))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
        (if (not (eq (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_NONE)))
            (progn
            (jm_gameActionCrud_2 this l_gameKey l_input))
            (progn
            (jm_setSelectedAction_1 this l_gameKey))))))

    
(unless (fboundp 'jm_setSelectedAction_1) (cl-defgeneric jm_setSelectedAction_1 (this p1)))
(cl-defmethod jm_setSelectedAction_1 ((this GameInputMappingCanvas) l_gameKey)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Selected GameKey: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_gameKey))) this "setSelectedAction")
        (setf (JR.lexicalField this 'f_selectedGameKey) l_gameKey)
        (setf (JR.lexicalField this 'f_selectedInput) (JR.lexicalField this 'f_NONE))
        (jm_update_2 (JR.lexicalField this 'f_helpPaintable) (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_selectedInput))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_gameActionCrud_2) (cl-defgeneric jm_gameActionCrud_2 (this p1 p2)))
(cl-defmethod jm_gameActionCrud_2 ((this GameInputMappingCanvas) l_gameKey l_input)
  (let (l_stringBuffer l_list l_isInputAlreadyMappedToSelectedAction)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Start GameKey: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedGameKey)))
        (jm_append_1 l_stringBuffer " Input: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedInput)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "gameActionCrud")
        (if (eq (JR.lexicalField this 'f_selectedInput) (JR.lexicalField this 'f_NONE))
            (progn
            (setf l_list (jm_getMappedInput_1 (jm_getInputMapping_0 (JR.lexicalField this 'f_inputMapping)) (JR.lexicalField this 'f_selectedGameKey)))
            (setf l_isInputAlreadyMappedToSelectedAction (jm_contains_1 l_list l_input))
            (if l_isInputAlreadyMappedToSelectedAction
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Already Mapped Input: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_input))) this "gameActionCrud")
                (setf (JR.lexicalField this 'f_selectedInput) l_input)
                (jm_update_2 (JR.lexicalField this 'f_helpPaintable) (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_selectedInput))
                (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))
                (progn
                (jm_addNewMapping_2 this l_gameKey l_input))))
            (if (jm_isDelete_1 (JR.lexicalField this 'f_inputMapping) l_input)
            (progn
            (jm_deleteCurrentMapping_0 this))
            (progn
            (jm_setSelectedAction_1 this l_gameKey)))))))

    
(unless (fboundp 'jm_addNewMapping_2) (cl-defgeneric jm_addNewMapping_2 (this p1 p2)))
(cl-defmethod jm_addNewMapping_2 ((this GameInputMappingCanvas) l_gameKey l_input)
  (let (l_METHOD_NAME l_isInputAlreadyMapped l_stringBuffer)
    (cl-block jreturn
        (setf l_METHOD_NAME "addNewMapping")
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this l_METHOD_NAME)
        (setf l_isInputAlreadyMapped (jm_isMapped_1 (jm_getInputMapping_0 (JR.lexicalField this 'f_inputMapping)) l_input))
        (if (and (not l_isInputAlreadyMapped) (not (jm_isSystemInput_1 (JR.lexicalField this 'f_inputMapping) l_input)))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Add Key Mapping : GameKey: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedGameKey)))
            (jm_append_1 l_stringBuffer " Input: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedInput)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
            (jm_add_2 (jm_getInputMapping_0 (JR.lexicalField this 'f_inputMapping)) (JR.lexicalField this 'f_selectedGameKey) l_input)
            (setf (JR.lexicalField this 'f_selectedInput) l_input)
            (jm_update_0 this))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to" this l_METHOD_NAME)
            (jm_setSelectedAction_1 this l_gameKey))))))

    
(unless (fboundp 'jm_deleteCurrentMapping_0) (cl-defgeneric jm_deleteCurrentMapping_0 (this)))
(cl-defmethod jm_deleteCurrentMapping_0 ((this GameInputMappingCanvas))
  (let (l_METHOD_NAME l_list l_stringBuffer)
    (cl-block jreturn
        (setf l_METHOD_NAME "deleteCurrentMapping")
        (setf l_list (jm_getMappedInput_1 (jm_getInputMapping_0 (JR.lexicalField this 'f_inputMapping)) (JR.lexicalField this 'f_selectedGameKey)))
        (if (> (jm_size_0 l_list) 1)
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Start GameKey: ")
            (jm_append_1 l_stringBuffer "Remove Key Mapping: GameKey: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedGameKey)))
            (jm_append_1 l_stringBuffer " Input: ")
            (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_selectedInput)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
            (jm_remove_2 (jm_getInputMapping_0 (JR.lexicalField this 'f_inputMapping)) (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_selectedInput))
            (setf (JR.lexicalField this 'f_selectedInput) (JR.lexicalField this 'f_NONE))
            (jm_update_0 this))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Can't Remove Last Key Mapping" this l_METHOD_NAME))))))

    
(unless (fboundp 'jm_setDefault_0) (cl-defgeneric jm_setDefault_0 (this)))
(cl-defmethod jm_setDefault_0 ((this GameInputMappingCanvas))
  (let ()
    (cl-block jreturn
        (jm_setDefault_1 (JR.lexicalField this 'f_inputMapping) (JR.lexicalField this 'f_abeClientInformation))
        (jm_update_2 (JR.lexicalField this 'f_helpPaintable) (JR.lexicalField this 'f_NONE) (JR.lexicalField this 'f_NONE))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameInputMappingCanvas))
  (let ()
    (cl-block jreturn
        (jm_update_1 (JR.lexicalField this 'f_inputMapping) (JR.lexicalField this 'f_abeClientInformation))
        (jm_update_2 (JR.lexicalField this 'f_helpPaintable) (JR.lexicalField this 'f_selectedGameKey) (JR.lexicalField this 'f_selectedInput))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GameInputMappingCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_helpPaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics)
        (JR.superCall (quote GameCommandCanvas) (function jm_paint_1) this l_graphics)))))
(JR.inheritStatics "GameInputMappingCanvas" "GameCommandCanvas")
(JR.inheritStatics "GameInputMappingCanvas" "InputMappingInterface")


(JR.classPackage "GameInputMappingCanvas" "org.allbinary.game.displayable.canvas")

