;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.input.form

(defclass BuildingRTSFormInput (RTSFormInput)
  ((f_isUnitProducer :initform nil)
   (f_buildOnPathGameNotificationEvent :initform nil)
   (f_spotTakenGameNotificationEvent :initform nil)
   (f_selectBuildSpotGameNotificationEvent :initform nil)
   (f_roadCollisionGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_buildingCollisionGameNotificationEvent :initform nil)
   (f_structureToCloseCollisionGameNotificationEvent :initform nil)
   (f_buildingGameNotificationEvent :initform nil)
   (f_mapEdgeGameNotificationEvent :initform nil)
   (f_dropCellPositionHistory :initform nil)))

    
(defun BuildingRTSFormInput.jnew_2 (l_groupInterface l_isUnitProducer)
  (let ((this (make-instance 'BuildingRTSFormInput)))
    (BuildingRTSFormInput.jinit_2 this l_groupInterface l_isUnitProducer)
    this))

(defun BuildingRTSFormInput.jinit_2 (this l_groupInterface l_isUnitProducer)
  (let (l_smallIntegerSingletonFactory l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this l_groupInterface)
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_dropCellPositionHistory) (DropCellPositionHistory.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_isUnitProducer) l_isUnitProducer)
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_buildOnPathGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILD_ON_PATH) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_spotTakenGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SPOT_TAKEN) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_selectBuildSpotGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SELECT_BUILD_SPOT) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_roadCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_ROAD_COLLISION) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING_COLLISION) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_structureToCloseCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_STRUCTURE_TO_CLOSE) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_buildingGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_mapEdgeGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_MAP_EDGE) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_PINK) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this BuildingRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_buildOnPathGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_spotTakenGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_selectBuildSpotGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_roadCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_structureToCloseCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_buildingGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_mapEdgeGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_processGameSpecific_5) (cl-defgeneric jm_processGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processGameSpecific_5 ((this BuildingRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_itemIndex)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_process_1) this l_layerManager)
        (jm_buildFromMotionInput_4 this l_rtsPlayerLayerInterface l_layerManager l_item l_itemIndex)))))

    
