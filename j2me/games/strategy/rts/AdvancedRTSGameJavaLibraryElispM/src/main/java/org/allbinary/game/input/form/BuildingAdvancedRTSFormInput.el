;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.form

(defclass BuildingAdvancedRTSFormInput (BuildingRTSFormInput)
  ((f_atLeastOneHouseGameNotificationEvent :initform nil)
   (f_BUILD_BUILDING_RTS_LAYER_EVENT :initform nil)))

    
(defun BuildingAdvancedRTSFormInput.jnew_2 (l_groupInterface l_isUnitProducer)
  (let ((this (make-instance 'BuildingAdvancedRTSFormInput)))
    (BuildingAdvancedRTSFormInput.jinit_2 this l_groupInterface l_isUnitProducer)
    this))

(defun BuildingAdvancedRTSFormInput.jinit_2 (this l_groupInterface l_isUnitProducer)
  (let (l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "BuildingRTSFormInput" 2 this l_groupInterface l_isUnitProducer)
    
    (setf (slot-value this 'f_BUILD_BUILDING_RTS_LAYER_EVENT) (RTSLayerEvent.jnew_1 (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))) nil)
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_atLeastOneHouseGameNotificationEvent) (GameNotificationEvent.jnew_5 this "Build At Least One House First" (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this BuildingAdvancedRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (JR.superCall (quote BuildingRTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_atLeastOneHouseGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_isPositionBlocked_0) (cl-defgeneric jm_isPositionBlocked_0 (this)))
(cl-defmethod jm_isPositionBlocked_0 ((this BuildingAdvancedRTSFormInput))
  (let ()
    (cl-block jreturn
        (if (or (jm_isCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) (jm_getSelectedGeographicCellPosition_0 this)) (jm_isCellPositionWithDrop_1 (WaypointCellPositionHistory.jm_getInstance_0) (jm_getSelectedGeographicCellPosition_0 this)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isBuildAttemptValid_2) (cl-defgeneric jm_isBuildAttemptValid_2 (this p1 p2)))
(cl-defmethod jm_isBuildAttemptValid_2 ((this BuildingAdvancedRTSFormInput) l_rtsPlayerLayerInterface l_layerInterface)
  (if (or (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'RTSLayer) (not (JR.instanceOf l_layerInterface 'RTSLayer)))) (cl-call-next-method)
  (let (l_advancedRTSPlayerLayerInterface l_advancedPlayerOwnedRTSLayers l_totalHouses)
    (cl-block jreturn
        (setf l_advancedRTSPlayerLayerInterface l_rtsPlayerLayerInterface)
        (setf l_advancedPlayerOwnedRTSLayers (jm_getAdvancedPlayerOwnedRTSLayers_0 l_advancedRTSPlayerLayerInterface))
        (setf l_totalHouses (jm_size_0 (jm_getHouseList_0 l_advancedPlayerOwnedRTSLayers)))
        (if (and (< l_totalHouses 1) (< (jm_indexOf_1 (jm_getName_0 l_layerInterface) " House") 0))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_atLeastOneHouseGameNotificationEvent))))
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn (JR.superCall (quote BuildingRTSFormInput) (function jm_isBuildAttemptValid_2) this l_rtsPlayerLayerInterface l_layerInterface))))))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this BuildingAdvancedRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_layerInterface)
  (if (or (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_layerInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'RTSLayer) (not (JR.instanceOf l_layerInterface 'RTSLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setRtsLayer_1 (JR.lexicalField this 'f_BUILD_BUILDING_RTS_LAYER_EVENT) l_layerInterface)
        (jm_fireEvent_1 (BuildingEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_BUILD_BUILDING_RTS_LAYER_EVENT))
        (if (jm_isLocalPlayer_0 l_rtsPlayerLayerInterface)
            (progn
            (jm_fireEvent_1 (LocalPlayerBuildingEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_BUILD_BUILDING_RTS_LAYER_EVENT))))
        (JR.superCall (quote BuildingRTSFormInput) (function jm_add_3) this l_rtsPlayerLayerInterface l_layerManager l_layerInterface)))))
(JR.inheritStatics "BuildingAdvancedRTSFormInput" "BuildingRTSFormInput")


(JR.classPackage "BuildingAdvancedRTSFormInput" "org.allbinary.game.input.form")

