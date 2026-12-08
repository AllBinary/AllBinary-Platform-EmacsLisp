;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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

(defclass WaypointRTSFormInput (RTSFormInput)
  ((f_WAYPOINT_EVENT :initform nil)
   (f_dragToSpotGameNotificationEvent :initform nil)
   (f_spotTakenGameNotificationEvent :initform nil)
   (f_buildingCollisionGameNotificationEvent :initform nil)
   (f_roadCollisionGameNotificationEvent :initform nil)
   (f_newWaypointGameNotificationEvent :initform nil)
   (f_noMoneyGameNotificationEvent :initform nil)
   (f_isPrimaryWaypointCreator :initform nil)
   (f_stickyAssociatedRtsLayer :initform nil)))

    
(defun WaypointRTSFormInput.jnew_2 (l_groupInterface l_isPrimaryWaypointCreator)
  (let ((this (make-instance 'WaypointRTSFormInput)))
    (WaypointRTSFormInput.jinit_2 this l_groupInterface l_isPrimaryWaypointCreator)
    this))

(defun WaypointRTSFormInput.jinit_2 (this l_groupInterface l_isPrimaryWaypointCreator)
  (let (l_smallIntegerSingletonFactory l_basicColorFactory)
    (cl-block jreturn
        (progn (JR.superInit "RTSFormInput" 1 this l_groupInterface)
    (setf (slot-value this 'f_WAYPOINT_EVENT) (RTSLayerEvent.jnew_1 (NullRTSLayer.jstatic_NULL_RTS_LAYER)))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_stickyAssociatedRtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)) nil)
        (setf (JR.lexicalField this 'f_isPrimaryWaypointCreator) l_isPrimaryWaypointCreator)
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf l_basicColorFactory (BasicColorFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_dragToSpotGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_DRAG_TO_SPOT) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_spotTakenGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_SPOT_TAKEN) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_BUILDING_COLLISION) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_roadCollisionGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_ROAD_COLLISION) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_newWaypointGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NEW_WAYPOINT) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
        (setf (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (RTSGameStrings.jm_getInstance_0) 'f_NO_MONEY) (jm_getAt_1 l_smallIntegerSingletonFactory 2) (slot-value l_basicColorFactory 'f_WHITE) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this WaypointRTSFormInput) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_dragToSpotGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_spotTakenGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_roadCollisionGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_newWaypointGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_noMoneyGameNotificationEvent) (jm_getForegroundBasicColor_0 l_geographicMapInterface))))))

    
(unless (fboundp 'jm_processAtPoint_4) (cl-defgeneric jm_processAtPoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processAtPoint_4 ((this WaypointRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_point)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_point 'GPoint)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_allBinaryTiledLayer l_x l_y l_geographicMapCellPosition)
    (cl-block jreturn
        (JR.superCall (quote RTSFormInput) (function jm_process_1) this l_layerManager)
        (if (or (jm_isStickyItemSelected_0 this) (eq l_associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (and (jm_isStickyItemSelected_0 this) (eq l_associatedRtsLayer (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
                (progn
                (setf l_geographicMapCompositeInterface l_layerManager)
                (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
                (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
                (setf l_x (JR.i32 (+ (jm_getX_0 l_point) (jm_getXP_0 l_allBinaryTiledLayer))))
                (setf l_y (JR.i32 (+ (jm_getY_0 l_point) (jm_getYP_0 l_allBinaryTiledLayer))))
                (setf l_geographicMapCellPosition (jm_getCellPositionAtXY_2 l_geographicMapInterface l_x l_y))
                (jm_processCellPosition_3 this l_rtsPlayerLayerInterface l_layerManager l_geographicMapCellPosition))
                (progn
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_dragToSpotGameNotificationEvent)))))))
            (progn
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_spotTakenGameNotificationEvent))))))))))

    
(unless (fboundp 'jm_processCellPosition_3) (cl-defgeneric jm_processCellPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_processCellPosition_3 ((this WaypointRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_geographicMapCellPosition)
  (let (l_itemIndex l_cellPoint l_rtsLayer l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (setf l_itemIndex (jm_getSelectedStickyItemIndex_0 this))
        (if (eq (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
            (progn
            (setf (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) (jm_getInstance_3 this l_layerManager (jm_getSelectedStickyItem_0 this) l_geographicMapCellPosition)))
            (progn
            (setf l_cellPoint (jm_getPoint_0 l_geographicMapCellPosition))
            (setf l_rtsLayer (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex))
            (jm_setPosition_3 l_rtsLayer (jm_getX_0 l_cellPoint) (jm_getY_0 l_cellPoint) (jm_getZP_0 l_rtsLayer))
            (setf l_geographicMapCompositeInterface (slot-value l_rtsLayer 'f_allBinaryGameLayerManagerP))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (jm_update_1 (slot-value l_rtsLayer 'f_geographicMapCellPositionAreaBase) l_geographicMapInterface)))
        (jm_attemptBuild_4 this l_rtsPlayerLayerInterface l_layerManager (aref (JR.lexicalField this 'f_newUnconstructedRTSLayerInterfaceArray) l_itemIndex) l_itemIndex))))

    
(unless (fboundp 'jm_processStickyGameSpecific_5) (cl-defgeneric jm_processStickyGameSpecific_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_processStickyGameSpecific_5 ((this WaypointRTSFormInput) l_associatedRtsLayer l_rtsPlayerLayerInterface l_layerManager l_item l_index)
  (if (or (and l_associatedRtsLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableDestroyableDamageableLayer) (not (JR.instanceOf l_associatedRtsLayer 'CollidableDestroyableDamageableLayer))) (and l_layerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_layerManager 'AllBinaryLayerManager))) (and l_item (with-no-warnings (cl-next-method-p)) (cl-find-class 'ABCustomItem) (not (JR.instanceOf l_item 'ABCustomItem)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Set Sticking Item: " (JR.str l_item)) this "processSticky")
        (jm_setSelectedStickyItem_1 this l_item)
        (jm_setSelectedStickyItemIndex_1 this l_index)
        (jm_setStickyItemSelected_1 this t)
        (setf (JR.lexicalField this 'f_stickyAssociatedRtsLayer) l_associatedRtsLayer)
        (jm_put_2 (jm_getHashtable_0 this) (Layer.jstatic_ID) l_associatedRtsLayer)))))

    
(unless (fboundp 'jm_attemptBuild_4) (cl-defgeneric jm_attemptBuild_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_attemptBuild_4 ((this WaypointRTSFormInput) l_rtsPlayerLayerInterface l_layerManager l_layerInterface l_itemIndex)
  (let (l_geographicMapCellPositionArea l_list l_geographicMapCompositeInterface l_geographicMapInterface l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellType l_index l_cost l_capital l_stringBuffer l_geographicMapCellPosition l_waypointLayer l_rtsPlayerGameInput l_advancedRTSPlayerLayerInterface l_waypointAvancedRTSGameLayer)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Layer: " (JR.str l_layerInterface)) this "attemptBuild")
        (if (null l_layerInterface)
            (progn
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Layer was null" this "attemptBuild" (JR.newException "Exception"))
            (cl-return-from jreturn nil)))
        (setf l_geographicMapCellPositionArea (slot-value l_layerInterface 'f_geographicMapCellPositionAreaBase))
        (setf l_list (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (if (or (jm_anyCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) l_list) (jm_anyCellPositionWithDrop_1 (WaypointCellPositionHistory.jm_getInstance_0) l_list))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_buildingCollisionGameNotificationEvent))))
            (cl-return-from jreturn nil)))
        (setf l_geographicMapCompositeInterface l_layerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_geographicMapInterface))
        (setf l_geographicMapCellType nil)
        (progn
            (setf l_index (jm_size_0 l_list))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_geographicMapCellType (jm_getCellTypeAt_1 l_geographicMapInterface (jm_get_1 l_list l_index)))
            (if (jm_isPath_1 l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellType)
                (progn
                (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
                (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                    (progn
                    (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_roadCollisionGameNotificationEvent))))
                (cl-return-from jreturn nil)))))))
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
            (jm_addList_2 (WaypointCellPositionHistory.jm_getInstance_0) l_list l_layerInterface)
            (setf l_geographicMapCellPosition (jm_getCellPositionAtXY_2 l_geographicMapInterface (jm_getXP_0 l_layerInterface) (jm_getYP_0 l_layerInterface)))
            (setf l_waypointLayer l_layerInterface)
            (jm_addWayPoint_1 this l_waypointLayer)
            (setf l_rtsPlayerGameInput (jm_getPlayerGameInput_0 l_rtsPlayerLayerInterface))
            (jm_setSelectedRTSLayer_2 l_rtsPlayerGameInput l_layerInterface l_geographicMapCellPosition)
            (setf l_advancedRTSPlayerLayerInterface l_rtsPlayerLayerInterface)
            (jm_addWaypoint_1 (jm_getAdvancedPlayerOwnedRTSLayers_0 l_advancedRTSPlayerLayerInterface) l_layerInterface)
            (jm_append_1 l_layerManager l_layerInterface)
            (setf l_waypointAvancedRTSGameLayer l_waypointLayer)
            (jm_add_1 l_rtsPlayerLayerInterface (jm_getSound_0 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 l_waypointAvancedRTSGameLayer))))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_newWaypointGameNotificationEvent))))
            (cl-return-from jreturn t))
            (progn
            (jm_add_1 l_rtsPlayerLayerInterface (ErrorSound.jm_getInstance_0))
            (if (not (jm_implmentsArtificialIntelligenceCompositeInterface_0 l_rtsPlayerLayerInterface))
                (progn
                (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_noMoneyGameNotificationEvent))))
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_addWayPoint_1) (cl-defgeneric jm_addWayPoint_1 (this p1)))
(cl-defmethod jm_addWayPoint_1 ((this WaypointRTSFormInput) l_layerInterface)
  (let (l_stickyAssociatedAdvandedRtsLayer l_list)
    (cl-block jreturn
        (setf l_stickyAssociatedAdvandedRtsLayer (JR.lexicalField this 'f_stickyAssociatedRtsLayer))
        (setf l_list (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 l_stickyAssociatedAdvandedRtsLayer)))
        (jm_destroyAndClear_1 (RTSLayerUtil.jm_getInstance_0) l_list)
        (jm_add_1 l_list l_layerInterface)
        (if (JR.lexicalField this 'f_isPrimaryWaypointCreator)
            (progn
            (jm_setWaypointLayer_1 (PrimaryWaypointHelper.jm_getInstance_0) l_layerInterface)))
        (jm_setRtsLayer_1 (JR.lexicalField this 'f_WAYPOINT_EVENT) l_layerInterface)
        (jm_fireEvent_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 l_layerInterface) 0)) (JR.lexicalField this 'f_WAYPOINT_EVENT)))))
(JR.inheritStatics "WaypointRTSFormInput" "RTSFormInput")


(JR.classPackage "WaypointRTSFormInput" "org.allbinary.game.input.form")