(unless (fboundp 'jm_isPositionBlocked_0) (cl-defgeneric jm_isPositionBlocked_0 (this)))
(cl-defmethod jm_isPositionBlocked_0 ((this BuildingRTSFormInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isCellPositionWithDrop_1 (JR.lexicalField this 'f_dropCellPositionHistory) (jm_getSelectedGeographicCellPosition_0 this))))))

    
(unless (fboundp 'jm_isDemoLocked_1) (cl-defgeneric jm_isDemoLocked_1 (this p1)))
(cl-defmethod jm_isDemoLocked_1 ((this BuildingRTSFormInput) l_item)
  (let (l_factoryItem l_layerInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_factoryItem l_item)
        (setf l_layerInterfaceFactoryInterface (jm_getLayerInterfaceFactoryInterface_0 l_factoryItem))
        (if (and (jm_isLocked_0 (LockedUtil.jm_getInstance_0)) (jm_isDemoLocked_0 l_layerInterfaceFactoryInterface))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_buildFromMotionInput_4) (cl-defgeneric jm_buildFromMotionInput_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_buildFromMotionInput_4 ((this BuildingRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_item l_itemIndex)
  (let (l_commonStrings l_geographicMapCompositeInterface l_geographicMapInterface l_geographicMapCellPosition l_geographicMapCellType l_raceTrackGeographicMapCellTypeFactory l_positionedLayer l_cellPoint l_rtsLayer)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this "buildFromMotionInput")
        (if (null l_layerManager)
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (setf l_geographicMapCompositeInterface l_layerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (if (jm_isDemoLocked_1 this l_item)
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (jm_fireWithColor_1 (LockedFeatureNotificationUtil.jm_getInstance_0) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
            (cl-return-from jreturn)))
        (setf l_geographicMapCellPosition (jm_getSelectedGeographicCellPosition_0 this))
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (if (not (jm_isPositionBlocked_0 this))
                (progn
                (setf l_geographicMapCellType (jm_getCellTypeAt_1 l_geographicMapInterface l_geographicMapCellPosition))
                (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_geographicMapInterface))
                (if (not (jm_isPath_1 l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellType))
                    (progn
                    (if (eq (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
                        (progn
                        (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (jm_getInstance_3 this l_layerManager l_item l_geographicMapCellPosition)))
                        (progn
                        (setf l_positionedLayer (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex))
                        (setf l_cellPoint (jm_getPoint_0 l_geographicMapCellPosition))
                        (jm_setPosition_3 l_positionedLayer (jm_getX_0 l_cellPoint) (jm_getY_0 l_cellPoint) (jm_getZ_0 l_cellPoint))
                        (jm_update_1 (slot-value l_positionedLayer 'f_geographicMapCellPositionAreaBase) l_geographicMapInterface)))
                    (setf l_rtsLayer (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex))
                    (jm_attemptBuild_4 this l_rtsPlayerLayerInterface l_layerManager l_rtsLayer l_itemIndex))
                    (progn
                    (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                    (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                        (progn
                        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_buildOnPathGameNotificationEvent)))))))
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_spotTakenGameNotificationEvent)))))))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_selectBuildSpotGameNotificationEvent)))))))))

    
(unless (fboundp 'jm_attemptBuild_4) (cl-defgeneric jm_attemptBuild_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_attemptBuild_4 ((this BuildingRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_layerInterface l_itemIndex)
  (let (l_geographicMapCellPositionArea l_occupyList l_geographicMapCellType l_geographicMapCompositeInterface l_geographicMapInterface l_raceTrackGeographicMapCellTypeFactory l_index l_cost l_capital l_stringBuffer)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Layer: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_layerInterface))) this "attemptBuild")
        (setf l_geographicMapCellPositionArea (slot-value l_layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (if (not (jm_isBuildAttemptValid_2 this l_rtsPlayerLayerInterface l_layerInterface))
            (progn
            (cl-return-from jreturn nil)))
        (setf l_geographicMapCellType nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_occupyList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_geographicMapCompositeInterface l_layerManager)
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (setf l_geographicMapCellType (jm_getCellTypeAt_1 l_geographicMapInterface (jm_get_1 l_occupyList l_index)))
            (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_geographicMapInterface))
            (if (jm_isPath_1 l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellType)
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_roadCollisionGameNotificationEvent))))
                (cl-return-from jreturn nil))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf l_cost (jm_getCost_0 l_layerInterface))
        (setf l_capital (jm_getCapital_0 l_rtsPlayerLayerInterface))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Trying to Build: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_layerInterface))
        (jm_append_1 l_stringBuffer " for: $")
        (jm_appendint_1 l_stringBuffer l_cost)
        (jm_append_1 l_stringBuffer " with ")
        (jm_appendint_1 l_stringBuffer (jm_getTotalMoney_0 l_capital))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "attemptBuild")
        (if (<= l_cost (jm_getTotalMoney_0 l_capital))
            (progn
            (jm_construct_1 l_layerInterface l_rtsPlayerLayerInterface)
            (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (jm_removeMoney_1 l_capital l_cost)
            (jm_add_3 this l_rtsPlayerLayerInterface l_layerManager l_layerInterface)
            (cl-return-from jreturn t))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_noMoneyGameNotificationEvent))))
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isBuildAttemptValid_2) (cl-defgeneric jm_isBuildAttemptValid_2 (this p1 p2)))
(cl-defmethod jm_isBuildAttemptValid_2 ((this BuildingRTSFormInput) l_rtsPlayerLayerInterface l_layerInterface)
  (let (l_geographicMapCellPositionArea l_occupyList)
    (cl-block jreturn
        (setf l_geographicMapCellPositionArea (slot-value l_layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (if (jm_anyCellPositionWithDrop_1 (JR.lexicalField this 'f_dropCellPositionHistory) l_occupyList)
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent))))
            (cl-return-from jreturn nil)))
        (if (and (JR.lexicalField this 'f_isUnitProducer) (jm_anyCellPositionWithDrop_1 (JR.lexicalField this 'f_dropCellPositionHistory) (jm_getSurroundingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea)))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_structureToCloseCollisionGameNotificationEvent))))
            (cl-return-from jreturn nil))
            (progn
            (if (jm_isSurroundingCellsOffMap_1 this l_layerInterface)
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_mapEdgeGameNotificationEvent))))
                (cl-return-from jreturn nil)))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this BuildingRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_layerInterface)
  (let (l_geographicMapCellPositionArea l_occupyList l_rtsPlayerGameInput)
    (cl-block jreturn
        (setf l_geographicMapCellPositionArea (slot-value l_layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (jm_addAll_2 (JR.lexicalField this 'f_dropCellPositionHistory) l_occupyList l_layerInterface)
        (setf l_rtsPlayerGameInput (jm_getPlayerGameInput_0 l_rtsPlayerLayerInterface))
        (jm_setSelectedRTSLayer_2 l_rtsPlayerGameInput l_layerInterface (jm_getSelectedGeographicCellPosition_0 this))
        (jm_append_1 l_layerManager l_layerInterface)
        (jm_add_1 l_rtsPlayerLayerInterface (BuildingSound.jm_getInstance_0))
        (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
            (progn
            (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_buildingGameNotificationEvent)))))))

    
(unless (fboundp 'jm_isSurroundingCellsOffMap_1) (cl-defgeneric jm_isSurroundingCellsOffMap_1 (this p1)))
(cl-defmethod jm_isSurroundingCellsOffMap_1 ((this BuildingRTSFormInput) l_layerInterface)
  (let (l_geographicMapCellPositionArea l_occupyList l_surroundList l_occupySize l_surroundSize l_stringBuffer l_isSurroundOffMap)
    (cl-block jreturn
        (setf l_geographicMapCellPositionArea (slot-value l_layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (setf l_surroundList (jm_getSurroundingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (setf l_occupySize (jm_size_0 l_occupyList))
        (setf l_surroundSize (jm_size_0 l_surroundList))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "occupySize: ")
        (jm_appendint_1 l_stringBuffer l_occupySize)
        (jm_append_1 l_stringBuffer " surroundSize: ")
        (jm_appendint_1 l_stringBuffer l_surroundSize)
        (jm_append_1 l_stringBuffer " surroundList: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) l_surroundList))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isSurroundingCellsOffMap")
        (setf l_isSurroundOffMap nil)
        (if (and (= l_occupySize 1) (/= l_surroundSize 8))
            (progn
            (setf l_isSurroundOffMap t))
            (if (and (= l_occupySize 4) (/= l_surroundSize 12))
            (progn
            (setf l_isSurroundOffMap t))))
        (if (or (= l_occupySize 0) l_isSurroundOffMap)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))
(JR.inheritStatics "BuildingRTSFormInput" "RTSFormInput")


(JR.classPackage "BuildingRTSFormInput" "org.allbinary.game.input.form")

