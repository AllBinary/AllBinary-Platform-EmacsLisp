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

(defclass AllBinaryGameCanvas (RunnableCanvas)
  ((f_basicColorFactory :initform nil)
   (f_basicSetColorUtil :initform nil)
   (f_touchFeatureFactory :initform nil)
   (f_openGLFeatureFactory :initform nil)
   (f_touchButtonFactory :initform nil)
   (f_gameAdStateFactory :initform nil)
   (f_gameStrings :initform nil)
   (f_gameInputStrings :initform nil)
   (f_gameStateFactory :initform nil)
   (f_gameTickTimeDelayHelper :initform nil)
   (f_gameTickDisplayInfoSingleton :initform nil)
   (f_gameRunnable :initform nil)
   (f_gamePauseRunnable :initform nil)
   (f_formUtil :initform nil)
   (f_myFormUtil :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_gameSpecificPaintable :initform nil)
   (f_sensorGameUpdateProcessor :initform nil)
   (f_endGameInfo :initform nil)
   (f_startIntermissionInterface :initform nil)
   (f_endLevelIntermissionInterface :initform nil)
   (f_gameLayerManager :initform nil)
   (f_gameState :initform nil)
   (f_gameOver :initform nil)
   (f_initialized :initform nil)
   (f_gameStateTimeHelper :initform nil)
   (f_highScoresHelper :initform nil)
   (f_highScoreSubmitted :initform nil)
   (f_realHighScoresPaintable :initform nil)
   (f_highScoresPaintable :initform nil)
   (f_localPlayerGameInputList :initform nil)
   (f_isCheating :initform nil)
   (f_hashtable :initform nil)
   (f_isSingleKeyRepeatableProcessing :initform nil)
   (f_gameInitializationInterfaceFactoryInterface :initform nil)
   (f_touchButtonsPaintable :initform nil)
   (f_touchPaintable :initform nil)
   (f_cheatProcessor :initform nil)
   (f_gameInputProcessor :initform nil)
   (f_endGameProcessor :initform nil)
   (f_realEndGameProcessor :initform nil)
   (f_startIntermissionProcessor :initform nil)
   (f_realStartIntermissionProcessor :initform nil)
   (f_endGamePaintable :initform nil)
   (f_endGameStatePaintable :initform nil)
   (f_nonBotPaintable :initform nil)
   (f_intermissionPaintable :initform nil)
   (f_startIntermissionPaintable :initform nil)
   (f_mainStateProcessor :initform nil)
   (f_processGameProcessor :initform nil)
   (f_highScoresFactoryInterface :initform nil)
   (f_startLevel :initform 0)
   (f_mainMenuInputProcessor :initform nil)
   (f_popupMenuInputProcessor :initform nil)
   (f_menuInputProcessor :initform nil)
   (f_menuForm :initform nil)
   (f_formPaintable :initform nil)
   (f_openMenuPaintable :initform nil)
   (f_menuPaintable :initform nil)
   (f_currentTouchInputFactory :initform nil)
   (f_colorFillPaintable :initform nil)
   (f_baseGameStatistics :initform nil)
   (f_primaryPlayerQueue :initform nil)
   (f_secondaryPlayerQueue :initform nil)
   (f_BUILD_GAME :initform nil)
   (f_gameTypeFactory :initform nil)
   (f_screenCapture :initform nil)
   (f_basicMotionGesturesHandler :initform nil)
   (f_gameKeyEventHandler :initform nil)
   (f_gameBehavior :initform nil)
   (f_menuBehavior :initform nil)
   (f_progressPaintable :initform nil)
   (f_fontHeightP :initform 0)
   (f_gameCanvasStartListener :initform nil)
   (f_rawGameInputProcessor :initform nil)
   (f_rawInputProcessor :initform nil)
   (f_inputProcessor :initform nil)
   (f_YIELD_SLEEP :initform 0)))

(JR.registerInterfaces (quote AllBinaryGameCanvas) (quote (AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface )))

(defvar AllBinaryGameCanvas.jcell_id :jnone)
(defun AllBinaryGameCanvas.jstatic_id ()
  (when (eq AllBinaryGameCanvas.jcell_id :jnone) (setq AllBinaryGameCanvas.jcell_id 0) (setq AllBinaryGameCanvas.jcell_id 0))
  AllBinaryGameCanvas.jcell_id)
(defun AllBinaryGameCanvas.jset_id (value) (setq AllBinaryGameCanvas.jcell_id value))
(gv-define-simple-setter AllBinaryGameCanvas.jstatic_id AllBinaryGameCanvas.jset_id)

(defvar AllBinaryGameCanvas.jcell_TYPE :jnone)
(defun AllBinaryGameCanvas.jstatic_TYPE ()
  (when (eq AllBinaryGameCanvas.jcell_TYPE :jnone) (setq AllBinaryGameCanvas.jcell_TYPE 0) (setq AllBinaryGameCanvas.jcell_TYPE 2))
  AllBinaryGameCanvas.jcell_TYPE)
