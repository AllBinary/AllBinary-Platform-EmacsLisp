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
;;;; package org.allbinary.game.layer.unit

(defclass UnitWaypointBehavior (WaypointBehaviorBase)
  ((f_commonSeps :initform nil)
   (f_unitWaypointStrings :initform nil)
   (f_longWeaponRange :initform 0)
   (f_sensorAction :initform nil)
   (f_completeTimeDelayHelper :initform nil)
   (f_currentGeographicMapCellHistoryP :initform nil)
   (f_lastPathGeographicMapCellPosition :initform nil)
   (f_currentPathGeographicMapCellPosition :initform nil)
   (f_FAKE_WAYPOINT_LAYER :initform nil)
   (f_targetList :initform nil)
   (f_possibleTargetList :initform nil)
   (f_associatedAdvancedRTSGameLayer :initform nil)
   (f_moving :initform nil)
   (f_movingFromStopped :initform nil)
   (f_waypointPathsListP :initform nil)
   (f_currentTargetDistance :initform 0)
   (f_currentTargetLayerInterfaceP :initform nil)
   (f_trackingWaypoint :initform nil)
   (f_repeatedToLong :initform nil)))

(JR.registerInterfaces (quote UnitWaypointBehavior) (quote (WaypointEventListenerInterface )))

    
(defun UnitWaypointBehavior.jnew_2 (l_associatedAdvancedRTSGameLayer l_fakeWaypoint)
  (let ((this (make-instance 'UnitWaypointBehavior)))
    (UnitWaypointBehavior.jinit_2 this l_associatedAdvancedRTSGameLayer l_fakeWaypoint)
    this))

(defun UnitWaypointBehavior.jinit_2 (this l_associatedAdvancedRTSGameLayer l_fakeWaypoint)
  (JR.superInit "WaypointBehaviorBase" 0 this)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_unitWaypointStrings) (UnitWaypointStrings.jm_getInstance_0))
    (setf (slot-value this 'f_longWeaponRange) 0)
    (setf (slot-value this 'f_sensorAction) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_ATTACK))
    
    
    (setf (slot-value this 'f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_currentPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    
    
    (setf (slot-value this 'f_moving) nil)
    (setf (slot-value this 'f_movingFromStopped) nil)
    (setf (slot-value this 'f_waypointPathsListP) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_currentTargetDistance) (Integer.jstatic_MAX_VALUE))
    (setf (slot-value this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    
    (setf (slot-value this 'f_repeatedToLong) (TimeDelayHelper.jnew_1 22000))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_associatedAdvancedRTSGameLayer)
        (setf (JR.lexicalField this 'f_completeTimeDelayHelper) (TimeDelayHelper.jnew_1 30000))
        (setf (JR.lexicalField this 'f_targetList) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_possibleTargetList) (BasicArrayListD.jnew_0))
        (jm_setWaypointPathsList_1 this (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) (GeographicMapCellHistory.jnew_0))
        (setf (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER) l_fakeWaypoint)))
  this)

    
(unless (fboundp 'jm_initRange_1) (cl-defgeneric jm_initRange_1 (this p1)))
(cl-defmethod jm_initRange_1 ((this UnitWaypointBehavior) l_weaponRange)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_longWeaponRange) (JR.idiv l_weaponRange 2)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this UnitWaypointBehavior) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onWaypointEvent_1) (cl-defgeneric jm_onWaypointEvent_1 (this p1)))
(cl-defmethod jm_onWaypointEvent_1 ((this UnitWaypointBehavior) l_event)
  (let (l_advancedRTSGameLayer)
    (cl-block jreturn
        (setf l_advancedRTSGameLayer (jm_getRtsLayer_0 l_event))
        (jm_onWaypointEvent_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer)
        (if (jm_isSelected_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (progn
            (jm_addWaypointFromUser_1 this l_advancedRTSGameLayer))
            (if (jm_shouldAddWaypointFromBuilding_0 l_advancedRTSGameLayer)
            (progn
            (jm_addWaypointFromBuilding_1 this l_advancedRTSGameLayer)))))))

    
(unless (fboundp 'jm_addWaypointFromUser_1) (cl-defgeneric jm_addWaypointFromUser_1 (this p1)))
(cl-defmethod jm_addWaypointFromUser_1 ((this UnitWaypointBehavior) l_advancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuilding_1) (cl-defgeneric jm_addWaypointFromBuilding_1 (this p1)))
(cl-defmethod jm_addWaypointFromBuilding_1 ((this UnitWaypointBehavior) l_advancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (if (or (eq l_advancedRTSGameLayer (jm_getWaypointLayer_0 (PrimaryWaypointHelper.jm_getInstance_0))) (eq (jm_getParentLayer_0 l_advancedRTSGameLayer) (jm_getParentLayer_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))
            (progn
            (if (not (jm_contains_1 (JR.lexicalField this 'f_targetList) l_advancedRTSGameLayer))
                (progn
                (jm_addWaypointFromBuilding_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer)
                (if (jm_isDestroyed_0 l_advancedRTSGameLayer)
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str l_advancedRTSGameLayer))))))
                (jm_add_1 (JR.lexicalField this 'f_targetList) l_advancedRTSGameLayer)
                (jm_addWaypointFromBuildingList_3 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer (JR.lexicalField this 'f_targetList)))))))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_insertWaypoint_2) (cl-defgeneric jm_insertWaypoint_2 (this p1 p2)))
(cl-defmethod jm_insertWaypoint_2 ((this UnitWaypointBehavior) l_index l_rtsLayer)
  (let ()
    (cl-block jreturn
        (if (jm_canInsertWaypoint_2 this l_index l_rtsLayer)
            (progn
            (jm_insertWaypoint_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_index l_rtsLayer (jm_getName_0 this))
            (if (jm_isDestroyed_0 l_rtsLayer)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str l_rtsLayer))))))
            (jm_addAt_2 (JR.lexicalField this 'f_targetList) l_index l_rtsLayer)
            (jm_insertWaypointList_5 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_index l_rtsLayer (jm_getName_0 this) (JR.lexicalField this 'f_targetList))
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_move_0) (cl-defgeneric jm_move_0 (this)))
(cl-defmethod jm_move_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (if (jm_isMoving_0 this)
            (progn
            (jm_setMovingFromStopped_1 this nil))
            (progn
            (jm_setMovingFromStopped_1 this t)))
        (jm_setMoving_1 this nil))))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (cl-defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setRandomGeographicMapCellHistory_1 ((this UnitWaypointBehavior) l_pathsList)
  (let (l_size l_geographicMapCellPositionBasicArrayList)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_pathsList))
        (jm_setRandomGeographicMapCellHistoryList_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_pathsList)
        (if (> l_size 0)
            (progn
            (setf l_geographicMapCellPositionBasicArrayList (jm_getRandom_1 (BasicArrayListUtil.jm_getInstance_0) l_pathsList))
            (jm_setGeographicMapCellHistoryPath_1 this l_geographicMapCellPositionBasicArrayList))))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryPath_1) (cl-defgeneric jm_setGeographicMapCellHistoryPath_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellHistoryPath_1 ((this UnitWaypointBehavior) l_geographicMapCellPositionBasicArrayList)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (if (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_showMoreCaptionStates)
            (progn
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_PATHING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))))
        (jm_init_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP))
        (jm_init_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) l_geographicMapCellPositionBasicArrayList)
        (jm_setTrackingWaypoint_1 this t)
        (jm_setStartTimeTNT_0 (jm_getCompleteTimeDelayHelper_0 this)))))

    
(unless (fboundp 'jm_canInsertWaypoint_2) (cl-defgeneric jm_canInsertWaypoint_2 (this p1 p2)))
(cl-defmethod jm_canInsertWaypoint_2 ((this UnitWaypointBehavior) l_index l_rtsLayer)
  (let ()
    (cl-block jreturn
        (if (> (jm_size_0 (JR.lexicalField this 'f_targetList)) 4)
            (progn
            nil)
            (if (jm_contains_1 (JR.lexicalField this 'f_targetList) l_rtsLayer)
            (progn
            nil)
            (progn
            (cl-return-from jreturn t))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_addBuildingChase_2) (cl-defgeneric jm_addBuildingChase_2 (this p1 p2)))
(cl-defmethod jm_addBuildingChase_2 ((this UnitWaypointBehavior) l_allbinaryLayer l_cellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (cl-defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(cl-defmethod jm_moveAwayFromBuilding_1 ((this UnitWaypointBehavior) l_buildingLayer)
  (let (l_geographicMapCellPosition l_list l_pathsList)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
        (setf l_list (jm_getOccupyingGeographicMapCellPositionList_0 (slot-value l_buildingLayer 'f_geographicMapCellPositionAreaBase)))
        (if (jm_contains_1 l_list l_geographicMapCellPosition)
            (progn
            (if (jm_insertWaypoint_2 this 0 (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER))
                (progn
                (jm_moveAwayFromBuilding_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_setCurrentTargetLayerInterface_1 this (JR.lexicalField this 'f_FAKE_WAYPOINT_LAYER))
                (setf l_pathsList (jm_getMoveOutOfBuildAreaPath_1 l_buildingLayer l_geographicMapCellPosition))
                (jm_setClosestGeographicMapCellHistory_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_pathsList))))))))

    
(unless (fboundp 'jm_needToMove_0) (cl-defgeneric jm_needToMove_0 (this)))
(cl-defmethod jm_needToMove_0 ((this UnitWaypointBehavior))
  (let (l_message)
    (cl-block jreturn
        (jm_needToMove_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypointLogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
        (if (or (or (jm_isTrackingWaypoint_0 this) (eq (JR.lexicalField this 'f_sensorAction) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_EVADE))) (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (>= (jm_getCurrentTargetDistance_0 this) (JR.i32 (+ (JR.lexicalField this 'f_longWeaponRange) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
            (progn
            (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_repeatedToLong))
            (cl-return-from jreturn t)))
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_repeatedToLong))
            (progn
            (setf l_message (JR.concat "Repeating too long: " (JR.str (jm_getMovementLogicAsString_0 this))))
            (ForcedLogUtil.jm_log_2 l_message (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getMovementLogicAsString_0) (cl-defgeneric jm_getMovementLogicAsString_0 (this)))
(cl-defmethod jm_getMovementLogicAsString_0 ((this UnitWaypointBehavior))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "isTrackingWaypoint: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isTrackingWaypoint_0 this))
        (jm_append_1 l_stringBuffer " sensorAction: ")
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_sensorAction) 'f_name))
        (jm_append_1 l_stringBuffer " getCurrentTargetLayerInterface: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_append_1 l_stringBuffer " Target Range: ")
            (jm_appendint_1 l_stringBuffer (jm_getCurrentTargetDistance_0 this))
            (jm_append_1 l_stringBuffer " >= ")
            (jm_appendint_1 l_stringBuffer (JR.i32 (+ (JR.lexicalField this 'f_longWeaponRange) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_isMovingFromStopped_0) (cl-defgeneric jm_isMovingFromStopped_0 (this)))
(cl-defmethod jm_isMovingFromStopped_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_movingFromStopped)))))

    
(unless (fboundp 'jm_setMovingFromStopped_1) (cl-defgeneric jm_setMovingFromStopped_1 (this p1)))
(cl-defmethod jm_setMovingFromStopped_1 ((this UnitWaypointBehavior) l_movingFromStopped)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_movingFromStopped) l_movingFromStopped))))

    
(unless (fboundp 'jm_setWaypointPathsList_1) (cl-defgeneric jm_setWaypointPathsList_1 (this p1)))
(cl-defmethod jm_setWaypointPathsList_1 ((this UnitWaypointBehavior) l_waypointPathsList)
  (if (or (and l_waypointPathsList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_waypointPathsList 'BasicArrayList)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_waypointPathsListP) l_waypointPathsList)))))

    
(unless (fboundp 'jm_getWaypointPathsList_0) (cl-defgeneric jm_getWaypointPathsList_0 (this)))
(cl-defmethod jm_getWaypointPathsList_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointPathsListP)))))

    
(unless (fboundp 'jm_isMoving_0) (cl-defgeneric jm_isMoving_0 (this)))
(cl-defmethod jm_isMoving_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_moving)))))

    
(unless (fboundp 'jm_setMoving_1) (cl-defgeneric jm_setMoving_1 (this p1)))
(cl-defmethod jm_setMoving_1 ((this UnitWaypointBehavior) l_moving)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_moving) l_moving))))

    
(unless (fboundp 'jm_isTrackingWaypoint_0) (cl-defgeneric jm_isTrackingWaypoint_0 (this)))
(cl-defmethod jm_isTrackingWaypoint_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_trackingWaypoint)))))

    
(unless (fboundp 'jm_getPossibleTargetList_0) (cl-defgeneric jm_getPossibleTargetList_0 (this)))
(cl-defmethod jm_getPossibleTargetList_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_possibleTargetList)))))

    
(unless (fboundp 'jm_setLastPathGeographicMapCellPosition_1) (cl-defgeneric jm_setLastPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setLastPathGeographicMapCellPosition_1 ((this UnitWaypointBehavior) l_lastPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastPathGeographicMapCellPosition) l_lastPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getLastPathGeographicMapCellPosition_0) (cl-defgeneric jm_getLastPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getLastPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_1) (cl-defgeneric jm_setCurrentPathGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_setCurrentPathGeographicMapCellPosition_1 ((this UnitWaypointBehavior) l_currentPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentPathGeographicMapCellPosition) l_currentPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getCurrentPathGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setSensorAction_1) (cl-defgeneric jm_setSensorAction_1 (this p1)))
(cl-defmethod jm_setSensorAction_1 ((this UnitWaypointBehavior) l_sensorAction)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sensorAction) l_sensorAction))))

    
(unless (fboundp 'jm_getSensorAction_0) (cl-defgeneric jm_getSensorAction_0 (this)))
(cl-defmethod jm_getSensorAction_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sensorAction)))))

    
(unless (fboundp 'jm_setCurrentTargetLayerInterface_1) (cl-defgeneric jm_setCurrentTargetLayerInterface_1 (this p1)))
(cl-defmethod jm_setCurrentTargetLayerInterface_1 ((this UnitWaypointBehavior) l_currentTargetLayerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentTargetLayerInterfaceP) l_currentTargetLayerInterface))))

    
(unless (fboundp 'jm_getCurrentTargetLayerInterface_0) (cl-defgeneric jm_getCurrentTargetLayerInterface_0 (this)))
(cl-defmethod jm_getCurrentTargetLayerInterface_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))

    
(unless (fboundp 'jm_setCurrentTargetDistance_1) (cl-defgeneric jm_setCurrentTargetDistance_1 (this p1)))
(cl-defmethod jm_setCurrentTargetDistance_1 ((this UnitWaypointBehavior) l_currentTargetDistance)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentTargetDistance) l_currentTargetDistance))))

    
(unless (fboundp 'jm_getCurrentTargetDistance_0) (cl-defgeneric jm_getCurrentTargetDistance_0 (this)))
(cl-defmethod jm_getCurrentTargetDistance_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentTargetDistance)))))

    
(unless (fboundp 'jm_getCompleteTimeDelayHelper_0) (cl-defgeneric jm_getCompleteTimeDelayHelper_0 (this)))
(cl-defmethod jm_getCompleteTimeDelayHelper_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_completeTimeDelayHelper)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellHistory_0) (cl-defgeneric jm_getCurrentGeographicMapCellHistory_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellHistory_0 ((this UnitWaypointBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)))))

    
(unless (fboundp 'jm_setTrackingWaypoint_1) (cl-defgeneric jm_setTrackingWaypoint_1 (this p1)))
(cl-defmethod jm_setTrackingWaypoint_1 ((this UnitWaypointBehavior) l_trackingWaypoint)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_trackingWaypoint) l_trackingWaypoint))))
(JR.inheritStatics "UnitWaypointBehavior" "WaypointBehaviorBase")
(JR.inheritStatics "UnitWaypointBehavior" "WaypointEventListenerInterface")


(JR.classPackage "UnitWaypointBehavior" "org.allbinary.game.layer.unit")

