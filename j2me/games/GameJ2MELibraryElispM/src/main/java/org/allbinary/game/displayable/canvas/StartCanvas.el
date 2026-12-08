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

(defclass StartCanvas (RunnableCanvas)
  ((f_basicColorFactory :initform nil)
   (f_features :initform nil)
   (f_openGLFeatureFactory :initform nil)
   (f_myCommandsFactory :initform nil)
   (f_gameAdStateFactory :initform nil)
   (f_gameStateFactory :initform nil)
   (f_gameInputStrings :initform nil)
   (f_formUtil :initform nil)
   (f_basicGameDemoPaintable :initform nil)
   (f_specialAnimationInterface :initform nil)
   (f_paintedSpecialAnimationInterface :initform nil)
   (f_fullScreenUtil :initform nil)
   (f_highScoresHelper :initform nil)
   (f_realHighScoresPaintable :initform nil)
   (f_highScoresPaintable :initform nil)
   (f_state :initform 0)
   (f_timeDelayHelper :initform nil)
   (f_highScoresFactoryInterface :initform nil)
   (f_menuInputProcessor :initform nil)
   (f_menuForm :initform nil)
   (f_gameInitializationInterfaceFactoryInterface :initform nil)
   (f_initialized :initform nil)
   (f_defaultPaintableInterface :initform nil)
   (f_paintableInterface :initform nil)
   (f_overlayPaintable :initform nil)
   (f_tempWait :initform 0)
   (f_inputToGameKeyMapping :initform nil)
   (f_gameRunnable :initform nil)
   (f_progressPaintable :initform nil)
   (f_isSingleKeyRepeatableProcessing :initform nil)
   (f_NONE :initform nil)
   (f_gameKeyEventFactory :initform nil)
   (f_SET_STATE :initform nil)
   (f_baseGameStatistics :initform nil)))

(JR.registerInterfaces (quote StartCanvas) (quote (GameCanvasRunnableInterface MenuListener DisplayChangeEventListener )))

(defvar StartCanvas.jcell_id :jnone)
(defun StartCanvas.jstatic_id ()
  (when (eq StartCanvas.jcell_id :jnone) (setq StartCanvas.jcell_id 0) (setq StartCanvas.jcell_id 0))
  StartCanvas.jcell_id)
(defun StartCanvas.jset_id (value) (setq StartCanvas.jcell_id value))
(gv-define-simple-setter StartCanvas.jstatic_id StartCanvas.jset_id)

(defvar StartCanvas.jcell_BOT_GAME_STATS :jnone)
(defun StartCanvas.jstatic_BOT_GAME_STATS ()
  (when (eq StartCanvas.jcell_BOT_GAME_STATS :jnone) (setq StartCanvas.jcell_BOT_GAME_STATS nil) (setq StartCanvas.jcell_BOT_GAME_STATS "Bot Game Statistics: "))
  StartCanvas.jcell_BOT_GAME_STATS)