(defun AllBinaryGameCanvas.jset_TYPE (value) (setq AllBinaryGameCanvas.jcell_TYPE value))
(gv-define-simple-setter AllBinaryGameCanvas.jstatic_TYPE AllBinaryGameCanvas.jset_TYPE)

    
(defun AllBinaryGameCanvas.jnew_5 (l_commandListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
  (let ((this (make-instance 'AllBinaryGameCanvas)))
    (AllBinaryGameCanvas.jinit_5 this l_commandListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
    this))

(defun AllBinaryGameCanvas.jinit_5 (this l_commandListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RunnableCanvas" 3 this l_commandListener (slot-value (CanvasStrings.jm_getInstance_0) 'f_EMPTY_CHILD_NAME_LIST) t)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_touchFeatureFactory) (TouchFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_openGLFeatureFactory) (OpenGLFeatureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_touchButtonFactory) (TouchButtonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameAdStateFactory) (GameAdStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameStrings) (GameStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickTimeDelayHelper) (GameTickTimeDelayHelperFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameTickDisplayInfoSingleton) (GameTickDisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_gameRunnable) (GameCanvasRunnable.jnew_1 this))
    (setf (slot-value this 'f_gamePauseRunnable) (GameCanvasPauseRunnable.jnew_1 this))
    (setf (slot-value this 'f_formUtil) (FormUtil.jm_getInstance_0))
    (setf (slot-value this 'f_myFormUtil) (MyFormUtil.jm_getInstance_0))
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_gameSpecificPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_sensorGameUpdateProcessor) (SingleSensorGameUpdateProcessor.jnew_0))
    (setf (slot-value this 'f_endGameInfo) (EndGameInfo.jnew_0))
    (setf (slot-value this 'f_startIntermissionInterface) (Intermission.jnew_0))
    (setf (slot-value this 'f_endLevelIntermissionInterface) (Intermission.jnew_0))
    (setf (slot-value this 'f_gameLayerManager) (AllBinaryGameLayerManager.jm_getNullInstance_0))
    (setf (slot-value this 'f_gameState) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_NO_GAME_STATE))
    
    
    (setf (slot-value this 'f_gameStateTimeHelper) (TimeDelayHelper.jnew_1 0))
    
    
    (setf (slot-value this 'f_realHighScoresPaintable) (HighScoresPaintable.jnew_0))
    (setf (slot-value this 'f_highScoresPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_localPlayerGameInputList) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_hashtable) (slot-value (JR.lexicalField this 'f_stdUtil) 'f_NULL_TABLE))
    
    (setf (slot-value this 'f_gameInitializationInterfaceFactoryInterface) (BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY))
    (setf (slot-value this 'f_touchButtonsPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_touchPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_cheatProcessor) (NoPlayerGameInput.jm_getInstance_0))
    (setf (slot-value this 'f_gameInputProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_endGameProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_realEndGameProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_startIntermissionProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_realStartIntermissionProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_endGamePaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_endGameStatePaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_nonBotPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_intermissionPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_startIntermissionPaintable) (NullInitUpdatePaintable.jm_getInstance_0))
    (setf (slot-value this 'f_mainStateProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_processGameProcessor) (Processor.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_mainMenuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_popupMenuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_menuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_menuForm) (ScrollSelectionForm.jm_getNullScrollSelectionForm_0))
    (setf (slot-value this 'f_formPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_openMenuPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_menuPaintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_currentTouchInputFactory) (NoButtonsTouchInputFactory.jm_getInstance_0))
    (setf (slot-value this 'f_colorFillPaintable) (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_BLACK) t))
    (setf (slot-value this 'f_baseGameStatistics) (GameStatisticsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_primaryPlayerQueue) (PrimaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_secondaryPlayerQueue) (SecondaryPlayerQueueFactory.jm_getInstance_0))
    (setf (slot-value this 'f_BUILD_GAME) "buildGame")
    (setf (slot-value this 'f_gameTypeFactory) (GameTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_screenCapture) (ScreenCaptureFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicMotionGesturesHandler) (BasicMotionGesturesHandler.jm_getInstance_0))
    (setf (slot-value this 'f_gameKeyEventHandler) (GameKeyEventHandler.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_progressPaintable) (ProgressCanvasFactory.jm_getLazyInstance_0))
    
    (setf (slot-value this 'f_gameCanvasStartListener) (NullDemoPaintable.jstatic_NULL_DEMO_PAINTABLE))
    (setf (slot-value this 'f_rawGameInputProcessor) (GameCanvasInputProcessor.jnew_1 this))
    (setf (slot-value this 'f_rawInputProcessor) (FormInputProcessor.jnew_1 this))
    (setf (slot-value this 'f_inputProcessor) (jm_getRawGameInputProcessor_0 this))
    (setf (slot-value this 'f_YIELD_SLEEP) 100) nil)
        (setf (JR.lexicalField this 'f_highScoresHelper) (jm_createHighScoresHelper_0 l_highScoresFactoryInterface))
        (setf (JR.lexicalField this 'f_gameInitializationInterfaceFactoryInterface) l_gameInitializationInterfaceFactoryInterface)
        (jm_init_2 this l_gameLayerManager l_buffered)
        (setf (JR.lexicalField this 'f_highScoresFactoryInterface) l_highScoresFactoryInterface)
        (if (or (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (JR.lexicalField this 'f_gameTypeFactory) 'f_BOT)) (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (JR.lexicalField this 'f_gameTypeFactory) 'f_NONE)))
            (progn
            (setf (JR.lexicalField this 'f_gameBehavior) (DemoGameBehavior.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_menuBehavior) (BaseMenuBehavior.jm_getInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_gameBehavior) (BaseGameBehavior.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_menuBehavior) (jm_getInGameMenuBehavior_0 this))))
        (jm_initPopupMenu_0 this)
        (jm_initMenu_0 this)
        (jm_initSpecialPaint_0 this)
        (jm_addListenerInterface_1 (DisplayChangeEventHandler.jm_getInstance_0) this)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this AllBinaryGameCanvas) l_graphics)
  (let (l_font l_popupMenuRectangle l_basicPopupMenuPaintable l_popupMenuInputProcessor)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_font (jm_getFont_0 l_graphics))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_FD_WIDTH)) (MyFontProcessor.jm_defaultCharWidth_1 l_font)) (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_FD_HEIGHT)) (jm_getHeight_0 l_font))) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_UPDATE_MEASUREMENT))
            (setf (JR.lexicalField this 'f_fontHeightP) (jm_getHeight_0 l_font))
            (jm_updateMeasurement_1 (JR.lexicalField this 'f_myFormUtil) l_graphics)
            (setf l_popupMenuRectangle (jm_getPopupMenuRectangle_0 (JR.lexicalField this 'f_myFormUtil)))
            (setf l_basicPopupMenuPaintable (jm_getOpenMenuPaintable_0 this))
            (jm_init_1 l_basicPopupMenuPaintable l_popupMenuRectangle)
            (if (not (eq (jm_getPopupMenuInputProcessor_0 this) (NoMenuInputProcessor.jm_getInstance_0)))
                (progn
                (setf l_popupMenuInputProcessor (jm_getPopupMenuInputProcessor_0 this))
                (jm_init_1 l_popupMenuInputProcessor l_popupMenuRectangle)))
            (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getInGameMenuBehavior_0) (cl-defgeneric jm_getInGameMenuBehavior_0 (this)))
(cl-defmethod jm_getInGameMenuBehavior_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InGameMenuBehavior.jm_getInstance_0)))))

    
(unless (fboundp 'jm_setCurrentThread_0) (cl-defgeneric jm_setCurrentThread_0 (this)))
(cl-defmethod jm_setCurrentThread_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (JR.superCall (quote RunnableCanvas) (function jm_setCurrentThreadFake_0) this))
            (progn
            (JR.superCall (quote RunnableCanvas) (function jm_setCurrentThread_0) this))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this AllBinaryGameCanvas) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this AllBinaryGameCanvas) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (jm_toString_0 (DisplayInfoSingleton.jm_getInstance_0)))) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_UPDATE_MEASUREMENT))
            (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
            (jm_onDisplayChangeEvent_2 (JR.lexicalField this 'f_menuBehavior) this l_displayChangeEvent)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateMenuFromEvent_1) (cl-defgeneric jm_updateMenuFromEvent_1 (this p1)))
(cl-defmethod jm_updateMenuFromEvent_1 ((this AllBinaryGameCanvas) l_displayChangeEvent)
  (let (l_formType l_rectangle)
    (cl-block jreturn
        (setf l_formType (jm_getFormType_0 (FormTypeFactory.jm_getInstance_0)))
        (setf l_rectangle (jm_createFormRectangle_0 (JR.lexicalField this 'f_formUtil)))
        (jm_init_2 (JR.lexicalField this 'f_menuForm) l_rectangle l_formType)
        (if (not (eq (JR.lexicalField this 'f_currentTouchInputFactory) (NoButtonsTouchInputFactory.jm_getInstance_0)))
            (progn
            (jm_toggle_2 (JR.lexicalField this 'f_touchButtonFactory) (jm_isPaused_0 this) (jm_getList_0 (JR.lexicalField this 'f_currentTouchInputFactory)))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_processSleep_0) (cl-defgeneric jm_processSleep_0 (this)))
(cl-defmethod jm_processSleep_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RunnableCanvas) (function jm_processSleep_0) this)
        (if (AllBinaryMediaManager.jm_update_0)
            (progn
            (if (not (jm_process_0 (JR.lexicalField this 'f_primaryPlayerQueue)))
                (progn
                (jm_process_0 (JR.lexicalField this 'f_secondaryPlayerQueue))))))
        (if (/= (jm_processInputList_0 (JR.lexicalField this 'f_menuInputProcessor)) (JR.i32 (- 1)))
            (progn
            (jm_process_0 (JR.lexicalField this 'f_runnableCanvasRefreshHelper)))))))

    
(unless (fboundp 'jm_initPopupMenu_0) (cl-defgeneric jm_initPopupMenu_0 (this)))
(cl-defmethod jm_initPopupMenu_0 ((this AllBinaryGameCanvas))
  (let (l_features l_popupMenuRectangle)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_popupMenuInputProcessor) (NoMenuInputProcessor.jm_getInstance_0))
            (progn
            (setf l_features (Features.jm_getInstance_0))
            (setf l_popupMenuRectangle (jm_getPopupMenuRectangle_0 (JR.lexicalField this 'f_myFormUtil)))
            (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_TOUCH_ENABLED))
                (progn
                (jm_setOpenMenuPaintable_1 this (BasicPopupMenuPaintable.jnew_3 l_popupMenuRectangle (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
                (jm_setPopupMenuInputProcessor_1 this (PopupMenuInputProcessor.jnew_4 (BasicArrayListD.jnew_0) (JR.i32 (- 1)) this l_popupMenuRectangle)))))
            (progn
            nil)))))

    
(unless (fboundp 'jm_initMenu_0) (cl-defgeneric jm_initMenu_0 (this)))
(cl-defmethod jm_initMenu_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_initMenu_1 (JR.lexicalField this 'f_menuBehavior) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "initMenu" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_initMenu2_0) (cl-defgeneric jm_initMenu2_0 (this)))
(cl-defmethod jm_initMenu2_0 ((this AllBinaryGameCanvas))
  (let (l_formType l_gameLimitedCommandTextItemArrayFactory l_commandTextItemArrayFactory l_items l_rectangle l_scrollSelectionForm l_features)
    (cl-block jreturn
        (jm_closeMenu_0 this)
        (setf l_formType (jm_getFormType_0 (FormTypeFactory.jm_getInstance_0)))
        (setf l_gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.jm_getInstance_0))
        (setf l_commandTextItemArrayFactory (jm_getCommandTextItemArrayFactory_0 l_gameLimitedCommandTextItemArrayFactory))
        (setf l_items (jm_getInstance_3 l_commandTextItemArrayFactory (jm_getCommandStack_0 this) (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
        (setf l_rectangle (jm_createFormRectangle_0 (JR.lexicalField this 'f_formUtil)))
        (jm_setMenuForm_1 this (CommandCurrentSelectionFormFactory.jm_getInstance_8 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) l_items l_rectangle l_formType 25 nil (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
        (setf l_scrollSelectionForm (jm_getMenuForm_0 this))
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_TOUCH_ENABLED))
            (progn
            (setf (JR.lexicalField this 'f_mainMenuInputProcessor) (PopupCommandFormInputProcessor.jnew_5 (BasicArrayListD.jnew_0) (JR.i32 (- 1)) this l_scrollSelectionForm (jm_getPopupMenuInputProcessor_0 this))))
            (progn
            nil))
        (jm_setMenuInputProcessor_1 this (jm_getPopupMenuInputProcessor_0 this))
        (if (not (eq l_scrollSelectionForm (ScrollSelectionFormNoneFactory.jm_getInstance_0)))
            (progn
            (jm_setFormPaintable_1 this (FormPaintable.jnew_1 l_scrollSelectionForm)))
            (progn
            nil))
        (jm_closeMenu_0 this))))

    
(unless (fboundp 'jm_updateMenu_0) (cl-defgeneric jm_updateMenu_0 (this)))
(cl-defmethod jm_updateMenu_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_updateMenu_1 (JR.lexicalField this 'f_menuBehavior) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "initMenu" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateMenu2_0) (cl-defgeneric jm_updateMenu2_0 (this)))
(cl-defmethod jm_updateMenu2_0 ((this AllBinaryGameCanvas))
  (let (l_scrollSelectionForm l_gameLimitedCommandTextItemArrayFactory l_commandTextItemArrayFactory l_items l_size l_index l_formType l_rectangle)
    (cl-block jreturn
        (setf l_scrollSelectionForm (jm_getMenuForm_0 this))
        (jm_deleteAll_0 l_scrollSelectionForm)
        (setf l_gameLimitedCommandTextItemArrayFactory (GameLimitedCommandTextItemArrayFactory.jm_getInstance_0))
        (setf l_commandTextItemArrayFactory (jm_getCommandTextItemArrayFactory_0 l_gameLimitedCommandTextItemArrayFactory))
        (setf l_items (jm_getInstance_3 l_commandTextItemArrayFactory (jm_getCommandStack_0 this) (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
        (setf l_size (length l_items))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 l_scrollSelectionForm (aref l_items l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_formType (jm_getFormType_0 (FormTypeFactory.jm_getInstance_0)))
        (setf l_rectangle (jm_createFormRectangle_0 (JR.lexicalField this 'f_formUtil)))
        (jm_init_2 l_scrollSelectionForm l_rectangle l_formType))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_pause_1 (JR.lexicalField this 'f_gameBehavior) this)
        (jm_closeMenu_0 this)
        (JR.superCall (quote RunnableCanvas) (function jm_pause_0) this)
        (jm_toggle_2 (JR.lexicalField this 'f_touchButtonFactory) (jm_isPaused_0 this) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (jm_gc_0 (JR.lexicalField this 'f_tsUtil)))))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_UNPAUSE))
        (jm_closeMenu_0 this)
        (jm_gc_0 (JR.lexicalField this 'f_tsUtil))
        (JR.superCall (quote RunnableCanvas) (function jm_unPause_0) this)
        (jm_toggle_2 (JR.lexicalField this 'f_touchButtonFactory) (jm_isPaused_0 this) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (jm_unPause_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_isPausable_0) (cl-defgeneric jm_isPausable_0 (this)))
(cl-defmethod jm_isPausable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (if (eq (jm_getUsedRunnable_0 (CurrentDisplayableFactory.jm_getInstance_0)) (NullWaitGameRunnable.jm_getInstance_0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_popupMenu_0) (cl-defgeneric jm_popupMenu_0 (this)))
(cl-defmethod jm_popupMenu_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_popupMenu_1 (JR.lexicalField this 'f_menuBehavior) this))))

    
(unless (fboundp 'jm_popupMenu2_0) (cl-defgeneric jm_popupMenu2_0 (this)))
(cl-defmethod jm_popupMenu2_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_primaryPlayerQueue) (SelectSound.jm_getInstance_0))
        (jm_setMenuPaintable_1 this (jm_getFormPaintable_0 this))
        (jm_setMenuInputProcessor_1 this (JR.lexicalField this 'f_mainMenuInputProcessor))
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_basicMotionGesturesHandler) (JR.lexicalField this 'f_mainMenuInputProcessor))
        (jm_addListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_mainMenuInputProcessor)))))

    
(unless (fboundp 'jm_toggleMenu_0) (cl-defgeneric jm_toggleMenu_0 (this)))
(cl-defmethod jm_toggleMenu_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_TOGGLE_MENU))
        (if (eq (jm_getMenuPaintable_0 this) (jm_getOpenMenuPaintable_0 this))
            (progn
            (jm_pause_0 this)
            (jm_updateMenu_0 this)
            (jm_popupMenu_0 this))
            (if (eq (jm_getMenuPaintable_0 this) (jm_getFormPaintable_0 this))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_primaryPlayerQueue) (SelectSound.jm_getInstance_0))
            (jm_unPause_0 this)))))))

    
(unless (fboundp 'jm_closeMenu_0) (cl-defgeneric jm_closeMenu_0 (this)))
(cl-defmethod jm_closeMenu_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_closeMenu_1 (JR.lexicalField this 'f_menuBehavior) this))))

    
(unless (fboundp 'jm_closeMenu2_0) (cl-defgeneric jm_closeMenu2_0 (this)))
(cl-defmethod jm_closeMenu2_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setMenuPaintable_1 this (jm_getOpenMenuPaintable_0 this))
        (jm_removeListener_1 (JR.lexicalField this 'f_basicMotionGesturesHandler) (JR.lexicalField this 'f_mainMenuInputProcessor))
        (jm_removeListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_mainMenuInputProcessor))
        (jm_setMenuInputProcessor_1 this (jm_getPopupMenuInputProcessor_0 this)))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_addListenerInterface_1 (JR.lexicalField this 'f_basicMotionGesturesHandler) (JR.lexicalField this 'f_menuInputProcessor))
        (jm_addListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_menuInputProcessor)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_removeListener_1 (JR.lexicalField this 'f_basicMotionGesturesHandler) (JR.lexicalField this 'f_menuInputProcessor))
        (jm_removeListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_menuInputProcessor))
        (jm_clear_0 (JR.lexicalField this 'f_primaryPlayerQueue))
        (jm_clear_0 (JR.lexicalField this 'f_secondaryPlayerQueue)))))

    
(unless (fboundp 'jm_processorInit_0) (cl-defgeneric jm_processorInit_0 (this)))
(cl-defmethod jm_processorInit_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setMainStateProcessor_1 this (Processor.jm_getInstance_0))
        (jm_setProcessGameProcessorInit_0 this))))

    
(unless (fboundp 'jm_setProcessGameProcessorInit_0) (cl-defgeneric jm_setProcessGameProcessorInit_0 (this)))
(cl-defmethod jm_setProcessGameProcessorInit_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setProcessGameProcessor_1 this (GameProcessor.jnew_1 this)))))

    
(unless (fboundp 'jm_initSpecialPaint_0) (cl-defgeneric jm_initSpecialPaint_0 (this)))
(cl-defmethod jm_initSpecialPaint_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_initSpecialPaint_1 (JR.lexicalField this 'f_menuBehavior) this))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this AllBinaryGameCanvas) l_gameLayerManager l_buffered)
  (let (l_BUFF_MESSAGE l_features)
    (cl-block jreturn
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_gameStateTimeHelper))
        (jm_setHighScoreSubmitted_1 this nil)
        (jm_setLayerManager_1 this l_gameLayerManager)
        (if (not l_buffered)
            (progn
            (setf l_BUFF_MESSAGE "XXX Not Buffering Causes Concurrency Issues XXX")
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_BUFF_MESSAGE this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR)))
            (progn
            (JR.throw (JR.newException "Exception" "Buffering is disabled"))))
        (jm_setGameInputProcessor_1 this (Processor.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_CHEATING))
            (progn
            (setf (JR.lexicalField this 'f_isCheating) t)
            (setf (JR.lexicalField this 'f_cheatProcessor) (CheatGameInputProcessor.jnew_1 this))
            (jm_addListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_cheatProcessor)))
            (progn
            (setf (JR.lexicalField this 'f_isCheating) nil)
            (setf (JR.lexicalField this 'f_cheatProcessor) (NoPlayerGameInput.jm_getInstance_0))))
        (setf (JR.lexicalField this 'f_realEndGameProcessor) (EndGameProcessor.jnew_1 this))
        (jm_setEndGameProcessor_1 this (Processor.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_realStartIntermissionProcessor) (StartIntermissionProcessor.jnew_1 this))
        (setf (JR.lexicalField this 'f_startIntermissionProcessor) (Processor.jm_getInstance_0))
        (jm_setEndGameStatePaintable_1 this (EndGamePaintable.jnew_1 this))
        (jm_setEndGamePaintable_1 this (NullPaintable.jm_getInstance_0))
        (jm_setIntermissionPaintable_1 this (NullPaintable.jm_getInstance_0))
        (jm_setListener_1 (jm_getStartIntermissionInterface_0 this) this))))

    
(unless (fboundp 'jm_notifyIntermission_1) (cl-defgeneric jm_notifyIntermission_1 (this p1)))
(cl-defmethod jm_notifyIntermission_1 ((this AllBinaryGameCanvas) l_enable)
  (let ()
    (cl-block jreturn
        (if l_enable
            (progn
            (setf (JR.lexicalField this 'f_startIntermissionProcessor) (JR.lexicalField this 'f_realStartIntermissionProcessor)))
            (progn
            (setf (JR.lexicalField this 'f_startIntermissionProcessor) (Processor.jm_getInstance_0))))
        (if l_enable
            (progn
            (jm_setIntermissionPaintable_1 this (jm_getStartIntermissionPaintable_0 this)))
            (progn
            (jm_setIntermissionPaintable_1 this (NullPaintable.jm_getInstance_0)))))))

    
(unless (fboundp 'jm_mediaInit_0) (cl-defgeneric jm_mediaInit_0 (this)))
(cl-defmethod jm_mediaInit_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_initConfigurable_1) (cl-defgeneric jm_initConfigurable_1 (this p1)))
(cl-defmethod jm_initConfigurable_1 ((this AllBinaryGameCanvas) l_abeClientInformation)
  (let (l_progressCanvas l_gameFeatureFactory l_changedGameFeatureListener l_features l_sensorFeatureFactory l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_addNormalPortion_2 l_progressCanvas 50 "Setting Configurables")
        (jm_initGame_3 (GameInitializationUtil.jm_getInstance_0) l_abeClientInformation this (JR.lexicalField this 'f_gameInitializationInterfaceFactoryInterface))
        (setf l_gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (setf l_changedGameFeatureListener (ChangedGameFeatureListener.jm_getInstance_0))
        (if (jm_isChangedFeature_1 l_changedGameFeatureListener (slot-value l_gameFeatureFactory 'f_SOUND))
            (progn
            (setf l_features (Features.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) "Sound Changing To: ") (jm_isFeature_1 l_features (slot-value l_gameFeatureFactory 'f_SOUND)))) this "initConfigurable")
            (jm_mediaInit_0 this)
            (jm_remove_1 l_changedGameFeatureListener (slot-value l_gameFeatureFactory 'f_SOUND))))
        (setf l_sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
        (if (or (or (jm_isChangedFeature_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_ORIENTATION_SENSORS)) (jm_isChangedFeature_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_NO_ORIENTATION))) (jm_isChangedFeature_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_SIMULATED_ORIENTATION_SENSORS)))
            (progn
            (jm_remove_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_NO_ORIENTATION))
            (jm_remove_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_ORIENTATION_SENSORS))
            (jm_remove_1 l_changedGameFeatureListener (slot-value l_sensorFeatureFactory 'f_SIMULATED_ORIENTATION_SENSORS))))
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (jm_loadResourceLoadingLevel_1 this (slot-value l_resourceLoadingLevelFactory 'f_LOAD_GAME)))))

    
(unless (fboundp 'jm_initApp_1) (cl-defgeneric jm_initApp_1 (this p1)))
(cl-defmethod jm_initApp_1 ((this AllBinaryGameCanvas) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_initConfigurable_1 this l_abeClientInformation)
        (jm_processorInit_0 this)
        (jm_process_1 (JR.lexicalField this 'f_sensorGameUpdateProcessor) (JR.lexicalField this 'f_gameLayerManager))
        (jm_sendNotifications_1 (JR.lexicalField this 'f_sensorGameUpdateProcessor) (JR.lexicalField this 'f_gameLayerManager))
        (jm_initTouch_0 this))))

    
(unless (fboundp 'jm_initTouch_0) (cl-defgeneric jm_initTouch_0 (this)))
(cl-defmethod jm_initTouch_0 ((this AllBinaryGameCanvas))
  (let (l_gameInitializedEvent l_resourceLoadingLevelFactory)
    (cl-block jreturn
        (setf l_gameInitializedEvent (slot-value (GameInitializationUtil.jm_getInstance_0) 'f_EVENT))
        (setf l_resourceLoadingLevelFactory (ResourceLoadingLevelFactory.jm_getInstance_0))
        (jm_setResourceLoadingLevel_1 l_gameInitializedEvent (slot-value l_resourceLoadingLevelFactory 'f_LOAD_TOUCH))
        (jm_fireEvent_1 (GameInitializedEventHandler.jm_getInstance_0) l_gameInitializedEvent)
        (jm_defaultList_0 (JR.lexicalField this 'f_touchButtonFactory))
        (jm_updateTouch_0 this)
        (jm_postInitTouch_0 this))))

    
(unless (fboundp 'jm_updateCurrentTouchInputFactory_1) (cl-defgeneric jm_updateCurrentTouchInputFactory_1 (this p1)))
(cl-defmethod jm_updateCurrentTouchInputFactory_1 ((this AllBinaryGameCanvas) l_nextTouchInput)
  (let ()
    (cl-block jreturn
        (if (not (eq l_nextTouchInput (JR.lexicalField this 'f_currentTouchInputFactory)))
            (progn
            (setf (JR.lexicalField this 'f_currentTouchInputFactory) l_nextTouchInput)
            (PreLogUtil.jm_put_3 (jm_toString_0 (JR.lexicalField this 'f_currentTouchInputFactory)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY))
            (jm_toggle_2 (JR.lexicalField this 'f_touchButtonFactory) (jm_isPaused_0 this) (jm_getList_0 (JR.lexicalField this 'f_currentTouchInputFactory))))))))

    
(unless (fboundp 'jm_updateTouch_0) (cl-defgeneric jm_updateTouch_0 (this)))
(cl-defmethod jm_updateTouch_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_updateTouch_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_updateTouch2_0) (cl-defgeneric jm_updateTouch2_0 (this)))
(cl-defmethod jm_updateTouch2_0 ((this AllBinaryGameCanvas))
  (let (l_features)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (progn
            (if (= (JR.i32 (- (jm_getCurrentLevel_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (jm_getStartLevel_0 this))) 1)
                (progn
                (jm_setTouchPaintableP_1 this (NullPaintable.jm_getInstance_0)))))))))

    
(unless (fboundp 'jm_postInitTouch_0) (cl-defgeneric jm_postInitTouch_0 (this)))
(cl-defmethod jm_postInitTouch_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setTouchButtonsPaintable_1 this (TouchButtonsPaintableFactory.jm_getInstance_1 (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
        (jm_updateScreenButtonPaintable_0 this))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this AllBinaryGameCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommands_0 this)
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_addCommands_0) (cl-defgeneric jm_addCommands_0 (this)))
(cl-defmethod jm_addCommands_0 ((this AllBinaryGameCanvas))
  (let (l_gameCommandsFactory l_myCommandsFactory l_isOverScan)
    (cl-block jreturn
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (setf l_myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
        (if (not (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (progn
            (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_START_TRACE))))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_RESTART_COMMAND))
        (jm_addCommand_1 this (slot-value l_myCommandsFactory 'f_PAUSE_COMMAND))
        (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_QUIT_COMMAND))
        (setf l_isOverScan (jm_isOverScan_0 (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0))))
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            nil)
            (if (SWTUtil.jstatic_isSWT)
            (progn
            nil)
            (if (not l_isOverScan)
            (progn
            (if (and (jm_isTouch_0 (TouchScreenFactory.jm_getInstance_0)) (jm_isAny_0 (InGameFeatures.jnew_0)))
                (progn
                (jm_addCommand_1 this (InGameOptionsForm.jstatic_DISPLAY))))
            (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_SAVE))
            (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_DISPLAY_LOAD_FORM)))))))))

    
(unless (fboundp 'jm_itemStateChanged_1) (cl-defgeneric jm_itemStateChanged_1 (this p1)))
(cl-defmethod jm_itemStateChanged_1 ((this AllBinaryGameCanvas) l_item)
  (let (l_itemLabel l_gameFeatureUtil)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_itemLabel (jm_getLabel_0 l_item))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonLabels) 'f_ITEM_LABEL)) l_itemLabel)) this "itemStateChanged")
            (if (JR.instanceOf l_item 'ChoiceGroup)
                (progn
                (setf l_gameFeatureUtil (GameFeatureUtil.jm_getInstance_0))
                (if (jm_isExclusive_1 l_gameFeatureUtil l_itemLabel)
                    (progn
                    (jm_updateExclusiveForChoiceGroup_1 l_gameFeatureUtil l_item))
                    (progn
                    (jm_updateMultiple_1 l_gameFeatureUtil l_item)))))
            (jm_process_1 (JR.lexicalField this 'f_sensorGameUpdateProcessor) (JR.lexicalField this 'f_gameLayerManager))
            (jm_updateTouch_0 this)
            (jm_updateScreenButtonPaintable_0 this)
            (jm_sendNotifications_1 (JR.lexicalField this 'f_sensorGameUpdateProcessor) (JR.lexicalField this 'f_gameLayerManager))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "itemStateChanged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateScreenButtonPaintable_0) (cl-defgeneric jm_updateScreenButtonPaintable_0 (this)))
(cl-defmethod jm_updateScreenButtonPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_updateScreenButtonPaintable_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_updateScreenButtonPaintable2_0) (cl-defgeneric jm_updateScreenButtonPaintable2_0 (this)))
(cl-defmethod jm_updateScreenButtonPaintable2_0 ((this AllBinaryGameCanvas))
  (let (l_features)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_AUTO_HIDE_SHOW_SCREEN_BUTTONS))
            (progn
            (jm_setTouchPaintableP_1 this (jm_getTouchButtonsPaintable_0 this))
            (jm_setStartLevel_1 this (jm_getCurrentLevel_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)))))
            (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_SHOW_SCREEN_BUTTONS))
            (progn
            (jm_setTouchPaintableP_1 this (jm_getTouchButtonsPaintable_0 this)))
            (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_touchFeatureFactory) 'f_HIDE_SCREEN_BUTTONS))
            (progn
            (jm_setTouchPaintableP_1 this (NullPaintable.jm_getInstance_0)))
            (progn
            (jm_setTouchPaintableP_1 this (NullPaintable.jm_getInstance_0)))))))))

    
(unless (fboundp 'jm_getLayerManager_0) (cl-defgeneric jm_getLayerManager_0 (this)))
(cl-defmethod jm_getLayerManager_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameLayerManager)))))

    
(unless (fboundp 'jm_setLayerManager_1) (cl-defgeneric jm_setLayerManager_1 (this p1)))
(cl-defmethod jm_setLayerManager_1 ((this AllBinaryGameCanvas) l_layerManager)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameLayerManager) l_layerManager))))

    
(unless (fboundp 'jm_isGameOver_0) (cl-defgeneric jm_isGameOver_0 (this)))
(cl-defmethod jm_isGameOver_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameOver)))))

    
(unless (fboundp 'jm_setGameOver_1) (cl-defgeneric jm_setGameOver_1 (this p1)))
(cl-defmethod jm_setGameOver_1 ((this AllBinaryGameCanvas) l_gameOver)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameOver) l_gameOver))))

    
(unless (fboundp 'jm_processGameOver_0) (cl-defgeneric jm_processGameOver_0 (this)))
(cl-defmethod jm_processGameOver_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_SET_GAME_OVER))
        (jm_setGameOver_1 this t)
        (jm_removePauseCommand_0 this)
        (jm_setGameState_1 this (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_END_RESULT_GAME_STATE))
        (jm_setEndGamePaintable_1 this (jm_getEndGameStatePaintable_0 this)))))

    
(unless (fboundp 'jm_isHighScoreSubmitted_0) (cl-defgeneric jm_isHighScoreSubmitted_0 (this)))
(cl-defmethod jm_isHighScoreSubmitted_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoreSubmitted)))))

    
(unless (fboundp 'jm_setHighScoreSubmitted_1) (cl-defgeneric jm_setHighScoreSubmitted_1 (this p1)))
(cl-defmethod jm_setHighScoreSubmitted_1 ((this AllBinaryGameCanvas) l_highScoreSubmitted)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoreSubmitted) l_highScoreSubmitted)
        (if l_highScoreSubmitted
            (progn
            (jm_setSelectedHighScores_1 (JR.lexicalField this 'f_highScoresHelper) (NullHighScoresSingletonFactory.jm_getInstance_0))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) "isHighScoreSubmitted: ") l_highScoreSubmitted)) this "setHighScoreSubmitted"))))

    
(unless (fboundp 'jm_getGameState_0) (cl-defgeneric jm_getGameState_0 (this)))
(cl-defmethod jm_getGameState_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameState)))))

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this AllBinaryGameCanvas) l_gameState)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameStrings) 'f_GAME_STATE)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_gameState))) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_SET_GAME_STATE))
        (setf (JR.lexicalField this 'f_gameState) l_gameState)
        (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_gameStateTimeHelper))
        (jm_updateEndGameProcessor_0 this)
        (jm_updateGameKeyEventProcessor_0 this)
        (jm_setGameState_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_updateGameState_0) (cl-defgeneric jm_updateGameState_0 (this)))
(cl-defmethod jm_updateGameState_0 ((this AllBinaryGameCanvas))
  (let (l_gameAdState)
    (cl-block jreturn
        (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
        (jm_processAdState_2 l_gameAdState (JR.lexicalField this 'f_gameState) (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))
        (if (not (eq (JR.lexicalField this 'f_gameState) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))
            (progn
            (jm_processPageAdState_0 l_gameAdState))))))

    
(unless (fboundp 'jm_updateGameKeyEventProcessor_0) (cl-defgeneric jm_updateGameKeyEventProcessor_0 (this)))
(cl-defmethod jm_updateGameKeyEventProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (if (or (not (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))) (JR.lexicalField this 'f_isCheating))
            (progn
            nil)
            (progn
            nil)))))

    
(unless (fboundp 'jm_removeAllGameKeyInputListenersOnBuild_0) (cl-defgeneric jm_removeAllGameKeyInputListenersOnBuild_0 (this)))
(cl-defmethod jm_removeAllGameKeyInputListenersOnBuild_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_removeAllGameKeyInputListeners_0 this))))

    
(unless (fboundp 'jm_removeAllGameKeyInputListeners_0) (cl-defgeneric jm_removeAllGameKeyInputListeners_0 (this)))
(cl-defmethod jm_removeAllGameKeyInputListeners_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_removeAllGameKeyInputListeners_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_removeAllGameKeyInputListeners2_0) (cl-defgeneric jm_removeAllGameKeyInputListeners2_0 (this)))
(cl-defmethod jm_removeAllGameKeyInputListeners2_0 ((this AllBinaryGameCanvas))
  (let (l_playerGameInput l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Remove PlayerInput Listeners" this "removeAllGameKeyInputListeners")
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_localPlayerGameInputList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_playerGameInput (jm_get_1 (JR.lexicalField this 'f_localPlayerGameInputList) l_index))
            (jm_removeKeyInputListener_1 this l_playerGameInput)
            (jm_removeNonAIInputGameKeyEvents_0 l_playerGameInput))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_removeKeyInputListener_1) (cl-defgeneric jm_removeKeyInputListener_1 (this p1)))
(cl-defmethod jm_removeKeyInputListener_1 ((this AllBinaryGameCanvas) l_playerGameInput)
  (let ()
    (cl-block jreturn
        (jm_removeListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) l_playerGameInput))))

    
(unless (fboundp 'jm_updateEndGameProcessor_0) (cl-defgeneric jm_updateEndGameProcessor_0 (this)))
(cl-defmethod jm_updateEndGameProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_updateEndGameProcessor_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_updateEndGameProcessor2_0) (cl-defgeneric jm_updateEndGameProcessor2_0 (this)))
(cl-defmethod jm_updateEndGameProcessor2_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (if (or (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_END_RESULT_GAME_STATE)) (eq (jm_getGameState_0 this) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_HIGH_SCORE_GAME_STATE)))
            (progn
            (jm_setEndGameProcessor_1 this (JR.lexicalField this 'f_realEndGameProcessor)))
            (progn
            (jm_setEndGameProcessor_1 this (Processor.jm_getInstance_0)))))))

    
(unless (fboundp 'jm_buildGameInit_1) (cl-defgeneric jm_buildGameInit_1 (this p1)))
(cl-defmethod jm_buildGameInit_1 ((this AllBinaryGameCanvas) l_isPortion)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_cleanupGame_0) (cl-defgeneric jm_cleanupGame_0 (this)))
(cl-defmethod jm_cleanupGame_0 ((this AllBinaryGameCanvas))
  (let (l_progressCanvas)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLEANUP))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_addNormalPortion_2 l_progressCanvas 10 "Cleaning Up")
        (jm_clear_0 (JR.lexicalField this 'f_primaryPlayerQueue))
        (jm_clear_0 (JR.lexicalField this 'f_secondaryPlayerQueue))
        (jm_clear_0 (GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_loadResourceLoadingLevel_1) (cl-defgeneric jm_loadResourceLoadingLevel_1 (this p1)))
(cl-defmethod jm_loadResourceLoadingLevel_1 ((this AllBinaryGameCanvas) l_resourceLoadingLevel)
  (let (l_gameInitializedEvent)
    (cl-block jreturn
        (setf l_gameInitializedEvent (slot-value (GameInitializationUtil.jm_getInstance_0) 'f_EVENT))
        (jm_setResourceLoadingLevel_1 l_gameInitializedEvent l_resourceLoadingLevel)
        (jm_fireEvent_1 (GameInitializedEventHandler.jm_getInstance_0) l_gameInitializedEvent))))

    
(unless (fboundp 'jm_loadResources_1) (cl-defgeneric jm_loadResources_1 (this p1)))
(cl-defmethod jm_loadResources_1 ((this AllBinaryGameCanvas) l_level)
  (let (l_gameInitializedEvent)
    (cl-block jreturn
        (setf l_gameInitializedEvent (slot-value (GameInitializationUtil.jm_getInstance_0) 'f_EVENT))
        (jm_setLevel_1 l_gameInitializedEvent l_level)
        (jm_fireEvent_1 (GameInitializedEventHandler.jm_getInstance_0) l_gameInitializedEvent))))

    
(unless (fboundp 'jm_updateColor_0) (cl-defgeneric jm_updateColor_0 (this)))
(cl-defmethod jm_updateColor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildGame_1) (cl-defgeneric jm_buildGame_1 (this p1)))
(cl-defmethod jm_buildGame_1 ((this AllBinaryGameCanvas) l_portion)
  (let (l_progressCanvas l_features)
    (cl-block jreturn
        (jm_endRecording_0 (JR.lexicalField this 'f_screenCapture))
        (jm_startRecording_0 (JR.lexicalField this 'f_screenCapture))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (setf l_features (Features.jm_getInstance_0))
        (jm_addNormalPortion_2 l_progressCanvas l_portion "Generic Build")
        (jm_removeAllGameKeyInputListenersOnBuild_0 this)
        (jm_updateTouch_0 this)
        (jm_addNormalPortion_2 l_progressCanvas l_portion "High Scores")
        (jm_fetchHighScores_2 (JR.lexicalField this 'f_highScoresFactoryInterface) (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)) (JR.lexicalField this 'f_highScoresHelper))
        (jm_setHighScoresPaintable_1 this (NullPaintable.jm_getInstance_0))
        (jm_addNormalPortion_2 l_progressCanvas l_portion "Finishing.")
        (jm_update_2 (jm_getEndGameInfoP_0 this) (jm_getGameInfo_0 (jm_getLayerManager_0 this)) this)
        (setf (JR.lexicalField this 'f_isSingleKeyRepeatableProcessing) (jm_isFeature_1 l_features (slot-value (InputFeatureFactory.jm_getInstance_0) 'f_SINGLE_KEY_REPEAT_PRESS)))
        (jm_setGameOver_1 this nil)
        (jm_addNormalPortion_2 l_progressCanvas l_portion "Finishing..")
        (jm_updateColor_0 this)
        (jm_update_0 (jm_getStartIntermissionPaintable_0 this))
        (if (not (jm_isRunningInAnotherThread_0 this))
            (progn
            (cl-return-from jreturn)))
        (jm_addNormalPortion_2 l_progressCanvas l_portion "Finishing...")
        (if (or (jm_isMainCanvas_0 this) (not (jm_isInitialized_0 this)))
            (progn
            (if (jm_isFeature_1 l_features (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ONDEMAND))
                (progn
                (if (not (null (jm_getCustomCommandListener_0 this)))
                    (progn
                    (jm_end_0 l_progressCanvas))))
                (progn
                (jm_end_0 l_progressCanvas)))
            (jm_setInitialized_1 this t)))
        (if (eq (jm_getCustomCommandListener_0 this) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Show Game Paintable in DemoCanvas Thread" this (JR.lexicalField this 'f_BUILD_GAME))
            (jm_showGamePaintable_0 (JR.lexicalField this 'f_gameCanvasStartListener)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "No GameCanvasStartListener" this (JR.lexicalField this 'f_BUILD_GAME))))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_colorFillPaintable) (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)))
        (jm_buildGame_1 (JR.lexicalField this 'f_gameBehavior) this))))

    
(unless (fboundp 'jm_buildGame2_0) (cl-defgeneric jm_buildGame2_0 (this)))
(cl-defmethod jm_buildGame2_0 ((this AllBinaryGameCanvas))
  (let (l_playerGameInput l_index)
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ENABLE_PLAYER_GAME_INPUTS)) (jm_size_0 (JR.lexicalField this 'f_localPlayerGameInputList)))) this (JR.lexicalField this 'f_BUILD_GAME))
        (setf l_playerGameInput nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_localPlayerGameInputList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_playerGameInput (jm_get_1 (JR.lexicalField this 'f_localPlayerGameInputList) l_index))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ENABLE_PLAYER_GAME_INPUT)) (jm_toString_0 l_playerGameInput))) this (JR.lexicalField this 'f_BUILD_GAME))
            (jm_removeNonAIInputGameKeyEvents_0 l_playerGameInput)
            (jm_addKeyInputListener_1 this l_playerGameInput))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_addKeyInputListener_1) (cl-defgeneric jm_addKeyInputListener_1 (this p1)))
(cl-defmethod jm_addKeyInputListener_1 ((this AllBinaryGameCanvas) l_playerGameInput)
  (let ()
    (cl-block jreturn
        (jm_addListenerForPlayer_2 (GameKeyEventHandler.jm_getInstance_0) l_playerGameInput (jm_getPlayerInputId_0 l_playerGameInput)))))

    
(unless (fboundp 'jm_setGameCanvasStartListener_1) (cl-defgeneric jm_setGameCanvasStartListener_1 (this p1)))
(cl-defmethod jm_setGameCanvasStartListener_1 ((this AllBinaryGameCanvas) l_gameCanvasStartListener)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvasStartListener) l_gameCanvasStartListener))))

    
(unless (fboundp 'jm_loadState_0) (cl-defgeneric jm_loadState_0 (this)))
(cl-defmethod jm_loadState_0 ((this AllBinaryGameCanvas))
  (let (l_hashtable l_levelAsString l_level l_gameInfo)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOAD))
        (setf l_hashtable (jm_getLoadStateHashtable_0 this))
        (if (and (not (null l_hashtable)) (> (jm_size_0 l_hashtable) 0))
            (progn
            (setf l_levelAsString (jm_get_1 l_hashtable (GameInfo.jstatic_LEVEL_NAME)))
            (setf l_level (jm_intValue_0 l_levelAsString))
            (setf l_gameInfo (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)))
            (jm_setCurrentLevel_1 l_gameInfo l_level))))))

    
(unless (fboundp 'jm_getLoadStateHashtable_0) (cl-defgeneric jm_getLoadStateHashtable_0 (this)))
(cl-defmethod jm_getLoadStateHashtable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonLabels) 'f_START_LABEL)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (JR.lexicalField this 'f_hashtable)))) this "getLoadStateHashtable")
        (cl-return-from jreturn (JR.lexicalField this 'f_hashtable)))))

    
(unless (fboundp 'jm_setLoadStateHashtable_1) (cl-defgeneric jm_setLoadStateHashtable_1 (this p1)))
(cl-defmethod jm_setLoadStateHashtable_1 ((this AllBinaryGameCanvas) l_hashtable)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonLabels) 'f_START_LABEL)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_hashtable))) this "setLoadStateHashtable")
        (setf (JR.lexicalField this 'f_hashtable) l_hashtable))))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this AllBinaryGameCanvas))
  (let (l_hashtable l_level)
    (cl-block jreturn
        (setf l_hashtable (jm_createHashtable_0 (JR.lexicalField this 'f_stdUtil)))
        (setf l_level (jm_getCurrentLevel_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))))
        (jm_put_2 l_hashtable (JR.toString (GameInfo.jstatic_LEVEL_NAME)) (JR.str l_level))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "End: ") (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_hashtable))) this "getCurrentStateHashtable")
        (cl-return-from jreturn l_hashtable))))

    
(unless (fboundp 'jm_paintGameOver_1) (cl-defgeneric jm_paintGameOver_1 (this p1)))
(cl-defmethod jm_paintGameOver_1 ((this AllBinaryGameCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_draw_1) (cl-defgeneric jm_draw_1 (this p1)))
(cl-defmethod jm_draw_1 ((this AllBinaryGameCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)))
        (jm_paint_1 (JR.lexicalField this 'f_gameSpecificPaintable) l_graphics)))))

    
(unless (fboundp 'jm_clear_1) (cl-defgeneric jm_clear_1 (this p1)))
(cl-defmethod jm_clear_1 ((this AllBinaryGameCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AllBinaryGameCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_nextRefresh_0 (JR.lexicalField this 'f_baseGameStatistics))
        (jm_draw_1 this l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_menuPaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_progressPaintable) l_graphics)))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this AllBinaryGameCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_processEndLevelIntermissionGameState_0) (cl-defgeneric jm_processEndLevelIntermissionGameState_0 (this)))
(cl-defmethod jm_processEndLevelIntermissionGameState_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_nonBotPaint_1) (cl-defgeneric jm_nonBotPaint_1 (this p1)))
(cl-defmethod jm_nonBotPaint_1 ((this AllBinaryGameCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_endGamePaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_intermissionPaintable) l_graphics)
        (jm_paintIntermission_1 this l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_touchPaintable) l_graphics))))

    
(unless (fboundp 'jm_paintIntermission_1) (cl-defgeneric jm_paintIntermission_1 (this p1)))
(cl-defmethod jm_paintIntermission_1 ((this AllBinaryGameCanvas) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyPressed_1) (cl-defgeneric jm_keyPressed_1 (this p1)))
(cl-defmethod jm_keyPressed_1 ((this AllBinaryGameCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyReleased_1) (cl-defgeneric jm_keyReleased_1 (this p1)))
(cl-defmethod jm_keyReleased_1 ((this AllBinaryGameCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyRepeated_1) (cl-defgeneric jm_keyRepeated_1 (this p1)))
(cl-defmethod jm_keyRepeated_1 ((this AllBinaryGameCanvas) l_keyCode)
  (let ()
    (cl-block jreturn
        (jm_keyRepeatedByDevice_2 this l_keyCode 0))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this AllBinaryGameCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_keyPressedByDevice_2 (JR.lexicalField this 'f_inputProcessor) l_keyCode l_deviceId))))

    
(unless (fboundp 'jm_keyRepeatedByDevice_2) (cl-defgeneric jm_keyRepeatedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyRepeatedByDevice_2 ((this AllBinaryGameCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_isSingleKeyRepeatableProcessing)
            (progn
            (jm_keyPressedByDevice_2 (JR.lexicalField this 'f_inputProcessor) l_keyCode l_deviceId))))))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this AllBinaryGameCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn
        (jm_keyReleasedByDevice_3 (JR.lexicalField this 'f_inputProcessor) this l_keyCode l_deviceId))))

    
(unless (fboundp 'jm_handleRawKey_3) (cl-defgeneric jm_handleRawKey_3 (this p1 p2 p3)))
(cl-defmethod jm_handleRawKey_3 ((this AllBinaryGameCanvas) l_keyCode l_deviceId l_repeated)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_endProgress_1) (cl-defgeneric jm_endProgress_1 (this p1)))
(cl-defmethod jm_endProgress_1 ((this AllBinaryGameCanvas) l_isProgress)
  (let (l_portion l_myCommandsFactory l_progressCanvas)
    (cl-block jreturn
        (setf l_portion 30)
        (if (and l_isProgress (jm_isMainCanvas_0 this))
            (progn
            (setf l_myCommandsFactory (MyCommandsFactory.jm_getInstance_0))
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_start_0 l_progressCanvas)
            (jm_commandAction_2 (jm_getCustomCommandListener_0 this) (slot-value l_myCommandsFactory 'f_SET_DISPLAYABLE) l_progressCanvas)
            (setf l_portion 4)))
        (cl-return-from jreturn l_portion))))

    
(unless (fboundp 'jm_processPlayingGame_0) (cl-defgeneric jm_processPlayingGame_0 (this)))
(cl-defmethod jm_processPlayingGame_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_update_0 (JR.lexicalField this 'f_cheatProcessor))
        (jm_update_0 (jm_getInputSensor_0 (JR.lexicalField this 'f_sensorGameUpdateProcessor)))
        (jm_process_0 (JR.lexicalField this 'f_gameInputProcessor))
        (jm_process_0 (JR.lexicalField this 'f_gameLayerManager))
        (jm_process_0 (JR.lexicalField this 'f_startIntermissionProcessor)))))

    
(unless (fboundp 'jm_threadInit_0) (cl-defgeneric jm_threadInit_0 (this)))
(cl-defmethod jm_threadInit_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processGame_0) (cl-defgeneric jm_processGame_0 (this)))
(cl-defmethod jm_processGame_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RunnableCanvas) (function jm_process_0) this)
        (if (AllBinaryMediaManager.jm_update_0)
            (progn
            (if (not (jm_process_0 (JR.lexicalField this 'f_primaryPlayerQueue)))
                (progn
                (jm_process_0 (JR.lexicalField this 'f_secondaryPlayerQueue))))))
        (jm_process_0 (JR.lexicalField this 'f_mainStateProcessor))
        (jm_processInputList_0 (JR.lexicalField this 'f_menuInputProcessor))
        (jm_process_0 (JR.lexicalField this 'f_endGameProcessor))
        (jm_nextFrame_0 (JR.lexicalField this 'f_baseGameStatistics)))))

    
(unless (fboundp 'jm_notifyDonePainting_0) (cl-defgeneric jm_notifyDonePainting_0 (this)))
(cl-defmethod jm_notifyDonePainting_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.withMonitor (this)
            (jm_notifyObject_1 (JR.lexicalField this 'f_threadObjectUtil) this)))))

    
(unless (fboundp 'jm_shouldWait_0) (cl-defgeneric jm_shouldWait_0 (this)))
(cl-defmethod jm_shouldWait_0 ((this AllBinaryGameCanvas))
  (let (l_features l_openGLImageSpecificFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (AndroidUtil.jm_isAndroid_0)
            (progn
            nil)
            (if (jm_isFeature_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_2D))
            (progn
            nil)
            (progn
            (if (jm_isDefault_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL))
                (progn
                (setf l_openGLImageSpecificFactory (OpenGLImageSpecificFactory.jm_getInstance_0))
                (cl-block jbreak (while (slot-value l_openGLImageSpecificFactory 'f_updating)
                        (cl-block jcontinue
                    (Thread.jm_sleep_1 (JR.lexicalField this 'f_YIELD_SLEEP)))))))))))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this AllBinaryGameCanvas))
  (let (l_progressCanvas l_gameAdState)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
            (jm_addNormalPortion_2 l_progressCanvas 50 "Game Thread")
            (jm_setCurrentThread_0 this)
            (jm_setRunning_1 this t)
            (if (eq (jm_getCustomCommandListener_0 this) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER))
                (progn
                (Thread.jm_sleep_1 (JR.lexicalField this 'f_YIELD_SLEEP))))
            (jm_shouldWait_0 this)
            (jm_threadInit_0 this)
            (if (eq (jm_getCustomCommandListener_0 this) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER))
                (progn
                (Thread.jm_sleep_1 (JR.lexicalField this 'f_YIELD_SLEEP))))
            (jm_open_0 this)
            (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
            (jm_init_0 l_gameAdState)
            (jm_setGameIsReady_1 l_gameAdState t)
            (jm_run_1 (JR.lexicalField this 'f_gameBehavior) this)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_run2_0) (cl-defgeneric jm_run2_0 (this)))
(cl-defmethod jm_run2_0 ((this AllBinaryGameCanvas))
  (let (l_features l_currentDisplayableFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (if (or (jm_isDefault_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AS_GAME_THREAD)) (J2MEUtil.jm_isHTML_0))
            (progn
            (if (jm_isDefault_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AS_GAME_THREAD))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getName_0 (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AS_GAME_THREAD)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))))
            (if (J2MEUtil.jm_isHTML_0)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (GraphicsStrings.jm_getInstance_0) 'f_HTML) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))))
            (setf l_currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
            (jm_setRunnable_1 l_currentDisplayableFactory (JR.lexicalField this 'f_gameRunnable))
            (jm_setDisplayable_1 l_currentDisplayableFactory this)
            (jm_onResume_0 (OpenGLThreadUtil.jm_getInstance_0)))
            (if (jm_isDefault_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getName_0 (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_onResume_0 (OpenGLThreadUtil.jm_getInstance_0))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_run3_0 this))))
            (jm_end_0 this))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "this thread" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (cl-block jbreak (while (jm_isRunning_0 this)
                    (cl-block jcontinue
                (jm_run3_0 this))))
            (jm_end_0 this)))))))

    
(unless (fboundp 'jm_run3_0) (cl-defgeneric jm_run3_0 (this)))
(cl-defmethod jm_run3_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setStartTime_1 (JR.lexicalField this 'f_loopTimeHelper) (jm_setStartTime_0 (JR.lexicalField this 'f_gameTickTimeDelayHelper)))
        (jm_update_0 (JR.lexicalField this 'f_gameTickDisplayInfoSingleton))
        (jm_processGame_0 this)
        (jm_processLoopSleep_0 this))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this AllBinaryGameCanvas) l_running)
  (let (l_features l_currentDisplayableFactory)
    (cl-block jreturn
        (JR.superCall (quote RunnableCanvas) (function jm_setRunning_1) this l_running)
        (condition-case jcaught (progn
            (setf l_features (Features.jm_getInstance_0))
            (if l_running
                (progn
                nil)
                (progn
                (if (or (jm_isDefault_1 l_features (slot-value (JR.lexicalField this 'f_openGLFeatureFactory) 'f_OPENGL)) (SWTUtil.jstatic_isSWT))
                    (progn
                    (if (not (eq (jm_getGameType_0 (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager))) (slot-value (JR.lexicalField this 'f_gameTypeFactory) 'f_BOT)))
                        (progn
                        (setf l_currentDisplayableFactory (CurrentDisplayableFactory.jm_getInstance_0))
                        (jm_clearRunnable_0 l_currentDisplayableFactory)))
                    (jm_end_0 this)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (JR.lexicalField this 'f_SET_RUNNING) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_endRecording_0 (JR.lexicalField this 'f_screenCapture))
        (jm_add_1 (JR.lexicalField this 'f_baseGameStatistics) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_toString_0 (JR.lexicalField this 'f_baseGameStatistics))) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))))
        (jm_init_0 (JR.lexicalField this 'f_baseGameStatistics))
        (jm_removeListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) (JR.lexicalField this 'f_cheatProcessor))
        (jm_close_0 this)
        (jm_removeAllGameKeyInputListeners_0 this)
        (jm_endGameThread_0 this))))

    
(unless (fboundp 'jm_endGameThread_0) (cl-defgeneric jm_endGameThread_0 (this)))
(cl-defmethod jm_endGameThread_0 ((this AllBinaryGameCanvas))
  (let (l_gameAdState)
    (cl-block jreturn
        (jm_removeListener_1 (DisplayChangeEventHandler.jm_getInstance_0) this)
        (jm_clear_0 (GameLevelDisplayChangeEventListenersFactory.jm_getInstance_0))
        (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
        (jm_notPlayingAdState_0 l_gameAdState))))

    
(unless (fboundp 'jm_createHighScore_1) (cl-defgeneric jm_createHighScore_1 (this p1)))
(cl-defmethod jm_createHighScore_1 ((this AllBinaryGameCanvas) l_score)
  (let (l_gameInfo)
    (cl-block jreturn
        (setf l_gameInfo (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)))
        (cl-return-from jreturn (HighScore.jnew_4 0 "NONE" (GameInfo.jnew_5 (jm_getGameType_0 l_gameInfo) (jm_getGameMode_0 l_gameInfo) (slot-value (PlayerTypesFactory.jm_getInstance_0) 'f_PLAYER_TYPE_ONE) 0 0) l_score)))))

    
(unless (fboundp 'jm_setHighScore_5) (cl-defgeneric jm_setHighScore_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_setHighScore_5 ((this AllBinaryGameCanvas) l_abeClientInformation l_name l_score l_autoSubmit l_isLast)
  (let ()
    (cl-block jreturn
        (jm_setHighScore_6 (JR.lexicalField this 'f_gameBehavior) l_abeClientInformation this l_name l_score l_autoSubmit l_isLast))))

    
(unless (fboundp 'jm_setHighScore2_5) (cl-defgeneric jm_setHighScore2_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_setHighScore2_5 ((this AllBinaryGameCanvas) l_abeClientInformation l_name l_score l_autoSubmit l_isLast)
  (let (l_highScore l_textBox)
    (cl-block jreturn
        (setf l_highScore (jm_createHighScore_1 this l_score))
        (setf l_textBox (HighScoreTextBox.jnew_9 (JR.lexicalField this 'f_highScoresFactoryInterface) (JR.lexicalField this 'f_highScoresHelper) l_abeClientInformation (jm_getGameInfo_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getCustomCommandListener_0 this) l_name l_highScore (jm_getBackgroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager)) (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_gameLayerManager))))
        (if l_isLast
            (progn
            (jm_commandAction_2 (jm_getCustomCommandListener_0 this) (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_SET_MENU_DISPLAYABLE) l_textBox)))
        (if l_autoSubmit
            (progn
            (jm_runTask_1 (SecondaryThreadPool.jm_getInstance_0) (SaveHighScoreRunnable.jnew_2 l_isLast l_textBox)))))))

    
(unless (fboundp 'jm_getGameStateTimeHelper_0) (cl-defgeneric jm_getGameStateTimeHelper_0 (this)))
(cl-defmethod jm_getGameStateTimeHelper_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameStateTimeHelper)))))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this AllBinaryGameCanvas) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initialized) l_initialized))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryGameCanvas.jstatic_id)))))

    
(unless (fboundp 'jm_setProgressPaintable_1) (cl-defgeneric jm_setProgressPaintable_1 (this p1)))
(cl-defmethod jm_setProgressPaintable_1 ((this AllBinaryGameCanvas) l_paintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_progressPaintable) l_paintable))))

    
(unless (fboundp 'jm_getStartIntermissionInterface_0) (cl-defgeneric jm_getStartIntermissionInterface_0 (this)))
(cl-defmethod jm_getStartIntermissionInterface_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startIntermissionInterface)))))

    
(unless (fboundp 'jm_getEndLevelIntermissionInterface_0) (cl-defgeneric jm_getEndLevelIntermissionInterface_0 (this)))
(cl-defmethod jm_getEndLevelIntermissionInterface_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endLevelIntermissionInterface)))))

    
(unless (fboundp 'jm_setTouchPaintableP_1) (cl-defgeneric jm_setTouchPaintableP_1 (this p1)))
(cl-defmethod jm_setTouchPaintableP_1 ((this AllBinaryGameCanvas) l_paintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchPaintable) l_paintable))))

    
(unless (fboundp 'jm_getTouchPaintableP_0) (cl-defgeneric jm_getTouchPaintableP_0 (this)))
(cl-defmethod jm_getTouchPaintableP_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touchPaintable)))))

    
(unless (fboundp 'jm_setEndGamePaintable_1) (cl-defgeneric jm_setEndGamePaintable_1 (this p1)))
(cl-defmethod jm_setEndGamePaintable_1 ((this AllBinaryGameCanvas) l_endGamePaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endGamePaintable) l_endGamePaintable))))

    
(unless (fboundp 'jm_getEndGamePaintable_0) (cl-defgeneric jm_getEndGamePaintable_0 (this)))
(cl-defmethod jm_getEndGamePaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endGamePaintable)))))

    
(unless (fboundp 'jm_setIntermissionPaintable_1) (cl-defgeneric jm_setIntermissionPaintable_1 (this p1)))
(cl-defmethod jm_setIntermissionPaintable_1 ((this AllBinaryGameCanvas) l_intermissionPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_intermissionPaintable) l_intermissionPaintable))))

    
(unless (fboundp 'jm_getIntermissionPaintable_0) (cl-defgeneric jm_getIntermissionPaintable_0 (this)))
(cl-defmethod jm_getIntermissionPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_intermissionPaintable)))))

    
(unless (fboundp 'jm_getEndGameInfoP_0) (cl-defgeneric jm_getEndGameInfoP_0 (this)))
(cl-defmethod jm_getEndGameInfoP_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endGameInfo)))))

    
(unless (fboundp 'jm_setHighScoresPaintable_1) (cl-defgeneric jm_setHighScoresPaintable_1 (this p1)))
(cl-defmethod jm_setHighScoresPaintable_1 ((this AllBinaryGameCanvas) l_highScoresPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highScoresPaintable) l_highScoresPaintable))))

    
(unless (fboundp 'jm_getHighScoresPaintable_0) (cl-defgeneric jm_getHighScoresPaintable_0 (this)))
(cl-defmethod jm_getHighScoresPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoresPaintable)))))

    
(unless (fboundp 'jm_getRealHighScoresPaintable_0) (cl-defgeneric jm_getRealHighScoresPaintable_0 (this)))
(cl-defmethod jm_getRealHighScoresPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_realHighScoresPaintable)))))

    
(unless (fboundp 'jm_clearPlayerGameInputList_0) (cl-defgeneric jm_clearPlayerGameInputList_0 (this)))
(cl-defmethod jm_clearPlayerGameInputList_0 ((this AllBinaryGameCanvas))
  (let (l_playerGameInput l_index)
    (cl-block jreturn
        (setf l_playerGameInput nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_localPlayerGameInputList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_playerGameInput (jm_get_1 (JR.lexicalField this 'f_localPlayerGameInputList) l_index))
            (jm_removeListener_1 (JR.lexicalField this 'f_gameKeyEventHandler) l_playerGameInput))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_clear_0 (JR.lexicalField this 'f_localPlayerGameInputList)))))

    
(unless (fboundp 'jm_addPlayerGameInput_1) (cl-defgeneric jm_addPlayerGameInput_1 (this p1)))
(cl-defmethod jm_addPlayerGameInput_1 ((this AllBinaryGameCanvas) l_playerGameInput)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_localPlayerGameInputList) l_playerGameInput))))

    
(unless (fboundp 'jm_setMenuInputProcessor_1) (cl-defgeneric jm_setMenuInputProcessor_1 (this p1)))
(cl-defmethod jm_setMenuInputProcessor_1 ((this AllBinaryGameCanvas) l_menuInputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuInputProcessor) l_menuInputProcessor))))

    
(unless (fboundp 'jm_getMenuInputProcessor_0) (cl-defgeneric jm_getMenuInputProcessor_0 (this)))
(cl-defmethod jm_getMenuInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuInputProcessor)))))

    
(unless (fboundp 'jm_getMenuForm_0) (cl-defgeneric jm_getMenuForm_0 (this)))
(cl-defmethod jm_getMenuForm_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuForm)))))

    
(unless (fboundp 'jm_setMenuForm_1) (cl-defgeneric jm_setMenuForm_1 (this p1)))
(cl-defmethod jm_setMenuForm_1 ((this AllBinaryGameCanvas) l_menuForm)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuForm) l_menuForm))))

    
(unless (fboundp 'jm_getStartLevel_0) (cl-defgeneric jm_getStartLevel_0 (this)))
(cl-defmethod jm_getStartLevel_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startLevel)))))

    
(unless (fboundp 'jm_setStartLevel_1) (cl-defgeneric jm_setStartLevel_1 (this p1)))
(cl-defmethod jm_setStartLevel_1 ((this AllBinaryGameCanvas) l_startLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startLevel) l_startLevel))))

    
(unless (fboundp 'jm_setTouchButtonsPaintable_1) (cl-defgeneric jm_setTouchButtonsPaintable_1 (this p1)))
(cl-defmethod jm_setTouchButtonsPaintable_1 ((this AllBinaryGameCanvas) l_touchButtonsPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchButtonsPaintable) l_touchButtonsPaintable))))

    
(unless (fboundp 'jm_getTouchButtonsPaintable_0) (cl-defgeneric jm_getTouchButtonsPaintable_0 (this)))
(cl-defmethod jm_getTouchButtonsPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_touchButtonsPaintable)))))

    
(unless (fboundp 'jm_setGameInputProcessor_1) (cl-defgeneric jm_setGameInputProcessor_1 (this p1)))
(cl-defmethod jm_setGameInputProcessor_1 ((this AllBinaryGameCanvas) l_gameInputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameInputProcessor) l_gameInputProcessor))))

    
(unless (fboundp 'jm_getGameInputProcessor_0) (cl-defgeneric jm_getGameInputProcessor_0 (this)))
(cl-defmethod jm_getGameInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInputProcessor)))))

    
(unless (fboundp 'jm_setEndGameProcessor_1) (cl-defgeneric jm_setEndGameProcessor_1 (this p1)))
(cl-defmethod jm_setEndGameProcessor_1 ((this AllBinaryGameCanvas) l_endGameProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endGameProcessor) l_endGameProcessor))))

    
(unless (fboundp 'jm_getEndGameProcessor_0) (cl-defgeneric jm_getEndGameProcessor_0 (this)))
(cl-defmethod jm_getEndGameProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endGameProcessor)))))

    
(unless (fboundp 'jm_setEndGameStatePaintable_1) (cl-defgeneric jm_setEndGameStatePaintable_1 (this p1)))
(cl-defmethod jm_setEndGameStatePaintable_1 ((this AllBinaryGameCanvas) l_endGameStatePaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_endGameStatePaintable) l_endGameStatePaintable))))

    
(unless (fboundp 'jm_getEndGameStatePaintable_0) (cl-defgeneric jm_getEndGameStatePaintable_0 (this)))
(cl-defmethod jm_getEndGameStatePaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endGameStatePaintable)))))

    
(unless (fboundp 'jm_setNonBotPaintableP_1) (cl-defgeneric jm_setNonBotPaintableP_1 (this p1)))
(cl-defmethod jm_setNonBotPaintableP_1 ((this AllBinaryGameCanvas) l_nonBotPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_nonBotPaintable) l_nonBotPaintable))))

    
(unless (fboundp 'jm_getNonBotPaintableP_0) (cl-defgeneric jm_getNonBotPaintableP_0 (this)))
(cl-defmethod jm_getNonBotPaintableP_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nonBotPaintable)))))

    
(unless (fboundp 'jm_setStartIntermissionPaintable_1) (cl-defgeneric jm_setStartIntermissionPaintable_1 (this p1)))
(cl-defmethod jm_setStartIntermissionPaintable_1 ((this AllBinaryGameCanvas) l_startIntermissionPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startIntermissionPaintable) l_startIntermissionPaintable))))

    
(unless (fboundp 'jm_getStartIntermissionPaintable_0) (cl-defgeneric jm_getStartIntermissionPaintable_0 (this)))
(cl-defmethod jm_getStartIntermissionPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startIntermissionPaintable)))))

    
(unless (fboundp 'jm_setMainStateProcessor_1) (cl-defgeneric jm_setMainStateProcessor_1 (this p1)))
(cl-defmethod jm_setMainStateProcessor_1 ((this AllBinaryGameCanvas) l_mainStateProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mainStateProcessor) l_mainStateProcessor))))

    
(unless (fboundp 'jm_getMainStateProcessor_0) (cl-defgeneric jm_getMainStateProcessor_0 (this)))
(cl-defmethod jm_getMainStateProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mainStateProcessor)))))

    
(unless (fboundp 'jm_setProcessGameProcessor_1) (cl-defgeneric jm_setProcessGameProcessor_1 (this p1)))
(cl-defmethod jm_setProcessGameProcessor_1 ((this AllBinaryGameCanvas) l_processGameProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_processGameProcessor) l_processGameProcessor))))

    
(unless (fboundp 'jm_getProcessGameProcessor_0) (cl-defgeneric jm_getProcessGameProcessor_0 (this)))
(cl-defmethod jm_getProcessGameProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_processGameProcessor)))))

    
(unless (fboundp 'jm_setOpenMenuPaintable_1) (cl-defgeneric jm_setOpenMenuPaintable_1 (this p1)))
(cl-defmethod jm_setOpenMenuPaintable_1 ((this AllBinaryGameCanvas) l_openMenuPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_openMenuPaintable) l_openMenuPaintable))))

    
(unless (fboundp 'jm_getOpenMenuPaintable_0) (cl-defgeneric jm_getOpenMenuPaintable_0 (this)))
(cl-defmethod jm_getOpenMenuPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_openMenuPaintable)))))

    
(unless (fboundp 'jm_setPopupMenuInputProcessor_1) (cl-defgeneric jm_setPopupMenuInputProcessor_1 (this p1)))
(cl-defmethod jm_setPopupMenuInputProcessor_1 ((this AllBinaryGameCanvas) l_popupMenuInputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_popupMenuInputProcessor) l_popupMenuInputProcessor))))

    
(unless (fboundp 'jm_getPopupMenuInputProcessor_0) (cl-defgeneric jm_getPopupMenuInputProcessor_0 (this)))
(cl-defmethod jm_getPopupMenuInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_popupMenuInputProcessor)))))

    
(unless (fboundp 'jm_getSensorGameUpdateProcessor_0) (cl-defgeneric jm_getSensorGameUpdateProcessor_0 (this)))
(cl-defmethod jm_getSensorGameUpdateProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sensorGameUpdateProcessor)))))

    
(unless (fboundp 'jm_getRawGameInputProcessor_0) (cl-defgeneric jm_getRawGameInputProcessor_0 (this)))
(cl-defmethod jm_getRawGameInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rawGameInputProcessor)))))

    
(unless (fboundp 'jm_getRawInputProcessor_0) (cl-defgeneric jm_getRawInputProcessor_0 (this)))
(cl-defmethod jm_getRawInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rawInputProcessor)))))

    
(unless (fboundp 'jm_setInputProcessor_1) (cl-defgeneric jm_setInputProcessor_1 (this p1)))
(cl-defmethod jm_setInputProcessor_1 ((this AllBinaryGameCanvas) l_inputProcessor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputProcessor) l_inputProcessor))))

    
(unless (fboundp 'jm_getInputProcessor_0) (cl-defgeneric jm_getInputProcessor_0 (this)))
(cl-defmethod jm_getInputProcessor_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputProcessor)))))

    
(unless (fboundp 'jm_setMenuPaintable_1) (cl-defgeneric jm_setMenuPaintable_1 (this p1)))
(cl-defmethod jm_setMenuPaintable_1 ((this AllBinaryGameCanvas) l_menuPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_menuPaintable) l_menuPaintable))))

    
(unless (fboundp 'jm_getMenuPaintable_0) (cl-defgeneric jm_getMenuPaintable_0 (this)))
(cl-defmethod jm_getMenuPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_menuPaintable)))))

    
(unless (fboundp 'jm_setFormPaintable_1) (cl-defgeneric jm_setFormPaintable_1 (this p1)))
(cl-defmethod jm_setFormPaintable_1 ((this AllBinaryGameCanvas) l_formPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_formPaintable) l_formPaintable))))

    
(unless (fboundp 'jm_getFormPaintable_0) (cl-defgeneric jm_getFormPaintable_0 (this)))
(cl-defmethod jm_getFormPaintable_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_formPaintable)))))

    
(unless (fboundp 'jm_setGameSpecificPaintableP_1) (cl-defgeneric jm_setGameSpecificPaintableP_1 (this p1)))
(cl-defmethod jm_setGameSpecificPaintableP_1 ((this AllBinaryGameCanvas) l_gameSpecificPaintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameSpecificPaintable) l_gameSpecificPaintable))))

    
(unless (fboundp 'jm_getGameSpecificPaintableP_0) (cl-defgeneric jm_getGameSpecificPaintableP_0 (this)))
(cl-defmethod jm_getGameSpecificPaintableP_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameSpecificPaintable)))))

    
(unless (fboundp 'jm_isSingleThread_0) (cl-defgeneric jm_isSingleThread_0 (this)))
(cl-defmethod jm_isSingleThread_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (or (jm_isAnyThreed_0 (OpenGLFeatureUtil.jm_getInstance_0)) (SWTUtil.jstatic_isSWT))))))

    
(unless (fboundp 'jm_isRunningInAnotherThread_0) (cl-defgeneric jm_isRunningInAnotherThread_0 (this)))
(cl-defmethod jm_isRunningInAnotherThread_0 ((this AllBinaryGameCanvas))
  (let (l_features l_openGLFeatureFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (jm_isDefault_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn (jm_isRunning_0 this)))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AllBinaryGameCanvas.jstatic_TYPE)))))

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RunnableCanvas) (function jm_getTitle_0) this)))))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this AllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RunnableCanvas) (function jm_isPaused_0) this)))))
(JR.inheritStatics "AllBinaryGameCanvas" "RunnableCanvas")
(JR.inheritStatics "AllBinaryGameCanvas" "AllBinaryGameCanvasInterface")
(JR.inheritStatics "AllBinaryGameCanvas" "GameCanvasRunnableInterface")
(JR.inheritStatics "AllBinaryGameCanvas" "MenuListener")
(JR.inheritStatics "AllBinaryGameCanvas" "IntermissionCompositeInterface")
(JR.inheritStatics "AllBinaryGameCanvas" "IntermissionEnableListenerInterface")
(JR.inheritStatics "AllBinaryGameCanvas" "PopupMenuInterface")
(JR.inheritStatics "AllBinaryGameCanvas" "DisplayChangeEventListener")
(JR.inheritStatics "AllBinaryGameCanvas" "UpdateMyFontInterface")


(JR.classPackage "AllBinaryGameCanvas" "org.allbinary.game.displayable.canvas")

