;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass NullRTSLayer (NullPathFindingLayer)
  ())

(JR.registerInterfaces (quote NullRTSLayer) (quote (RTSPlayerLayerInterface )))

(defvar NullRTSLayer.jcell_NULL_RTS_LAYER :jnone)
(defun NullRTSLayer.jstatic_NULL_RTS_LAYER ()
  (when (eq NullRTSLayer.jcell_NULL_RTS_LAYER :jnone) (setq NullRTSLayer.jcell_NULL_RTS_LAYER nil) (setq NullRTSLayer.jcell_NULL_RTS_LAYER (NullRTSLayer.jnew_0)))
  NullRTSLayer.jcell_NULL_RTS_LAYER)
(defun NullRTSLayer.jset_NULL_RTS_LAYER (value) (setq NullRTSLayer.jcell_NULL_RTS_LAYER value))
(gv-define-simple-setter NullRTSLayer.jstatic_NULL_RTS_LAYER NullRTSLayer.jset_NULL_RTS_LAYER)

(defun NullRTSLayer.jnew_0 ()
  (let ((this (make-instance 'NullRTSLayer)))
    (NullRTSLayer.jinit_0 this)
    this))

(defun NullRTSLayer.jinit_0 (this)
  (JR.superInit "NullPathFindingLayer" 0 this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this NullRTSLayer) l_layerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGameNotificationHud_0) (cl-defgeneric jm_getGameNotificationHud_0 (this)))
(cl-defmethod jm_getGameNotificationHud_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentScrollSelectionForm_0) (cl-defgeneric jm_getCurrentScrollSelectionForm_0 (this)))
(cl-defmethod jm_getCurrentScrollSelectionForm_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setCurrentScrollSelectionForm_1) (cl-defgeneric jm_setCurrentScrollSelectionForm_1 (this p1)))
(cl-defmethod jm_setCurrentScrollSelectionForm_1 ((this NullRTSLayer) l_currentScrollSelectionForm)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getBuildingScrollSelectionForm_0) (cl-defgeneric jm_getBuildingScrollSelectionForm_0 (this)))
(cl-defmethod jm_getBuildingScrollSelectionForm_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (cl-defgeneric jm_getPlayerGameInput_0 (this)))
(cl-defmethod jm_getPlayerGameInput_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this NullRTSLayer) l_eventObject)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_onDestroyed_1) (cl-defgeneric jm_onDestroyed_1 (this p1)))
(cl-defmethod jm_onDestroyed_1 ((this NullRTSLayer) l_destroyedEvent)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this NullRTSLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCapital_0) (cl-defgeneric jm_getCapital_0 (this)))
(cl-defmethod jm_getCapital_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSFormInput_0) (cl-defgeneric jm_getRTSFormInput_0 (this)))
(cl-defmethod jm_getRTSFormInput_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullRTSFormInputFactory.jm_getInstance_0)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this NullRTSLayer) l_sound)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPlayerOwnedRTSLayers_0) (cl-defgeneric jm_getPlayerOwnedRTSLayers_0 (this)))
(cl-defmethod jm_getPlayerOwnedRTSLayers_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (cl-defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(cl-defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this NullRTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullRTSLayer" "NullPathFindingLayer")
(JR.inheritStatics "NullRTSLayer" "RTSPlayerLayerInterface")


(JR.classPackage "NullRTSLayer" "org.allbinary.game.layer")

