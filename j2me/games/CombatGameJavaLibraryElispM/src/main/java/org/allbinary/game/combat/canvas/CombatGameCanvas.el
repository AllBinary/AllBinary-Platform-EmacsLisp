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
;;;; package org.allbinary.game.combat.canvas

(defclass CombatGameCanvas (AllBinaryGameCanvas)
  ())

(defvar CombatGameCanvas.jcell_basicLayerProcessor :jnone)
(defun CombatGameCanvas.jstatic_basicLayerProcessor ()
  (when (eq CombatGameCanvas.jcell_basicLayerProcessor :jnone) (setq CombatGameCanvas.jcell_basicLayerProcessor nil) (setq CombatGameCanvas.jcell_basicLayerProcessor (JR.newArray nil 0)))
  CombatGameCanvas.jcell_basicLayerProcessor)
(defun CombatGameCanvas.jset_basicLayerProcessor (value) (setq CombatGameCanvas.jcell_basicLayerProcessor value))
(gv-define-simple-setter CombatGameCanvas.jstatic_basicLayerProcessor CombatGameCanvas.jset_basicLayerProcessor)

    
(defun CombatGameCanvas.jnew_5 (l_cmdListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
  (let ((this (make-instance 'CombatGameCanvas)))
    (CombatGameCanvas.jinit_5 this l_cmdListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
    this))

(defun CombatGameCanvas.jinit_5 (this l_cmdListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameCanvas" 5 this l_cmdListener l_gameLayerManager l_highScoresFactoryInterface l_gameInitializationInterfaceFactoryInterface l_buffered) nil)))
  this)

    
(unless (fboundp 'jm_CombatGameCanvas_init_0) (cl-defgeneric jm_CombatGameCanvas_init_0 (this)))
(cl-defmethod jm_CombatGameCanvas_init_0 ((this CombatGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_init_1 (DestroyEventCircularStaticPool.jm_getInstance_0) this)
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Destroy Events"))))

    
(unless (fboundp 'jm_initApp_1) (cl-defgeneric jm_initApp_1 (this p1)))
(cl-defmethod jm_initApp_1 ((this CombatGameCanvas) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (jm_CombatGameCanvas_init_0 this)
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_initApp_1) this l_abeClientInformation))))

    
(unless (fboundp 'jm_initConfigurablePortion_1) (cl-defgeneric jm_initConfigurablePortion_1 (this p1)))
(cl-defmethod jm_initConfigurablePortion_1 ((this CombatGameCanvas) l_portion)
  (let (l_features l_gameFeatureFactory)
    (cl-block jreturn
        (DestroyedLayerProcessor.jm_init_0)
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) l_portion "Basic Processors")
        (setf l_features (Features.jm_getInstance_0))
        (setf l_gameFeatureFactory (GameFeatureFactory.jm_getInstance_0))
        (if (and (jm_isFeature_1 l_features (slot-value l_gameFeatureFactory 'f_DROPPED_ITEMS)) (jm_isFeature_1 l_features (slot-value l_gameFeatureFactory 'f_DROPPED_ITEMS_FROM_DEATH)))
            (progn
            (setf (CombatGameCanvas.jstatic_basicLayerProcessor) (JR.newArray nil 2))
            (setf (aref (CombatGameCanvas.jstatic_basicLayerProcessor) 0) (DestroyedLayerProcessor.jm_getInstance_0))
            (setf (aref (CombatGameCanvas.jstatic_basicLayerProcessor) 1) (DropLayerProcessor.jm_getInstance_0)))
            (progn
            (setf (CombatGameCanvas.jstatic_basicLayerProcessor) (JR.newArray nil 1))
            (setf (aref (CombatGameCanvas.jstatic_basicLayerProcessor) 0) (DestroyedLayerProcessor.jm_getInstance_0)))))))

    
(unless (fboundp 'jm_processPlayingGame_0) (cl-defgeneric jm_processPlayingGame_0 (this)))
(cl-defmethod jm_processPlayingGame_0 ((this CombatGameCanvas))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_processPlayingGame_0) this)
        (progn
            (setf l_index (length (CombatGameCanvas.jstatic_basicLayerProcessor)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_process_1 (aref (CombatGameCanvas.jstatic_basicLayerProcessor) l_index) (JR.lexicalField this 'f_gameLayerManager)))))))))

    
(unless (fboundp 'jm_cleanupGame_0) (cl-defgeneric jm_cleanupGame_0 (this)))
(cl-defmethod jm_cleanupGame_0 ((this CombatGameCanvas))
  (let (l_index)
    (cl-block jreturn
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_cleanupGame_0) this)
        (progn
            (setf l_index (length (CombatGameCanvas.jstatic_basicLayerProcessor)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_clear_0 (jm_getList_0 (aref (CombatGameCanvas.jstatic_basicLayerProcessor) l_index)))))))
        (jm_clear_0 (GroupLayerManagerListener.jm_getInstance_0))
        (jm_log_0 (GroupLayerManagerListener.jm_getInstance_0))
        (jm_removeAllListeners_0 (DestroyedEventHandler.jm_getInstance_0))
        (jm_cleanupManager_0 this))))

    
(unless (fboundp 'jm_cleanupManager_0) (cl-defgeneric jm_cleanupManager_0 (this)))
(cl-defmethod jm_cleanupManager_0 ((this CombatGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_cleanup_0 (JR.lexicalField this 'f_gameLayerManager)))))
(JR.inheritStatics "CombatGameCanvas" "AllBinaryGameCanvas")


(JR.classPackage "CombatGameCanvas" "org.allbinary.game.combat.canvas")

