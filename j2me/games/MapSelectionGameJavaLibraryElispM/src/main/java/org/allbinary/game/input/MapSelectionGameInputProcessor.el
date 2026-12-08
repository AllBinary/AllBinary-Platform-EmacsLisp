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
;;;; package org.allbinary.game.input

(defclass MapSelectionGameInputProcessor (Processor)
  ((f_logUtil :initform nil)
   (f_gameCanvas :initform nil)
   (f_raceTrackGeographicMapInterfaceFactoryInterface :initform nil)
   (f_preGameSelectorPaintable :initform nil)
   (f_inputTimeHelper :initform nil)
   (f_playerGameInput :initform nil)
   (f_lockedIndex :initform 0)
   (f_abRunnable :initform nil)))

(JR.registerInterfaces (quote MapSelectionGameInputProcessor) (quote (GameInputProcessorInterface PlayerGameInputCompositeInterface )))

(defclass MapSelectionGameInputProcessor_MapSelectionRunnable (ABRunnable)
  ((f_inputProcessor :initform nil)))

        
(defun MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 (l_inputProcessor)
  (let ((this (make-instance 'MapSelectionGameInputProcessor_MapSelectionRunnable)))
    (JR.rememberOuter this)
    (MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 this l_inputProcessor)
    this))

(defun MapSelectionGameInputProcessor_MapSelectionRunnable.jinit_1 (this l_inputProcessor)
  (JR.superInit "ABRunnable" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_inputProcessor) l_inputProcessor)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this MapSelectionGameInputProcessor_MapSelectionRunnable))
  (let (l_track l_wave l_logUtil l_commonStrings)
    (cl-block jreturn
            (condition-case jcaught (progn
                (jm_setRunning_1 this t)
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
                (setf l_track (JR.i32 (+ (jm_getSelectedIndex_0 (jm_getPreGameSelectionForm_0 (slot-value (JR.lexicalField this 'f_inputProcessor) 'f_preGameSelectorPaintable))) 1)))
                (setf l_wave (jm_getFirstWaveWithTrack_1 (slot-value (JR.lexicalField this 'f_inputProcessor) 'f_raceTrackGeographicMapInterfaceFactoryInterface) l_track))
                (jm_setCurrentLevel_1 (jm_getGameInfo_0 (jm_getLayerManager_0 (slot-value (JR.lexicalField this 'f_inputProcessor) 'f_gameCanvas))) l_wave)
                (jm_buildGameInit_1 (slot-value (JR.lexicalField this 'f_inputProcessor) 'f_gameCanvas) nil)
                (jm_removeListener_1 (GameKeyEventHandler.jm_getInstance_0) (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_inputProcessor)))
                (jm_setRunning_1 this nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_setRunning_1 this nil)
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "MapSelectionGameInputProcessor_MapSelectionRunnable" "ABRunnable")


    
(defun MapSelectionGameInputProcessor.jnew_4 (l_gameCanvas l_raceTrackGeographicMapInterfaceFactoryInterface l_mapSelectorPaintable l_lockedIndex)
  (let ((this (make-instance 'MapSelectionGameInputProcessor)))
    (MapSelectionGameInputProcessor.jinit_4 this l_gameCanvas l_raceTrackGeographicMapInterfaceFactoryInterface l_mapSelectorPaintable l_lockedIndex)
    this))

(defun MapSelectionGameInputProcessor.jinit_4 (this l_gameCanvas l_raceTrackGeographicMapInterfaceFactoryInterface l_mapSelectorPaintable l_lockedIndex)
  (JR.superInit "Processor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_inputTimeHelper) (TimeDelayHelper.jnew_1 650))
    
    
    (setf (slot-value this 'f_abRunnable) (let ((*JR.enclosingInstance* this)) (MapSelectionGameInputProcessor_MapSelectionRunnable.jnew_1 this)))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)
        (setf (JR.lexicalField this 'f_raceTrackGeographicMapInterfaceFactoryInterface) l_raceTrackGeographicMapInterfaceFactoryInterface)
        (setf (JR.lexicalField this 'f_preGameSelectorPaintable) l_mapSelectorPaintable)
        (setf (JR.lexicalField this 'f_playerGameInput) (GameInputProcessorComposite.jnew_2 "Map Selection" this))
        (setf (JR.lexicalField this 'f_lockedIndex) l_lockedIndex)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this MapSelectionGameInputProcessor))
  (let ()
    (cl-block jreturn
        (jm_update_0 (jm_getPlayerGameInput_0 this)))))

    
(unless (fboundp 'jm_onInput_1) (cl-defgeneric jm_onInput_1 (this p1)))
(cl-defmethod jm_onInput_1 ((this MapSelectionGameInputProcessor) l_list)
  (let (l_size l_anyType l_key l_selectedIndex l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 l_list l_index))
            (setf l_key (GameKeyEventUtil.jm_getKey_1 l_anyType))
            (if (or (or (or (= l_key (Canvas.jstatic_LEFT)) (= l_key (Canvas.jstatic_RIGHT))) (= l_key (Canvas.jstatic_UP))) (= l_key (Canvas.jstatic_DOWN)))
                (progn
                (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_inputTimeHelper))
                    (progn
                    (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
                    (jm_processInputKey_1 (jm_getPreGameSelectionForm_0 (JR.lexicalField this 'f_preGameSelectorPaintable)) l_key)
                    (cl-return-from jbreak))))
                (if (= l_key (Canvas.jstatic_KEY_NUM0))
                (progn
                (setf l_selectedIndex (jm_getSelectedIndex_0 (jm_getPreGameSelectionForm_0 (JR.lexicalField this 'f_preGameSelectorPaintable))))
                (if (or (< l_selectedIndex (JR.lexicalField this 'f_lockedIndex)) (not (jm_isLocked_0 (LockedUtil.jm_getInstance_0))))
                    (progn
                    (if (not (jm_isRunning_0 (JR.lexicalField this 'f_abRunnable)))
                        (progn
                        (jm_setRunning_1 (JR.lexicalField this 'f_abRunnable) t)
                        (jm_processThread_1 (ThreadObjectUtil.jm_getInstance_0) (JR.lexicalField this 'f_abRunnable))))
                    (cl-return-from jbreak))
                    (progn
                    (jm_fire_0 (LockedFeatureNotificationUtil.jm_getInstance_0)))))))
            (jm_clear_0 l_list))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this MapSelectionGameInputProcessor) l_layerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this MapSelectionGameInputProcessor))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this MapSelectionGameInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 this)))))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (cl-defgeneric jm_getPlayerGameInput_0 (this)))
(cl-defmethod jm_getPlayerGameInput_0 ((this MapSelectionGameInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerGameInput)))))
(JR.inheritStatics "MapSelectionGameInputProcessor" "Processor")
(JR.inheritStatics "MapSelectionGameInputProcessor" "GameInputProcessorInterface")
(JR.inheritStatics "MapSelectionGameInputProcessor" "PlayerGameInputCompositeInterface")


(JR.classPackage "MapSelectionGameInputProcessor" "org.allbinary.game.input")

