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

(defclass GameCommandCanvas (MyCanvas)
  ((f_repaintProcessor :initform nil)
   (f_gameInputStrings :initform nil)
   (f_foregroundBasicColor :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_inputToGameKeyMapping :initform nil)
   (f_gameKeyFactory :initform nil)
   (f_gameKeyEventFactory :initform nil)
   (f_downGameKeyEventHandler :initform nil)
   (f_upGameKeyEventHandler :initform nil)
   (f_repaintBehavior :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_foregroundColor :initform 0)
   (f_backgroundColor :initform 0)
   (f_menuInputProcessor :initform nil)
   (f_menuPaintable :initform nil)
   (f_menuForm :initform nil)
   (f_isSingleKeyRepeatableProcessing :initform nil)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote GameCommandCanvas) (quote (MenuListener DisplayChangeEventListener UpdateMyFontInterface )))

(defvar GameCommandCanvas.jcell_id :jnone)
(defun GameCommandCanvas.jstatic_id ()
  (when (eq GameCommandCanvas.jcell_id :jnone) (setq GameCommandCanvas.jcell_id 0) (setq GameCommandCanvas.jcell_id 0))
  GameCommandCanvas.jcell_id)
(defun GameCommandCanvas.jset_id (value) (setq GameCommandCanvas.jcell_id value))
(gv-define-simple-setter GameCommandCanvas.jstatic_id GameCommandCanvas.jset_id)

    
(defun GameCommandCanvas.jnew_4 (l_cmdListener l_name l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'GameCommandCanvas)))
    (GameCommandCanvas.jinit_4 this l_cmdListener l_name l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun GameCommandCanvas.jinit_4 (this l_cmdListener l_name l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "MyCanvas" 2 this l_name (slot-value (CanvasStrings.jm_getInstance_0) 'f_EMPTY_CHILD_NAME_LIST))
    (setf (slot-value this 'f_repaintProcessor) (jm_create_1 (ScreenRepaintProcessorFactory.jm_getInstance_0) this))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_inputToGameKeyMapping) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0))))
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    (setf (slot-value this 'f_downGameKeyEventHandler) (DownGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upGameKeyEventHandler) (UpGameKeyEventHandler.jm_getInstance_0))
    
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    
    
    (setf (slot-value this 'f_menuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_menuPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_menuForm) (PaintableForm.jm_getNullPaintableForm_0))
    (setf (slot-value this 'f_isSingleKeyRepeatableProcessing) (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)))
    (setf (slot-value this 'f_fontHeight) 0) nil)
        (setf (JR.lexicalField this 'f_repaintBehavior) (RepaintBehavior.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_foregroundBasicColor) l_foregroundBasicColor)
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor)
        (setf (JR.lexicalField this 'f_foregroundColor) (jm_intValue_0 (JR.lexicalField this 'f_foregroundBasicColor)))
        (setf (JR.lexicalField this 'f_backgroundColor) (jm_intValue_0 (JR.lexicalField this 'f_backgroundBasicColor)))
        (jm_initCommands_1 this l_cmdListener)
        (if (not (eq l_cmdListener (NullCommandListener.jstatic_NULL_COMMAND_LISTENER)))
            (progn
            (condition-case jcaught (progn
                (jm_initMenu_0 this)
                (jm_process_0 (JR.lexicalField this 'f_repaintProcessor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught))))))))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this GameCommandCanvas) l_graphics)
  (let (l_font l_rectangle)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_font (jm_getFont_0 l_graphics))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_FD_WIDTH)) (MyFontProcessor.jm_defaultCharWidth_1 l_font)) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_FD_HEIGHT)) (jm_getHeight_0 l_font))) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_UPDATE_MEASUREMENT))
            (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
            (setf l_rectangle (jm_createRectangle_1 this (jm_size_0 (JR.lexicalField this 'f_menuForm))))
            (jm_init_2 (JR.lexicalField this 'f_menuForm) l_rectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_VERTICAL_CENTER_FORM))
            (jm_update_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameCommandCanvas) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this GameCommandCanvas) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (jm_toString_0 (DisplayInfoSingleton.jm_getInstance_0)))) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameCommandCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_initMenu_0) (cl-defgeneric jm_initMenu_0 (this)))
(cl-defmethod jm_initMenu_0 ((this GameCommandCanvas))
  (let (l_form)
    (cl-block jreturn
        (setf l_form (jm_createForm_0 this))
        (setf (JR.lexicalField this 'f_menuForm) l_form)
        (if (not (eq l_form (ScrollSelectionFormNoneFactory.jm_getInstance_0)))
            (progn
            (jm_setMenuInputProcessor_1 this (ImmediateCommandFormInputProcessor.jnew_4 (BasicArrayListD.jnew_0) (JR.i32 (- 1)) this l_form))
            (setf (JR.lexicalField this 'f_menuPaintable) (FormPaintable.jnew_1 l_form))))
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_createForm_0) (cl-defgeneric jm_createForm_0 (this)))
(cl-defmethod jm_createForm_0 ((this GameCommandCanvas))
  (let (l_items l_rectangle)
    (cl-block jreturn
        (setf l_items (jm_getInstance_3 (CommandTextItemArrayFactory.jnew_1 (AllCommandsVisitor.jnew_0)) (jm_getCommandStack_0 this) (JR.lexicalField this 'f_backgroundBasicColor) (JR.lexicalField this 'f_foregroundBasicColor)))
        (setf l_rectangle (jm_createRectangle_1 this (length l_items)))
        (cl-return-from jreturn (CommandCurrentSelectionFormFactory.jm_getInstance_8 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) l_items l_rectangle (slot-value (FormTypeFactory.jm_getInstance_0) 'f_VERTICAL_CENTER_FORM) 15 nil (JR.lexicalField this 'f_backgroundBasicColor) (JR.lexicalField this 'f_foregroundBasicColor))))))

    
(unless (fboundp 'jm_createRectangle_1) (cl-defgeneric jm_createRectangle_1 (this p1)))
(cl-defmethod jm_createRectangle_1 ((this GameCommandCanvas) l_size)
  (let (l_height l_startY l_pointFactory l_rectangle)
    (cl-block jreturn
        (setf l_height (JR.i32 (* l_size (JR.lexicalField this 'f_fontHeight))))
        (setf l_startY (JR.i32 (- (JR.idiv (JR.i32 (* (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)) 2)) 3) l_height)))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_rectangle (Rectangle.jnew_3 (jm_createXY_2 l_pointFactory 30 l_startY) (JR.i32 (- (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) 30)) l_startY))
        (cl-return-from jreturn l_rectangle))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this GameCommandCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "open")
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_addListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_addListenerInterface_1 (DisplayChangeEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this GameCommandCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE))
        (jm_removeListener_1 (BasicMotionGesturesHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_removeListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_removeListener_1 (DisplayChangeEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameCommandCanvas))
  (let ()
    (cl-block jreturn
        (jm_process_0 (JR.lexicalField this 'f_repaintProcessor)))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this GameCommandCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameCommandCanvas.jstatic_id)))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this GameCommandCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this GameCommandCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyRepeated_1) (cl-defgeneric jm_keyRepeated_1 (this p1)))
(cl-defmethod jm_keyRepeated_1 ((this GameCommandCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyRepeatedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this GameCommandCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED))
        (jm_addGameKeyEvent_3 this l_keyCode 0 nil))))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this GameCommandCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_removeGameKeyEvent_3 this l_keyCode l_deviceId nil))))

    
(unless (fboundp 'jm_keyRepeatedByDevice_2) (cl-defgeneric jm_keyRepeatedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyRepeatedByDevice_2 ((this GameCommandCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_isSingleKeyRepeatableProcessing)
            (progn
            (jm_addGameKeyEvent_3 this l_keyCode l_deviceId t))))))

    
(unless (fboundp 'jm_addGameKeyEvent_3) (cl-defgeneric jm_addGameKeyEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_addGameKeyEvent_3 ((this GameCommandCanvas) l_keyCode l_deviceId l_repeated)
  (let (l_gameKey l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) this l_keyCode))
            (if (not (eq l_gameKey (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE)))
                (progn
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_gameKey))
                (jm_fireEvent_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_deviceId) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_removeGameKeyEvent_3) (cl-defgeneric jm_removeGameKeyEvent_3 (this p1 p2 p3)))
(cl-defmethod jm_removeGameKeyEvent_3 ((this GameCommandCanvas) l_keyCode l_deviceId l_repeated)
  (let (l_gameKey l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) this l_keyCode))
            (if (not (eq l_gameKey (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_NONE)))
                (progn
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_gameKey))
                (jm_fireEvent_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this GameCommandCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_menuPaintable) l_graphics)
        (jm_repaint_1 (JR.lexicalField this 'f_repaintBehavior) this)))))

    
(unless (fboundp 'jm_setMenuInputProcessor_1) (cl-defgeneric jm_setMenuInputProcessor_1 (this p1)))
(cl-defmethod jm_setMenuInputProcessor_1 ((this GameCommandCanvas) l_menuInputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuInputProcessor) l_menuInputProcessor))))

    
(unless (fboundp 'jm_getMenuInputProcessor_0) (cl-defgeneric jm_getMenuInputProcessor_0 (this)))
(cl-defmethod jm_getMenuInputProcessor_0 ((this GameCommandCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuInputProcessor)))))
(JR.inheritStatics "GameCommandCanvas" "MyCanvas")
(JR.inheritStatics "GameCommandCanvas" "MenuListener")
(JR.inheritStatics "GameCommandCanvas" "DisplayChangeEventListener")
(JR.inheritStatics "GameCommandCanvas" "UpdateMyFontInterface")


(JR.classPackage "GameCommandCanvas" "org.allbinary.game.displayable.canvas")