(defun StartCanvas.jset_BOT_GAME_STATS (value) (setq StartCanvas.jcell_BOT_GAME_STATS value))
(gv-define-simple-setter StartCanvas.jstatic_BOT_GAME_STATS StartCanvas.jset_BOT_GAME_STATS)

    
(defun StartCanvas.jnew_7 (l_abeClientInformation l_commandListener l_highScoresFactoryInterface l_paintable l_overlayPaintable l_gameInitializationInterfaceFactoryInterface l_isContinue)
  (let ((this (make-instance 'StartCanvas)))
    (StartCanvas.jinit_7 this l_abeClientInformation l_commandListener l_highScoresFactoryInterface l_paintable l_overlayPaintable l_gameInitializationInterfaceFactoryInterface l_isContinue)
    this))

(defun StartCanvas.jinit_7 (this l_abeClientInformation l_commandListener l_highScoresFactoryInterface l_paintable l_overlayPaintable l_gameInitializationInterfaceFactoryInterface l_isContinue)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RunnableCanvas" 3 this l_commandListener (slot-value (CurrentDisplayableFactory.jm_getInstance_0) 'f_DEFAULT_CHILD_NAME_LIST) t)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_openGLFeatureFactory) (OpenGLFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_myCommandsFactory) (MyCommandsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameAdStateFactory) (GameAdStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    (setf (slot-value this 'f_formUtil) (FormUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicGameDemoPaintable) (StatePaintableFactory.jm_getInstance_0))
    (setf (slot-value this 'f_specialAnimationInterface) (SpecialAnimation.jm_getInstance_0))
    (setf (slot-value this 'f_paintedSpecialAnimationInterface) (SpecialAnimation.jm_getInstance_0))
    (setf (slot-value this 'f_fullScreenUtil) (FullScreenUtil.jm_getInstance_0))
    (setf (slot-value this 'f_highScoresHelper) (HighScoresHelper.jnew_0))
    (setf (slot-value this 'f_realHighScoresPaintable) (HighScoresPaintable.jnew_0))
    (setf (slot-value this 'f_highScoresPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_state) 0)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 6000))
    
    (setf (slot-value this 'f_menuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_menuForm) (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))
    
    
    (setf (slot-value this 'f_defaultPaintableInterface) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_paintableInterface) (NullPaintable.jm_getInstance_0))
    
    (setf (slot-value this 'f_tempWait) (slot-value (NullWaitGameRunnable.jm_getInstance_0) 'f_WAIT))
    (setf (slot-value this 'f_inputToGameKeyMapping) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0))))
    (setf (slot-value this 'f_gameRunnable) (NullWaitGameRunnable.jm_getInstance_0))
    (setf (slot-value this 'f_progressPaintable) (ProgressCanvasFactory.jm_getLazyInstance_0))
    (setf (slot-value this 'f_isSingleKeyRepeatableProcessing) (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)))
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    (setf (slot-value this 'f_SET_STATE) "setState")
    (setf (slot-value this 'f_baseGameStatistics) (GameStatisticsFactory.jm_getInstance_0)) nil)
        (jm_setWait_1 this (slot-value (NullWaitGameRunnable.jm_getInstance_0) 'f_WAIT))
        (setf (JR.lexicalField this 'f_gameInitializationInterfaceFactoryInterface) l_gameInitializationInterfaceFactoryInterface)
        (jm_initDemo_3 (GameInitializationUtil.jm_getInstance_0) l_abeClientInformation this l_gameInitializationInterfaceFactoryInterface)
        (jm_fireEvent_1 (ResizableListenerHandler.jm_getInstance_0) nil)
        (setf (JR.lexicalField this 'f_overlayPaintable) l_overlayPaintable)
        (setf (JR.lexicalField this 'f_highScoresFactoryInterface) l_highScoresFactoryInterface)
        (jm_setDefaultPaintableInterface_1 this l_paintable)
        (jm_setPaintableInterface_1 this (jm_getDefaultPaintableInterface_0 this))
        (if l_isContinue
            (progn
            (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CONTINUE_COMMAND))))
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND))
            (progn
            (jm_mediaInit_0 this)))
        (jm_addListenerInterface_1 (DisplayChangeEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this StartCanvas) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this StartCanvas) l_displayChangeEvent)
  (let (l_scrollSelectionForm l_formType l_rectangle)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_scrollSelectionForm (jm_getMenuForm_0 this))
            (if (not (null l_scrollSelectionForm))
                (progn
                (setf l_formType (jm_getFormType_0 (FormTypeFactory.jm_getInstance_0)))
                (setf l_rectangle (jm_createFormRectangle_0 (JR.lexicalField this 'f_formUtil)))
                (jm_init_2 l_scrollSelectionForm l_rectangle l_formType)))
            (jm_init_0 (JR.lexicalField this 'f_overlayPaintable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getCustomCommands_0) (cl-defgeneric jm_getCustomCommands_0 (this)))
(cl-defmethod jm_getCustomCommands_0 ((this StartCanvas))
  (let (l_gameCommandsFactory l_commandList l_inApplicationPurchaseFactory l_list l_isOverScan l_commandArray)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (setf l_commandArray (vector (slot-value l_gameCommandsFactory 'f_START_COMMAND) (slot-value (HighScoreCommands.jm_getInstance_0) 'f_DISPLAY) (GameInputMappingCanvas.jstatic_DISPLAY) (slot-value l_gameCommandsFactory 'f_DISPLAY_ABOUT)))
            (cl-return-from jreturn l_commandArray))
            (progn
            (setf l_commandList (BasicArrayListD.jnew_0))
            (jm_add_1 l_commandList (slot-value l_gameCommandsFactory 'f_START_COMMAND))
            (setf l_inApplicationPurchaseFactory (InApplicationPurchaseFactory.jm_getInstance_0))
            (if (jm_isEnabled_0 l_inApplicationPurchaseFactory)
                (progn
                (setf l_list (jm_getList_0 (LockableFeatureFactory.jm_getInstance_0)))
                (if (and (> (jm_size_0 l_list) 0) (not (jm_isPurchased_1 l_inApplicationPurchaseFactory (jm_get_1 l_list 0))))
                    (progn
                    (jm_add_1 l_commandList (slot-value l_gameCommandsFactory 'f_BUY_COMMAND))))))
            (jm_add_1 l_commandList (slot-value (HighScoreCommands.jm_getInstance_0) 'f_DISPLAY))
            (condition-case jcaught (progn
                (setf l_isOverScan (jm_isOverScan_0 (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0))))
                (if (SWTUtil.jstatic_isSWT)
                    (progn
                    (jm_add_1 l_commandList (GameInputMappingCanvas.jstatic_DISPLAY)))
                    (if (not l_isOverScan)
                    (progn
                    (jm_add_1 l_commandList (slot-value l_gameCommandsFactory 'f_DISPLAY_OPTIONS))
                    (jm_add_1 l_commandList (slot-value l_gameCommandsFactory 'f_DISPLAY_LOAD_FORM))
                    (jm_add_1 l_commandList (GameInputMappingCanvas.jstatic_DISPLAY)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                nil)) (t (signal (car jcaught) (cdr jcaught))))))
            (jm_add_1 l_commandList (slot-value l_gameCommandsFactory 'f_DISPLAY_ABOUT))
            (setf l_commandArray (jm_toArray_0 l_commandList))
            (cl-return-from jreturn l_commandArray))))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this StartCanvas) l_cmdListener)
  (let (l_commandArray l_size l_index)
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (setf l_commandArray (jm_getCustomCommands_0 this))
        (setf l_size (length l_commandArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_addCommand_1 this (aref l_commandArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (CustomGameMenuUtil.jm_add_1 this)
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_initPostPaint_0) (cl-defgeneric jm_initPostPaint_0 (this)))
(cl-defmethod jm_initPostPaint_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mediaInit_0) (cl-defgeneric jm_mediaInit_0 (this)))
(cl-defmethod jm_mediaInit_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (AllBinaryMediaManager.jm_init_1 (EarlySoundsFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_itemStateChanged_1) (cl-defgeneric jm_itemStateChanged_1 (this p1)))
(cl-defmethod jm_itemStateChanged_1 ((this StartCanvas) l_item)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_initMenu_0) (cl-defgeneric jm_initMenu_0 (this)))
(cl-defmethod jm_initMenu_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_close_0 this)
        (jm_open_0 this))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_addListenerInterface_1 (BasicMotionGesturesHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_addListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_removeListener_1 (BasicMotionGesturesHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this))
        (jm_removeListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getMenuInputProcessor_0 this)))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StartCanvas.jstatic_id)))))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this StartCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this StartCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyRepeated_1) (cl-defgeneric jm_keyRepeated_1 (this p1)))
(cl-defmethod jm_keyRepeated_1 ((this StartCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyRepeatedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this StartCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_addGameKeyEvent_2 this l_keyCode nil))))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this StartCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_removeGameKeyEvent_2 this l_keyCode nil))))

    
(unless (fboundp 'jm_keyRepeatedByDevice_2) (cl-defgeneric jm_keyRepeatedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyRepeatedByDevice_2 ((this StartCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_isSingleKeyRepeatableProcessing)
            (progn
            (jm_addGameKeyEvent_2 this l_keyCode t))))))

    
(unless (fboundp 'jm_addGameKeyEvent_2) (cl-defgeneric jm_addGameKeyEvent_2 (this p1 p2)))
(cl-defmethod jm_addGameKeyEvent_2 ((this StartCanvas) l_keyCode l_repeated)
  (let (l_gameKey l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) this l_keyCode))
            (if (not (eq l_gameKey (JR.lexicalField this 'f_NONE)))
                (progn
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_gameKey))
                (jm_fireEvent_1 (DownGameKeyEventHandler.jm_getInstance_0) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_removeGameKeyEvent_2) (cl-defgeneric jm_removeGameKeyEvent_2 (this p1 p2)))
(cl-defmethod jm_removeGameKeyEvent_2 ((this StartCanvas) l_keyCode l_repeated)
  (let (l_gameKey l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) this l_keyCode))
            (if (not (eq l_gameKey (JR.lexicalField this 'f_NONE)))
                (progn
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this l_gameKey))
                (jm_fireEvent_1 (UpGameKeyEventHandler.jm_getInstance_0) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_close_0 this)
        (jm_setPaused_1 this t))))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_open_0 this)
        (jm_setPaused_1 this nil))))

    
(unless (fboundp 'jm_isPausable_0) (cl-defgeneric jm_isPausable_0 (this)))
(cl-defmethod jm_isPausable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (if (eq (jm_getUsedRunnable_0 (CurrentDisplayableFactory.jm_getInstance_0)) (NullWaitGameRunnable.jm_getInstance_0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isGameOver_0) (cl-defgeneric jm_isGameOver_0 (this)))
(cl-defmethod jm_isGameOver_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)) " since not a game")) this "isGameOver")
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setLoadStateHashtable_1) (cl-defgeneric jm_setLoadStateHashtable_1 (this p1)))
(cl-defmethod jm_setLoadStateHashtable_1 ((this StartCanvas) l_hashtable)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Trying to continue a demo lol - only continue a game canvas not the demo" this "setLoadStateHashtable"))))

    
(unless (fboundp 'jm_getLoadStateHashtable_0) (cl-defgeneric jm_getLoadStateHashtable_0 (this)))
(cl-defmethod jm_getLoadStateHashtable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Trying to continue a demo lol - only continue a game canvas not the demo" this "getLoadStateHashtable")
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_stdUtil) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Trying to save the AI lol" this "getCurrentStateHashtable")
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_stdUtil) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_setHighScoreSubmitted_1) (cl-defgeneric jm_setHighScoreSubmitted_1 (this p1)))
(cl-defmethod jm_setHighScoreSubmitted_1 ((this StartCanvas) l_isNotUsed)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this StartCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_paintableInterface) l_graphics)
        (jm_paintXY_3 (JR.lexicalField this 'f_paintedSpecialAnimationInterface) l_graphics 0 0)
        (jm_paint_1 (JR.lexicalField this 'f_highScoresPaintable) l_graphics)
        (jm_paint_1 (jm_getBasicGameDemoPaintable_0 this) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_overlayPaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_progressPaintable) l_graphics))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this StartCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paintThreed_1 (JR.lexicalField this 'f_paintableInterface) l_graphics)
        (jm_paintThreedXYZ_4 (JR.lexicalField this 'f_paintedSpecialAnimationInterface) l_graphics 0 0 0))))

    
(unless (fboundp 'jm_processGameOver_0) (cl-defgeneric jm_processGameOver_0 (this)))
(cl-defmethod jm_processGameOver_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Not Implemented since not a game" this "setGameOver"))))

    
(unless (fboundp 'jm_demoStateChange_0) (cl-defgeneric jm_demoStateChange_0 (this)))
(cl-defmethod jm_demoStateChange_0 ((this StartCanvas))
  (let (l_newState l_highScores)
    (cl-block jreturn
        (setf l_newState (JR.i32 (+ (JR.lexicalField this 'f_state) 1)))
        (if (> l_newState 2)
            (progn
            (setf l_newState 0))
            (if (= l_newState 2)
            (progn
            (if (not (jm_isAnyHighScores_0 (JR.lexicalField this 'f_highScoresHelper)))
                (progn
                (setf l_newState 0))
                (progn
                (setf l_highScores (jm_getNextHighScores_0 (JR.lexicalField this 'f_highScoresHelper)))
                (if (eq l_highScores (NullHighScoresSingletonFactory.jm_getInstance_0))
                    (progn
                    (setf l_newState 0))
                    (progn
                    (jm_setHighScores_1 (jm_getRealHighScoresPaintable_0 this) l_highScores))))))))
        (jm_setState_1 this l_newState)
        (jm_updateDemoState_0 this))))

    
(unless (fboundp 'jm_updateDemoState_0) (cl-defgeneric jm_updateDemoState_0 (this)))
(cl-defmethod jm_updateDemoState_0 ((this StartCanvas))
  (let (l_gameAdState)
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (JR.toString (jm_createInstance_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.lexicalField this 'f_state))) this (JR.lexicalField this 'f_SET_STATE))
        (jm_setState_1 (jm_getBasicGameDemoPaintable_0 this) (JR.lexicalField this 'f_state))
        (if (= (JR.lexicalField this 'f_state) 0)
            (progn
            (setf (JR.lexicalField this 'f_highScoresPaintable) (NullPaintable.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_paintedSpecialAnimationInterface) (jm_getSpecialAnimationInterface_0 this))
            (jm_reset_0 (jm_getSpecialAnimationInterface_0 this)))
            (if (= (JR.lexicalField this 'f_state) 1)
            (progn
            (setf (JR.lexicalField this 'f_paintedSpecialAnimationInterface) (SpecialAnimation.jm_getInstance_0)))
            (if (= (JR.lexicalField this 'f_state) 2)
            (progn
            (setf (JR.lexicalField this 'f_highScoresPaintable) (jm_getRealHighScoresPaintable_0 this))))))
        (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
        (jm_processPageAdState_0 l_gameAdState))))

    
(unless (fboundp 'jm_getNextRandom_0) (cl-defgeneric jm_getNextRandom_0 (this)))
(cl-defmethod jm_getNextRandom_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createGameLayerManager_1) (cl-defgeneric jm_createGameLayerManager_1 (this p1)))
(cl-defmethod jm_createGameLayerManager_1 ((this StartCanvas) l_randomValue)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createRunnable_1) (cl-defgeneric jm_createRunnable_1 (this p1)))
(cl-defmethod jm_createRunnable_1 ((this StartCanvas) l_randomLevel)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createCanvas_0) (cl-defgeneric jm_createCanvas_0 (this)))
(cl-defmethod jm_createCanvas_0 ((this StartCanvas))
  (let (l_randomLevel)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoresPaintable) (NullPaintable.jm_getInstance_0))
        (setf l_randomLevel (jm_getNextRandom_0 this)))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_preDemoProcess_0) (cl-defgeneric jm_preDemoProcess_0 (this)))
(cl-defmethod jm_preDemoProcess_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_update_0 (JR.lexicalField this 'f_overlayPaintable)))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this StartCanvas))
  (let (l_indexedAnimationBehavior l_demoGameMidlet)
    (cl-block jreturn
        (jm_processInputList_0 (jm_getMenuInputProcessor_0 this))
        (jm_preDemoProcess_0 this)
        (if (= (JR.lexicalField this 'f_state) 0)
            (progn
            (setf l_indexedAnimationBehavior (jm_getAnimationBehavior_0 (jm_getSpecialAnimationInterface_0 this)))
            (if (< (slot-value l_indexedAnimationBehavior 'f_loopIndex) 1)
                (progn
                (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))))
            (setf l_demoGameMidlet (jm_getCustomCommandListener_0 this)))))))

    
(unless (fboundp 'jm_startDemoGame_0) (cl-defgeneric jm_startDemoGame_0 (this)))
(cl-defmethod jm_startDemoGame_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processGame_0) (cl-defgeneric jm_processGame_0 (this)))
(cl-defmethod jm_processGame_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_run_0 (JR.lexicalField this 'f_gameRunnable))
        (jm_nextFrame_0 (JR.lexicalField this 'f_specialAnimationInterface))
        (jm_process_0 this))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this StartCanvas))
  (let (l_progressCanvas)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
        (condition-case jcaught (progn
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas 50 "Demo Thread")
            (jm_setCurrentThread_0 this)
            (jm_setRunning_1 this t)
            (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ONDEMAND))
                (progn
                (jm_end_0 l_progressCanvas))
                (progn
                (jm_addNormalPortion_2 l_progressCanvas 50 "Demo Thread Running")))
            (jm_initOnRun_2 (JR.lexicalField this 'f_fullScreenUtil) this (jm_getCustomCommandListener_0 this))
            (jm_initMenu_0 this)
            (jm_initPostPaint_0 this)
            (jm_updateDemoState_0 this)
            (if (jm_isDefault_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AS_GAME_THREAD))
                (progn
                (jm_onResume_0 (OpenGLThreadUtil.jm_getInstance_0))))
            (if (or (jm_isDefault_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AS_GAME_THREAD)) (J2MEUtil.jm_isHTML_0))
                (progn
                nil)
                (progn
                (cl-block jbreak (while (jm_isRunning_0 this)
                        (cl-block jcontinue
                    (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_loopTimeHelper))
                    (jm_processGame_0 this)
                    (jm_processLoopSleep_0 this))))
                (jm_end_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this StartCanvas) l_running)
  (let (l_currentDisplayableFactory)
    (cl-block jreturn
        (JR.superCall (quote RunnableCanvas) (function jm_setRunning_1) this l_running)
        (condition-case jcaught (progn
            (if (and (or (jm_isDefault_1 (JR.lexicalField this 'f_features) (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL)) (J2MEUtil.jm_isHTML_0)) (not l_running))
                (progn
                (setf l_currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                (jm_clearRunnable_0 l_currentDisplayableFactory)
                (jm_end_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_SET_RUNNING) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this StartCanvas))
  (let (l_progressCanvas)
    (cl-block jreturn
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_add_1 (JR.lexicalField this 'f_baseGameStatistics) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (StartCanvas.jstatic_BOT_GAME_STATS)) (jm_toString_0 (JR.lexicalField this 'f_baseGameStatistics))) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))))
        (jm_init_0 (JR.lexicalField this 'f_baseGameStatistics))
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ONDEMAND))
            (progn
            (jm_start_0 l_progressCanvas)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Demo End" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
        (jm_close_0 this)
        (jm_removeListener_1 (DisplayChangeEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this StartCanvas) l_gameState)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getGameState_0) (cl-defgeneric jm_getGameState_0 (this)))
(cl-defmethod jm_getGameState_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))))

    
(unless (fboundp 'jm_getState_0) (cl-defgeneric jm_getState_0 (this)))
(cl-defmethod jm_getState_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_state)))))

    
(unless (fboundp 'jm_setState_1) (cl-defgeneric jm_setState_1 (this p1)))
(cl-defmethod jm_setState_1 ((this StartCanvas) l_state)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_state) l_state))))

    
(unless (fboundp 'jm_isHighScoreSubmitted_0) (cl-defgeneric jm_isHighScoreSubmitted_0 (this)))
(cl-defmethod jm_isHighScoreSubmitted_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Wow the AI got a high score!" this "isHighScoreSubmitted")
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getRealHighScoresPaintable_0) (cl-defgeneric jm_getRealHighScoresPaintable_0 (this)))
(cl-defmethod jm_getRealHighScoresPaintable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_realHighScoresPaintable)))))

    
(unless (fboundp 'jm_setSpecialAnimationInterface_1) (cl-defgeneric jm_setSpecialAnimationInterface_1 (this p1)))
(cl-defmethod jm_setSpecialAnimationInterface_1 ((this StartCanvas) l_specialAnimationInterface)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 l_specialAnimationInterface 0)
        (setf (JR.lexicalField this 'f_specialAnimationInterface) l_specialAnimationInterface))))

    
(unless (fboundp 'jm_getSpecialAnimationInterface_0) (cl-defgeneric jm_getSpecialAnimationInterface_0 (this)))
(cl-defmethod jm_getSpecialAnimationInterface_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_specialAnimationInterface)))))

    
(unless (fboundp 'jm_setPaintableInterface_1) (cl-defgeneric jm_setPaintableInterface_1 (this p1)))
(cl-defmethod jm_setPaintableInterface_1 ((this StartCanvas) l_paintableInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintableInterface) l_paintableInterface))))

    
(unless (fboundp 'jm_getPaintableInterface_0) (cl-defgeneric jm_getPaintableInterface_0 (this)))
(cl-defmethod jm_getPaintableInterface_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paintableInterface)))))

    
(unless (fboundp 'jm_setDefaultPaintableInterface_1) (cl-defgeneric jm_setDefaultPaintableInterface_1 (this p1)))
(cl-defmethod jm_setDefaultPaintableInterface_1 ((this StartCanvas) l_defaultPaintableInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_defaultPaintableInterface) l_defaultPaintableInterface))))

    
(unless (fboundp 'jm_getDefaultPaintableInterface_0) (cl-defgeneric jm_getDefaultPaintableInterface_0 (this)))
(cl-defmethod jm_getDefaultPaintableInterface_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_defaultPaintableInterface)))))

    
(unless (fboundp 'jm_getHighScoresFactoryInterface_0) (cl-defgeneric jm_getHighScoresFactoryInterface_0 (this)))
(cl-defmethod jm_getHighScoresFactoryInterface_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoresFactoryInterface)))))

    
(unless (fboundp 'jm_setMenuInputProcessor_1) (cl-defgeneric jm_setMenuInputProcessor_1 (this p1)))
(cl-defmethod jm_setMenuInputProcessor_1 ((this StartCanvas) l_menuInputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuInputProcessor) l_menuInputProcessor))))

    
(unless (fboundp 'jm_getMenuInputProcessor_0) (cl-defgeneric jm_getMenuInputProcessor_0 (this)))
(cl-defmethod jm_getMenuInputProcessor_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuInputProcessor)))))

    
(unless (fboundp 'jm_getMenuForm_0) (cl-defgeneric jm_getMenuForm_0 (this)))
(cl-defmethod jm_getMenuForm_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuForm)))))

    
(unless (fboundp 'jm_setMenuForm_1) (cl-defgeneric jm_setMenuForm_1 (this p1)))
(cl-defmethod jm_setMenuForm_1 ((this StartCanvas) l_menuForm)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuForm) l_menuForm))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))

    
(unless (fboundp 'jm_getOverlayPaintable_0) (cl-defgeneric jm_getOverlayPaintable_0 (this)))
(cl-defmethod jm_getOverlayPaintable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_overlayPaintable)))))

    
(unless (fboundp 'jm_setBasicGameDemoPaintable_1) (cl-defgeneric jm_setBasicGameDemoPaintable_1 (this p1)))
(cl-defmethod jm_setBasicGameDemoPaintable_1 ((this StartCanvas) l_basicGameDemoPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicGameDemoPaintable) l_basicGameDemoPaintable))))

    
(unless (fboundp 'jm_getBasicGameDemoPaintable_0) (cl-defgeneric jm_getBasicGameDemoPaintable_0 (this)))
(cl-defmethod jm_getBasicGameDemoPaintable_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicGameDemoPaintable)))))

    
(unless (fboundp 'jm_setTempWait_1) (cl-defgeneric jm_setTempWait_1 (this p1)))
(cl-defmethod jm_setTempWait_1 ((this StartCanvas) l_tempWait)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tempWait) l_tempWait))))

    
(unless (fboundp 'jm_getTempWait_0) (cl-defgeneric jm_getTempWait_0 (this)))
(cl-defmethod jm_getTempWait_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tempWait)))))

    
(unless (fboundp 'jm_isSingleThread_0) (cl-defgeneric jm_isSingleThread_0 (this)))
(cl-defmethod jm_isSingleThread_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (or (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0)) (SWTUtil.jstatic_isSWT))))))

    
(unless (fboundp 'jm_isRunningInAnotherThread_0) (cl-defgeneric jm_isRunningInAnotherThread_0 (this)))
(cl-defmethod jm_isRunningInAnotherThread_0 ((this StartCanvas))
  (let (l_features l_openGLFeatureFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (jm_isDefault_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn (jm_isRunning_0 this)))))))

    
(unless (fboundp 'jm_getGameInitializationInterfaceFactoryInterface_0) (cl-defgeneric jm_getGameInitializationInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getGameInitializationInterfaceFactoryInterface_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInitializationInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RunnableCanvas) (function jm_getTitle_0) this)))))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RunnableCanvas) (function jm_isPaused_0) this)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this StartCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RunnableCanvas) (function jm_getType_0) this)))))
(JR.inheritStatics "StartCanvas" "RunnableCanvas")
(JR.inheritStatics "StartCanvas" "GameCanvasRunnableInterface")
(JR.inheritStatics "StartCanvas" "MenuListener")
(JR.inheritStatics "StartCanvas" "DisplayChangeEventListener")


(JR.classPackage "StartCanvas" "org.allbinary.game.displayable.canvas")

