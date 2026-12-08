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
;;;; package org.allbinary.game.midlet

(defclass GameMidlet (ProgressMidlet)
  ((f_enumerationUtil :initform nil)
   (f_basicColorFactory :initform nil)
   (f_features :initform nil)
   (f_midletStrings :initform nil)
   (f_myCommandsFactory :initform nil)
   (f_gameStrings :initform nil)
   (f_gameAdStateFactory :initform nil)
   (f_gameStateFactory :initform nil)
   (f_tsUtil :initform nil)
   (f_DISPLAYABLE :initform nil)
   (f_COMMAND_NAME :initform nil)
   (f_NO_COMMAND :initform nil)
   (f_NO_DISPLAYABLE :initform nil)
   (f_COMMAND_ACTION :initform nil)
   (f_PAUSE_APP_BACKGROUND :initform nil)
   (f_UN_PAUSE_APP_BACKGROUND :initform nil)
   (f_aboutCommandProcessor :initform nil)
   (f_webCommandProcessor :initform nil)
   (f_gameMidletStateFactory :initform nil)
   (f_gameStartTimeHelper :initform nil)
   (f_fullScreenUtil :initform nil)
   (f_debugInterface :initform nil)
   (f_allbinaryGameCanvasRunnableInterface :initform nil)
   (f_thread :initform nil)
   (f_loadGameForm :initform nil)
   (f_isFullScreen :initform nil)
   (f_resized :initform nil)
   (f_startedBefore :initform nil)))

(JR.registerInterfaces (quote GameMidlet) (quote (CommandListener )))

    
(defun GameMidlet.jnew_1 (l_clientInformationFactory)
  (let ((this (make-instance 'GameMidlet)))
    (GameMidlet.jinit_1 this l_clientInformationFactory)
    this))

(defun GameMidlet.jinit_1 (this l_clientInformationFactory)
  (let (l_progressCanvas)
    (cl-block jreturn
        (progn (JR.superInit "ProgressMidlet" 1 this l_clientInformationFactory)
    (setf (slot-value this 'f_enumerationUtil) (EnumerationUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_features) (Features.jm_getInstance_0))
    (setf (slot-value this 'f_midletStrings) (MidletStrings.jm_getInstance_0))
    (setf (slot-value this 'f_myCommandsFactory) (MyCommandsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameStrings) (GameStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameAdStateFactory) (GameAdStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_DISPLAYABLE) " Displayable: ")
    (setf (slot-value this 'f_COMMAND_NAME) "command Name/Label: ")
    (setf (slot-value this 'f_NO_COMMAND) "No Command")
    (setf (slot-value this 'f_NO_DISPLAYABLE) "No Displayable")
    (setf (slot-value this 'f_COMMAND_ACTION) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "GameMidlet::") (slot-value (JR.lexicalField this 'f_midletStrings) 'f_COMMAND_ACTION))))
    (setf (slot-value this 'f_PAUSE_APP_BACKGROUND) "pauseAppBackground")
    (setf (slot-value this 'f_UN_PAUSE_APP_BACKGROUND) "unPauseAppBackground")
    (setf (slot-value this 'f_aboutCommandProcessor) (AboutCommandProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_webCommandProcessor) (WebCommandProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_gameMidletStateFactory) (GameMidletStateFactory.jm_getInstance_0))
    (setf (slot-value this 'f_gameStartTimeHelper) (TimeDelayHelper.jnew_1 240))
    (setf (slot-value this 'f_fullScreenUtil) (FullScreenUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_allbinaryGameCanvasRunnableInterface) (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
    (setf (slot-value this 'f_thread) (NullThread.jstatic_NULL_THREAD))
    
    
    
    (setf (slot-value this 'f_startedBefore) nil) nil)
        (jm_initWithRange_2 (SmallIntegerSingletonFactory.jm_getInstance_0) #x291 6)
        (setf (JR.lexicalField this 'f_loadGameForm) (CommandForm.jm_getNullCommandForm_0))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_init_1 l_progressCanvas this)
        (jm_addListenerInterface_1 (GameFeatureEventHandler.jm_getInstance_0) (ChangedGameFeatureListener.jm_getInstance_0))
        (jm_clear_0 (GamePersistanceSingleton.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_debugInterface) (DebugFactory.jm_getInstance_0))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setDemo_0) (cl-defgeneric jm_setDemo_0 (this)))
(cl-defmethod jm_setDemo_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createGame_0) (cl-defgeneric jm_createGame_0 (this)))
(cl-defmethod jm_createGame_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_mediaShutdown_0) (cl-defgeneric jm_mediaShutdown_0 (this)))
(cl-defmethod jm_mediaShutdown_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_stopAll_0) (cl-defgeneric jm_stopAll_0 (this)))
(cl-defmethod jm_stopAll_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pauseApp_0) (cl-defgeneric jm_pauseApp_0 (this)))
(cl-defmethod jm_pauseApp_0 ((this GameMidlet))
  (let (l_gameAdState)
    (cl-block jreturn
        (jm_pauseAppBackground_1 this t)
        (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
        (jm_stopAll_0 (jm_getAdvertisements_0 l_gameAdState)))))

    
(unless (fboundp 'jm_pauseAppBackground_1) (cl-defgeneric jm_pauseAppBackground_1 (this p1)))
(cl-defmethod jm_pauseAppBackground_1 ((this GameMidlet) l_background)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_PAUSE_APP_BACKGROUND))
        (if (not (eq (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface) (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (progn
            (jm_pause_0 (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "<<<<<< Null" this (JR.lexicalField this 'f_PAUSE_APP_BACKGROUND))))
        (jm_shutdown_0 (AllBinarySensorManager.jm_getInstance_0)))))

    
(unless (fboundp 'jm_unPauseApp_0) (cl-defgeneric jm_unPauseApp_0 (this)))
(cl-defmethod jm_unPauseApp_0 ((this GameMidlet))
  (let (l_gameAdState)
    (cl-block jreturn
        (jm_unPauseAppBackground_1 this t)
        (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
        (jm_startAll_0 (jm_getAdvertisements_0 l_gameAdState)))))

    
(unless (fboundp 'jm_unPauseAppBackground_1) (cl-defgeneric jm_unPauseAppBackground_1 (this p1)))
(cl-defmethod jm_unPauseAppBackground_1 ((this GameMidlet) l_background)
  (let (l_gameCanvasRunnableInterface)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_UN_PAUSE_APP_BACKGROUND))
        (jm_init_0 (AllBinarySensorManager.jm_getInstance_0))
        (setf l_gameCanvasRunnableInterface (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface))
        (if (not (eq l_gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (progn
            (jm_unPause_0 l_gameCanvasRunnableInterface))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "<<<<<< Null" this (JR.lexicalField this 'f_UN_PAUSE_APP_BACKGROUND)))))))

    
(unless (fboundp 'jm_destroyAppInRunnable_2) (cl-defgeneric jm_destroyAppInRunnable_2 (this p1 p2)))
(cl-defmethod jm_destroyAppInRunnable_2 ((this GameMidlet) l_unconditional l_isProgress)
  (let (l_progressCanvas)
    (cl-block jreturn
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (if l_isProgress
            (progn
            (jm_start_0 l_progressCanvas)
            (jm_commandAction_2 this (slot-value (JR.lexicalField this 'f_myCommandsFactory) 'f_SET_DISPLAYABLE) l_progressCanvas)))
        (jm_destroyApp_1 this l_unconditional)
        (if l_isProgress
            (progn
            (jm_end_0 l_progressCanvas))))))

    
(unless (fboundp 'jm_destroyApp_1) (cl-defgeneric jm_destroyApp_1 (this p1)))
(cl-defmethod jm_destroyApp_1 ((this GameMidlet) l_unconditional)
  (let (l_METHOD_NAME l_gameAdState)
    (cl-block jreturn
        (setf l_METHOD_NAME "GameMidlet::destroyApp")
        (condition-case jcaught (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (GameStatisticsFactory.jm_getInstance_0)) this l_METHOD_NAME)
            (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
            (jm_stopAll_0 (jm_getAdvertisements_0 l_gameAdState))
            (if (not (jm_isDestroyed_0 this))
                (progn
                (jm_stopGameCanvasRunnableInterface_0 this)
                (jm_setGameCanvasRunnableInterface_1 this (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
                (jm_mediaShutdown_0 this))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Midlet Managment Error: Midlet Should Only Be Destroyed Once" this l_METHOD_NAME)))
            (JR.superCall (quote ProgressMidlet) (function jm_destroyApp_1) this t)
            (PreLogUtil.jm_put_3 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this l_METHOD_NAME)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this l_METHOD_NAME l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this l_METHOD_NAME))))

    
(unless (fboundp 'jm_startApp_0) (cl-defgeneric jm_startApp_0 (this)))
(cl-defmethod jm_startApp_0 ((this GameMidlet))
  (let (l_gameAdState l_START_APP l_gameCanvasRunnableInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameAdState (jm_getCurrentInstance_0 (JR.lexicalField this 'f_gameAdStateFactory)))
            (jm_startAll_0 (jm_getAdvertisements_0 l_gameAdState))
            (setf l_START_APP "startApp")
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this l_START_APP)
            (setf l_gameCanvasRunnableInterface (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface))
            (if (eq l_gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))
                (progn
                (jm_setCurrentGameState_1 (JR.lexicalField this 'f_gameMidletStateFactory) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_NO_GAME_STATE))
                (jm_setDemo_0 this))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "GameCanvasRunnableInterface is available" this l_START_APP)
                (if (eq l_gameCanvasRunnableInterface (jm_getCurrentDisplayable_0 this))
                    (progn
                    (jm_unPauseAppBackground_1 this nil))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "GameCanvasRunnableInterface is not current displayable" this l_START_APP)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "startApp" l_e)
            (jm_destroyApp_1 this nil)
            (jm_notifyDestroyed_0 this))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_commandAction_2) (cl-defgeneric jm_commandAction_2 (this p1 p2)))
(cl-defmethod jm_commandAction_2 ((this GameMidlet) l_command l_displayable)
  (let (l_displayableAsString l_label l_gameCommandsFactory l_allbinaryGameCanvasRunnableInterface l_gameCanvasRunnableInterface l_mainFeatureFactory l_isFullScreen l_virtualKeyboardEventHandler l_highScoreTextBox l_keyValuePersistance l_loadGameForm l_index l_menuListener l_layerManager l_stringBuffer l_inGameOptionsForm l_progressCanvas l_inGameOptionsFormFactory l_tempDisplayable l_gameInputMappingCanvas l_highScoresCanvas l_gameCanvas l_inApplicationPurchaseFactory l_list l_lockableFeature)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_displayableAsString (JR.lexicalField this 'f_NO_DISPLAYABLE))
            (if (not (null l_displayable))
                (progn
                (setf l_displayableAsString (jm_toString_0 l_displayable))))
            (setf l_label (JR.lexicalField this 'f_NO_COMMAND))
            (if (not (null l_command))
                (progn
                (setf l_label (jm_getLabel_0 l_command))))
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_COMMAND_NAME)) l_label) (JR.lexicalField this 'f_DISPLAYABLE)) l_displayableAsString)) this (JR.lexicalField this 'f_COMMAND_ACTION))
            (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
            (setf l_allbinaryGameCanvasRunnableInterface (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface))
            (setf l_gameCanvasRunnableInterface l_allbinaryGameCanvasRunnableInterface)
            (if (eq l_command (slot-value l_gameCommandsFactory 'f_SHOW_GAME_CANVAS))
                (progn
                (if (and (not (eq (jm_getCurrent_0 (jm_getDisplay_0 this)) l_gameCanvasRunnableInterface)) (/= (jm_getType_0 l_allbinaryGameCanvasRunnableInterface) (jm_getType_0 (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE))))
                    (progn
                    (jm_setDisplay_1 this l_gameCanvasRunnableInterface)))
                (jm_unPauseAppBackground_1 this nil))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS))
                (progn
                (setf l_menuListener l_displayable)
                (jm_close_0 l_menuListener)
                (jm_setDisplay_1 this l_gameCanvasRunnableInterface)
                (jm_unPauseAppBackground_1 this nil))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_EXIT_COMMAND))
                (progn
                (if (= (jm_size_0 (jm_getEventListenerInterfaceListP_0 (GameMidletEventHandler.jm_getInstance_0))) 0)
                    (progn
                    (jm_exitProgress_1 this t)))
                (jm_fireEvent_1 (GameMidletEventHandler.jm_getInstance_0) (DemoGameMidletEvent.jnew_2 this (slot-value (DemoGameMidletStateFactory.jm_getInstance_0) 'f_NONE))))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_EXIT_WITHOUT_PROGRESS_COMMAND))
                (progn
                (jm_exitProgress_1 this nil))
                (if (or (or (eq l_command (slot-value l_gameCommandsFactory 'f_START_COMMAND)) (eq l_command (slot-value l_gameCommandsFactory 'f_RESTART_COMMAND))) (eq l_command (slot-value l_gameCommandsFactory 'f_CONTINUE_COMMAND)))
                (progn
                (if (or (not (eq (jm_getCurrentGameState_0 (JR.lexicalField this 'f_gameMidletStateFactory)) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE))) (eq l_command (slot-value l_gameCommandsFactory 'f_RESTART_COMMAND)))
                    (progn
                    (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_gameStartTimeHelper))
                        (progn
                        (if (and (eq l_command (slot-value l_gameCommandsFactory 'f_START_COMMAND)) (jm_isDemoLoading_0 this))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Trying to Start Game Before Loading Complete" this (slot-value (JR.lexicalField this 'f_midletStrings) 'f_COMMAND_ACTION)))
                            (progn
                            (setf (JR.lexicalField this 'f_startedBefore) t)
                            (jm_createGame_0 this)
                            (jm_setCurrentGameState_1 (JR.lexicalField this 'f_gameMidletStateFactory) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_PLAYING_GAME_STATE)))))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting Game Too Often" this (slot-value (JR.lexicalField this 'f_midletStrings) 'f_COMMAND_ACTION)))))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Already in playing state" this (JR.lexicalField this 'f_COMMAND_ACTION)))))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_BUY_COMMAND))
                (progn
                (setf l_inApplicationPurchaseFactory (InApplicationPurchaseFactory.jm_getInstance_0))
                (setf l_list (jm_getList_0 (LockableFeatureFactory.jm_getInstance_0)))
                (setf l_lockableFeature (jm_get_1 l_list 0))
                (if (and (> (jm_size_0 l_list) 0) (not (jm_isPurchased_1 l_inApplicationPurchaseFactory l_lockableFeature)))
                    (progn
                    (jm_purchase_1 l_inApplicationPurchaseFactory l_lockableFeature))
                    (progn
                    (jm_fireSuccess_1 (TextNotificationUtil.jm_getInstance_0) "Already Purchased"))))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_QUIT_COMMAND))
                (progn
                (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_gameStartTimeHelper))
                    (progn
                    (if (JR.instanceOf l_displayable 'HighScoreTextBox)
                        (progn
                        (setf l_menuListener l_displayable)
                        (jm_close_0 l_menuListener)))
                    (jm_stopGameCanvasRunnableInterface_0 this)
                    (jm_setCurrentGameState_1 (JR.lexicalField this 'f_gameMidletStateFactory) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_NO_GAME_STATE))
                    (jm_setDemo_0 this))))
                (if (eq l_command (slot-value (JR.lexicalField this 'f_myCommandsFactory) 'f_RESUME_COMMAND))
                (progn
                (jm_unPauseAppBackground_1 this nil))
                (if (eq l_command (slot-value (JR.lexicalField this 'f_myCommandsFactory) 'f_PAUSE_COMMAND))
                (progn
                (jm_pauseAppBackground_1 this nil))
                (if (eq l_command (slot-value (JR.lexicalField this 'f_myCommandsFactory) 'f_SET_DISPLAYABLE))
                (progn
                (jm_pauseAppBackground_1 this nil)
                (jm_setDisplay_1 this l_displayable))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE))
                (progn
                (jm_pauseAppBackground_1 this nil)
                (setf l_menuListener l_displayable)
                (jm_open_0 l_menuListener)
                (jm_setDisplay_1 this l_displayable))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_START_TRACE))
                (progn
                (jm_start_0 (JR.lexicalField this 'f_debugInterface))
                (setf l_gameCanvas l_allbinaryGameCanvasRunnableInterface)
                (jm_addCommand_1 l_gameCanvas (slot-value l_gameCommandsFactory 'f_STOP_TRACE))
                (jm_removeCommand_1 l_gameCanvas (slot-value l_gameCommandsFactory 'f_START_TRACE)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_STOP_TRACE))
                (progn
                (jm_pauseAppBackground_1 this nil)
                (jm_stop_0 (JR.lexicalField this 'f_debugInterface))
                (jm_unPauseAppBackground_1 this nil)
                (setf l_gameCanvas l_allbinaryGameCanvasRunnableInterface)
                (jm_addCommand_1 l_gameCanvas (slot-value l_gameCommandsFactory 'f_START_TRACE))
                (jm_removeCommand_1 l_gameCanvas (slot-value l_gameCommandsFactory 'f_STOP_TRACE)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_DEFAULT_OPTIONS))
                (progn
                (setf l_tempDisplayable l_displayable)
                (if (JR.instanceOf l_tempDisplayable 'GameOptionsForm)
                    (progn
                    (jm_setDefault_1 (GameFeatureFormUtil.jm_getInstance_0) l_tempDisplayable))))
                (if (eq l_command (GameInputMappingInstructionsCanvas.jstatic_DISPLAY))
                (progn
                (setf l_tempDisplayable l_displayable)
                (if (JR.instanceOf l_tempDisplayable 'GameInputMappingCanvas)
                    (progn
                    (setf l_gameInputMappingCanvas l_tempDisplayable)
                    (jm_update_0 l_gameInputMappingCanvas)))
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_getInputMappingInstructionsCanvas_0 this)))
                (if (jm_isHighScoreCommand_1 (HighScoreCommandsFactory.jm_getInstance_0) l_command)
                (progn
                (setf l_tempDisplayable l_displayable)
                (if (JR.instanceOf l_tempDisplayable 'HighScoresCanvas)
                    (progn
                    (setf l_highScoresCanvas l_tempDisplayable)
                    (jm_updateCommand_1 l_highScoresCanvas l_command))))
                (if (eq l_command (slot-value (HighScoreCommands.jm_getInstance_0) 'f_DISPLAY))
                (progn
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_createHighScoresCanvas_0 this)))
                (if (eq l_command (GameInputMappingInstructionsCanvas.jstatic_CLOSE))
                (progn
                (setf l_menuListener l_displayable)
                (jm_close_0 l_menuListener)
                (jm_commandAction_2 this (GameInputMappingCanvas.jstatic_DISPLAY) (NullCanvas.jstatic_NULL_CANVAS)))
                (if (eq l_command (GameInputMappingCanvas.jstatic_DISPLAY))
                (progn
                (if (J2MEUtil.jm_isHTML_0)
                    (progn
                    (jm_pauseAppBackground_1 this nil)))
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_getInputMappingCanvas_0 this)))
                (if (eq l_command (GameInputMappingCanvas.jstatic_DEFAULT))
                (progn
                (setf l_tempDisplayable l_displayable)
                (if (JR.instanceOf l_tempDisplayable 'GameInputMappingCanvas)
                    (progn
                    (setf l_gameInputMappingCanvas l_tempDisplayable)
                    (jm_setDefault_0 l_gameInputMappingCanvas))))
                (if (eq l_command (InGameOptionsForm.jstatic_DISPLAY))
                (progn
                (jm_pauseAppBackground_1 this nil)
                (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
                (jm_addNormalPortion_2 l_progressCanvas 50 "In Game Options")
                (setf l_layerManager (jm_createGameLayerManager_0 this))
                (setf l_inGameOptionsFormFactory (InGameOptionsFormFactory.jm_getInstance_0))
                (jm_init_5 l_inGameOptionsFormFactory this (InGameFeatures.jnew_0) "Options In Game" (jm_getBackgroundBasicColor_0 l_layerManager) (jm_getForegroundBasicColor_0 l_layerManager))
                (setf l_inGameOptionsForm (jm_get_0 l_inGameOptionsFormFactory))
                (jm_setItemStateListener_1 l_inGameOptionsForm l_allbinaryGameCanvasRunnableInterface)
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) l_inGameOptionsForm))
                (if (eq l_command (InGameOptionsForm.jstatic_DEFAULT))
                (progn
                (setf l_inGameOptionsForm (jm_get_0 (InGameOptionsFormFactory.jm_getInstance_0)))
                (jm_setDefault_1 (GameFeatureFormUtil.jm_getInstance_0) l_inGameOptionsForm))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_DISPLAY_OPTIONS))
                (progn
                (AllBinaryMediaManager.jm_setMuted_1 t)
                (jm_stopAll_0 this)
                (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_isFullScreen) (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value l_mainFeatureFactory 'f_FULL_SCREEN)))
                (jm_fireEvent_1 (ResizableListenerHandler.jm_getInstance_0) t)
                (jm_setResized_1 this nil)
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_getGameOptionsForm_0 this)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_CLOSE_OPTIONS))
                (progn
                (jm_fireEvent_1 (ResizableListenerHandler.jm_getInstance_0) nil)
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS) l_displayable)
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Close isFullScreen/change: ")
                (jm_appendboolean_1 l_stringBuffer (JR.lexicalField this 'f_isFullScreen))
                (jm_appendboolean_1 l_stringBuffer (jm_isScreenChange_1 (JR.lexicalField this 'f_fullScreenUtil) (JR.lexicalField this 'f_isFullScreen)))
                (jm_append_1 l_stringBuffer " isResized: ")
                (jm_appendboolean_1 l_stringBuffer (jm_isResized_0 this))
                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_COMMAND_ACTION))
                (if (or (jm_isResized_0 this) (jm_isScreenChange_1 (JR.lexicalField this 'f_fullScreenUtil) (JR.lexicalField this 'f_isFullScreen)))
                    (progn
                    (jm_updateFullScreen_0 this)))
                (AllBinaryMediaManager.jm_setMuted_1 nil))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_DISPLAY_LOAD_FORM))
                (progn
                (jm_pauseAppBackground_1 this nil)
                (setf l_keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                (jm_clear_0 l_keyValuePersistance)
                (jm_loadAll_1 l_keyValuePersistance (JR.lexicalField this 'f_abeClientInformation))
                (if (eq (jm_getLoadGameForm_0 this) (CommandForm.jm_getNullCommandForm_0))
                    (progn
                    (setf l_layerManager (jm_createGameLayerManager_0 this))
                    (jm_setLoadGameForm_1 this (LoadGameForm.jnew_4 this "Load Game" (jm_getBackgroundBasicColor_0 l_layerManager) (jm_getForegroundBasicColor_0 l_layerManager))))
                    (progn
                    (jm_update_0 (jm_getLoadGameForm_0 this))))
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_getLoadGameForm_0 this)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_LOAD_FILE))
                (progn
                (setf l_loadGameForm (jm_getLoadGameForm_0 this))
                (setf l_index (jm_getSelectedId_0 l_loadGameForm))
                (if (/= l_index (JR.i32 (- 1)))
                    (progn
                    (setf l_keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                    (jm_setStartStateHashtable_1 this (jm_get_1 l_keyValuePersistance l_index))
                    (setf l_menuListener (jm_getLoadGameForm_0 this))
                    (jm_close_0 l_menuListener)
                    (PreLogUtil.jm_put_3 (jm_toString_0 (BasicMotionGesturesHandler.jm_getInstance_0)) this (JR.lexicalField this 'f_COMMAND_ACTION))
                    (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_START_COMMAND) (NullCanvas.jstatic_NULL_CANVAS))
                    (PreLogUtil.jm_put_3 (jm_toString_0 (BasicMotionGesturesHandler.jm_getInstance_0)) this (JR.lexicalField this 'f_COMMAND_ACTION)))))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_DELETE_FILE))
                (progn
                (setf l_loadGameForm (jm_getLoadGameForm_0 this))
                (setf l_index (jm_getSelectedText_0 l_loadGameForm))
                (if (/= l_index (JR.i32 (- 1)))
                    (progn
                    (setf l_keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                    (jm_delete_2 l_keyValuePersistance (JR.lexicalField this 'f_abeClientInformation) l_index)
                    (jm_clear_0 l_keyValuePersistance)
                    (jm_loadAllSize_2 l_keyValuePersistance (JR.lexicalField this 'f_abeClientInformation) 1)
                    (jm_update_0 (jm_getLoadGameForm_0 this)))))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_SAVE))
                (progn
                (setf l_keyValuePersistance (GamePersistanceSingleton.jm_getInstance_0))
                (jm_pauseAppBackground_1 this nil)
                (jm_save_2 l_keyValuePersistance (JR.lexicalField this 'f_abeClientInformation) (jm_getCurrentStateHashtable_0 this))
                (jm_unPauseAppBackground_1 this nil))
                (if (eq l_command (HighScoreUtil.jstatic_SUBMIT_TEXTBOX_COMMAND))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Submitted Score" this (JR.lexicalField this 'f_COMMAND_ACTION))
                (if (JR.instanceOf l_displayable 'HighScoreTextBox)
                    (progn
                    (setf l_highScoreTextBox l_displayable)
                    (setf (slot-value l_highScoreTextBox 'f_submitted) t)))
                (jm_setHighScoreSubmitted_1 l_allbinaryGameCanvasRunnableInterface t)
                (jm_commandAction_2 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS) l_displayable))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_DISPLAY_ABOUT))
                (progn
                (jm_process_3 (JR.lexicalField this 'f_aboutCommandProcessor) this (slot-value l_gameCommandsFactory 'f_SET_MENU_DISPLAYABLE) (jm_getAboutCanvas_0 this)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_OPEN_WEB_URL))
                (progn
                (jm_process_3 (JR.lexicalField this 'f_webCommandProcessor) this (slot-value l_gameCommandsFactory 'f_OPEN_WEB_URL) (NullCanvas.jstatic_NULL_CANVAS)))
                (if (eq l_command (slot-value l_gameCommandsFactory 'f_TOGGLE_KEYBOARD))
                (progn
                (setf l_virtualKeyboardEventHandler (VirtualKeyboardEventHandler.jm_getInstance_0))
                (jm_fireEvent_1 l_virtualKeyboardEventHandler (slot-value l_virtualKeyboardEventHandler 'f_SHOW_EVENT)))
                (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) (jm_getLabel_0 l_command) (jm_getLabel_0 (slot-value l_gameCommandsFactory 'f_TOGGLE_FULLSCREEN))) 0)
                (progn
                (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
                (setf l_isFullScreen (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value l_mainFeatureFactory 'f_FULL_SCREEN)))
                (if l_isFullScreen
                    (progn
                    (jm_removeDefault_1 (JR.lexicalField this 'f_features) (slot-value l_mainFeatureFactory 'f_FULL_SCREEN)))
                    (progn
                    (jm_addDefault_1 (JR.lexicalField this 'f_features) (slot-value l_mainFeatureFactory 'f_FULL_SCREEN))))
                (jm_updateFullScreen_0 this)))))))))))))))))))))))))))))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL)) (jm_getLabel_0 l_command))) this (slot-value (JR.lexicalField this 'f_midletStrings) 'f_COMMAND_ACTION) l_e)
            (if (not (eq l_command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_EXIT_COMMAND)))
                (progn
                (jm_exitProgress_1 this nil))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateFullScreen_0) (cl-defgeneric jm_updateFullScreen_0 (this)))
(cl-defmethod jm_updateFullScreen_0 ((this GameMidlet))
  (let (l_mainFeatureFactory l_isFullScreen l_displayable l_canvas)
    (cl-block jreturn
        (setf l_mainFeatureFactory (MainFeatureFactory.jm_getInstance_0))
        (setf l_isFullScreen (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value l_mainFeatureFactory 'f_FULL_SCREEN)))
        (setf l_displayable (jm_getCurrent_0 (jm_getDisplay_0 this)))
        (if (JR.instanceOf l_displayable 'Canvas)
            (progn
            (setf l_canvas l_displayable)
            (jm_setFullScreenMode_1 l_canvas l_isFullScreen))))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameMidlet) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_getInputMappingInstructionsCanvas_0) (cl-defgeneric jm_getInputMappingInstructionsCanvas_0 (this)))
(cl-defmethod jm_getInputMappingInstructionsCanvas_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInputMappingInstructionsCanvas.jnew_2 this (jm_createGameLayerManager_0 this))))))

    
(unless (fboundp 'jm_getInputMappingCanvas_0) (cl-defgeneric jm_getInputMappingCanvas_0 (this)))
(cl-defmethod jm_getInputMappingCanvas_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameInputMappingCanvas.jnew_4 (JR.lexicalField this 'f_abeClientInformation) this (jm_createGameLayerManager_0 this) (jm_getHelpPaintable_0 this))))))

    
(unless (fboundp 'jm_getAboutCanvas_0) (cl-defgeneric jm_getAboutCanvas_0 (this)))
(cl-defmethod jm_getAboutCanvas_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicPaintablesCanvas.jnew_4 this (slot-value (CanvasStrings.jm_getInstance_0) 'f_ABOUT) (jm_createGameLayerManager_0 this) (slot-value (AboutPaintableFactory.jm_getInstance_0) 'f_paintableArray))))))

    
(unless (fboundp 'jm_getHelpPaintable_0) (cl-defgeneric jm_getHelpPaintable_0 (this)))
(cl-defmethod jm_getHelpPaintable_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createHighScoresCanvas_0) (cl-defgeneric jm_createHighScoresCanvas_0 (this)))
(cl-defmethod jm_createHighScoresCanvas_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_startGameCanvasRunnableInterface_0) (cl-defgeneric jm_startGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_startGameCanvasRunnableInterface_0 ((this GameMidlet))
  (let (l_threadFactoryUtil)
    (cl-block jreturn
        (setf l_threadFactoryUtil (ThreadFactoryUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_thread) (jm_getInstanceGameCanvasRunnable_1 l_threadFactoryUtil (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Thread Priority: ") (jm_getPriority_0 (JR.lexicalField this 'f_thread)))) this "startGameCanvasRunnableInterface")
        (jm_setThread_1 (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface) (JR.lexicalField this 'f_thread))
        (jm_start_1 l_threadFactoryUtil (JR.lexicalField this 'f_thread)))))

    
(unless (fboundp 'jm_stopGameCanvasRunnableInterface_0) (cl-defgeneric jm_stopGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_stopGameCanvasRunnableInterface_0 ((this GameMidlet))
  (let (l_gameCanvasRunnableInterface l_progressCanvas)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE))
        (jm_removeAllListeners_0 (GameNotificationEventHandler.jm_getInstance_0))
        (jm_removeAllListeners_0 (ColorChangeEventHandler.jm_getInstance_0))
        (GameEventHandlerUtil.jm_removeAllListeners_0)
        (setf l_gameCanvasRunnableInterface (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface))
        (if (not (eq l_gameCanvasRunnableInterface (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Set Running False: ") (jm_toString_0 l_gameCanvasRunnableInterface))) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE))
            (jm_setRunning_1 l_gameCanvasRunnableInterface nil))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "StopGame - Could Not Stop" this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE))))
        (jm_join_1 (ThreadUtil.jm_getInstance_0) (JR.lexicalField this 'f_thread))
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (if (jm_isFeature_1 (JR.lexicalField this 'f_features) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_LOAD_ALL))
            (progn
            (jm_addNormalPortion_2 l_progressCanvas 50 "Stopped Game Runnable"))
            (progn
            (jm_addNormalPortion_2 l_progressCanvas 50 "Stopped Main Runnable")))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this (slot-value (JR.lexicalField this 'f_gameStrings) 'f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)))))

    
(unless (fboundp 'jm_getGameCanvasRunnableInterface_0) (cl-defgeneric jm_getGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_getGameCanvasRunnableInterface_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface)))))

    
(unless (fboundp 'jm_setGameCanvasRunnableInterface_1) (cl-defgeneric jm_setGameCanvasRunnableInterface_1 (this p1)))
(cl-defmethod jm_setGameCanvasRunnableInterface_1 ((this GameMidlet) l_gameCanvasRunnableInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface) l_gameCanvasRunnableInterface))))

    
(unless (fboundp 'jm_createGameLayerManager_0) (cl-defgeneric jm_createGameLayerManager_0 (this)))
(cl-defmethod jm_createGameLayerManager_0 ((this GameMidlet))
  (let (l_gameInfo)
    (cl-block jreturn
        (setf l_gameInfo (GameInfo.jnew_5 (slot-value (GameTypeFactory.jm_getInstance_0) 'f_SINGLE_PLAYER) (GameMode.jstatic_SERVER) (slot-value (PlayerTypesFactory.jm_getInstance_0) 'f_PLAYER_TYPE_ONE) 1 1))
        (cl-return-from jreturn (AllBinaryGameLayerManager.jnew_3 (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_BLACK) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_WHITE) l_gameInfo)))))

    
(unless (fboundp 'jm_getGameOptionsForm_0) (cl-defgeneric jm_getGameOptionsForm_0 (this)))
(cl-defmethod jm_getGameOptionsForm_0 ((this GameMidlet))
  (let (l_layerManager)
    (cl-block jreturn
        (setf l_layerManager (jm_createGameLayerManager_0 this))
        (cl-return-from jreturn (jm_init_4 (GameOptionsFormFactory.jm_getInstance_0) this "Game Options" (jm_getBackgroundBasicColor_0 l_layerManager) (jm_getForegroundBasicColor_0 l_layerManager))))))

    
(unless (fboundp 'jm_save_0) (cl-defgeneric jm_save_0 (this)))
(cl-defmethod jm_save_0 ((this GameMidlet))
  (let (l_hashtable)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_SAVE))
        (setf l_hashtable (jm_getCurrentStateHashtable_0 this))
        (jm_save_2 (GamePersistanceSingleton.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_hashtable))))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this GameMidlet))
  (let (l_hashtable l_currentHashtable l_enumeration l_key)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getCurrentStateHashtable")
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (if (not (eq (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface) (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))
            (progn
            (setf l_currentHashtable (jm_getCurrentStateHashtable_0 (JR.lexicalField this 'f_allbinaryGameCanvasRunnableInterface)))
            (setf l_enumeration (jm_keys_0 l_currentHashtable))
            (setf l_key nil)
            (cl-block jbreak (while (jm_hasMoreElements_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration)
                    (cl-block jcontinue
                (setf l_key (jm_nextElement_1 (JR.lexicalField this 'f_enumerationUtil) l_enumeration))
                (jm_put_2 l_hashtable l_key (jm_get_1 l_currentHashtable l_key)))))))
        (cl-return-from jreturn l_hashtable))))

    
(unless (fboundp 'jm_setLoadGameForm_1) (cl-defgeneric jm_setLoadGameForm_1 (this p1)))
(cl-defmethod jm_setLoadGameForm_1 ((this GameMidlet) l_loadGameForm)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_loadGameForm) l_loadGameForm))))

    
(unless (fboundp 'jm_getLoadGameForm_0) (cl-defgeneric jm_getLoadGameForm_0 (this)))
(cl-defmethod jm_getLoadGameForm_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_loadGameForm)))))

    
(unless (fboundp 'jm_setResized_1) (cl-defgeneric jm_setResized_1 (this p1)))
(cl-defmethod jm_setResized_1 ((this GameMidlet) l_resized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resized) l_resized))))

    
(unless (fboundp 'jm_isResized_0) (cl-defgeneric jm_isResized_0 (this)))
(cl-defmethod jm_isResized_0 ((this GameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resized)))))

    
(unless (fboundp 'jm_isDemoLoading_0) (cl-defgeneric jm_isDemoLoading_0 (this)))
(cl-defmethod jm_isDemoLoading_0 ((this GameMidlet))
  (let (l_displayable l_demoCanvas)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_startedBefore)
            (progn
            (cl-return-from jreturn nil)))
        (setf l_displayable (jm_getCurrent_0 (jm_getDisplay_0 this)))
        (if (JR.instanceOf l_displayable 'DemoCanvas)
            (progn
            (setf l_demoCanvas l_displayable)
            (if (jm_isDemoLoading_0 l_demoCanvas)
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "GameMidlet" "ProgressMidlet")
(JR.inheritStatics "GameMidlet" "CommandListener")


(JR.classPackage "GameMidlet" "org.allbinary.game.midlet")

