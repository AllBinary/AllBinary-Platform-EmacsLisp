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

(defclass UnitWaypointBehavior2 (UnitWaypointBehavior)
  ((f_logUtil :initform nil)
   (f_unitWaypointStrings :initform nil)
   (f_basicColorFactory :initform nil)
   (f_layerDistanceUtil :initform nil)
   (f_pathFindingThreadPool :initform nil)
   (f_progressTimeDelayHelper :initform nil)
   (f_wanderPathsList :initform nil)
   (f_waypointPathRunnable :initform nil)
   (f_sensorRange :initform 0)
   (f_closeRange :initform 0)
   (f_nextUnvisitedPathGeographicMapCellPosition :initform nil)
   (f_afterNextUnvisitedPathGeographicMapCellPosition :initform nil)
   (f_waitingOnTargetPath :initform nil)
   (f_waitingOnWaypointPath :initform nil)
   (f_targetWithoutCachedPathLayerInterface :initform nil)
   (f_buildingSteeringVisitor :initform nil)))

(defclass UnitWaypointBehavior2_BuildingSteeringVisitor (SteeringVisitor)
  ((f_positionList :initform nil)))

(defun UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'UnitWaypointBehavior2_BuildingSteeringVisitor)))
    (JR.rememberOuter this)
    (UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 this)
    this))

(defun UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_0 (this)
  (JR.superInit "SteeringVisitor" 0 this)
        (setf (slot-value this 'f_positionList) (BasicArrayListD.jnew_0))
  this)

        
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this UnitWaypointBehavior2_BuildingSteeringVisitor) l_anyType)
  (let (l_logUtil l_allbinaryLayer l_cellPosition l_clear l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (condition-case jcaught (progn
                (if (> (jm_size_0 (jm_getList_0 this)) 0)
                    (progn
                    (setf l_allbinaryLayer (jm_get_1 (jm_getList_0 this) 0))
                    (setf l_cellPosition (jm_get_1 (jm_getPositionList_0 this) 0))
                    (setf l_clear (jm_buildingChase_2 (JR.enclosing this 'UnitWaypointBehavior2) l_allbinaryLayer l_cellPosition))
                    (if l_clear
                        (progn
                        (jm_clear_0 (jm_getList_0 this))
                        (jm_clear_0 (JR.lexicalField this 'f_positionList))
                        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
                    (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE))))
                (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this "visit" l_e)
                (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))) (t (signal (car jcaught) (cdr jcaught)))))))))

        
(unless (fboundp 'jm_getPositionList_0) (cl-defgeneric jm_getPositionList_0 (this)))
(cl-defmethod jm_getPositionList_0 ((this UnitWaypointBehavior2_BuildingSteeringVisitor))
  (let ()
    (cl-block jreturn
            (cl-return-from jreturn (JR.lexicalField this 'f_positionList)))))
(JR.inheritStatics "UnitWaypointBehavior2_BuildingSteeringVisitor" "SteeringVisitor")


(defvar UnitWaypointBehavior2.jcell_runningWaypointPathList :jnone)
(defun UnitWaypointBehavior2.jstatic_runningWaypointPathList ()
  (when (eq UnitWaypointBehavior2.jcell_runningWaypointPathList :jnone) (setq UnitWaypointBehavior2.jcell_runningWaypointPathList nil) (setq UnitWaypointBehavior2.jcell_runningWaypointPathList (BasicArrayListD.jnew_0)))
  UnitWaypointBehavior2.jcell_runningWaypointPathList)
(defun UnitWaypointBehavior2.jset_runningWaypointPathList (value) (setq UnitWaypointBehavior2.jcell_runningWaypointPathList value))
(gv-define-simple-setter UnitWaypointBehavior2.jstatic_runningWaypointPathList UnitWaypointBehavior2.jset_runningWaypointPathList)

(defvar UnitWaypointBehavior2.jcell_TARGET_DISTANCE :jnone)
(defun UnitWaypointBehavior2.jstatic_TARGET_DISTANCE ()
  (when (eq UnitWaypointBehavior2.jcell_TARGET_DISTANCE :jnone) (setq UnitWaypointBehavior2.jcell_TARGET_DISTANCE nil) (setq UnitWaypointBehavior2.jcell_TARGET_DISTANCE "Target Distance"))
  UnitWaypointBehavior2.jcell_TARGET_DISTANCE)
(defun UnitWaypointBehavior2.jset_TARGET_DISTANCE (value) (setq UnitWaypointBehavior2.jcell_TARGET_DISTANCE value))
(gv-define-simple-setter UnitWaypointBehavior2.jstatic_TARGET_DISTANCE UnitWaypointBehavior2.jset_TARGET_DISTANCE)

(defvar UnitWaypointBehavior2.jcell_TARGET_LAYER :jnone)
(defun UnitWaypointBehavior2.jstatic_TARGET_LAYER ()
  (when (eq UnitWaypointBehavior2.jcell_TARGET_LAYER :jnone) (setq UnitWaypointBehavior2.jcell_TARGET_LAYER nil) (setq UnitWaypointBehavior2.jcell_TARGET_LAYER "Target Layer"))
  UnitWaypointBehavior2.jcell_TARGET_LAYER)
(defun UnitWaypointBehavior2.jset_TARGET_LAYER (value) (setq UnitWaypointBehavior2.jcell_TARGET_LAYER value))
(gv-define-simple-setter UnitWaypointBehavior2.jstatic_TARGET_LAYER UnitWaypointBehavior2.jset_TARGET_LAYER)

    
(defun UnitWaypointBehavior2.jnew_2 (l_ownerAdvancedRTSGameLayer l_fakeWaypoint)
  (let ((this (make-instance 'UnitWaypointBehavior2)))
    (UnitWaypointBehavior2.jinit_2 this l_ownerAdvancedRTSGameLayer l_fakeWaypoint)
    this))

(defun UnitWaypointBehavior2.jinit_2 (this l_ownerAdvancedRTSGameLayer l_fakeWaypoint)
  (let (l_features)
    (cl-block jreturn
        (progn (JR.superInit "UnitWaypointBehavior" 2 this l_ownerAdvancedRTSGameLayer l_fakeWaypoint)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_unitWaypointStrings) (UnitWaypointStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathFindingThreadPool) (PathFindingThreadPool.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_sensorRange) 0)
    (setf (slot-value this 'f_closeRange) 0)
    (setf (slot-value this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (setf (slot-value this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
    (setf (slot-value this 'f_buildingSteeringVisitor) (let ((*JR.enclosingInstance* this)) (UnitWaypointBehavior2_BuildingSteeringVisitor.jnew_0))) nil)
        (setf (JR.lexicalField this 'f_progressTimeDelayHelper) (TimeDelayHelper.jnew_1 5000))
        (setf (JR.lexicalField this 'f_wanderPathsList) (BasicArrayListD.jnew_0))
        (setf l_features (Features.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_waypointPathRunnable) (if (J2MEUtil.jm_isHTML_0) (MultipassWaypointPathRunnable.jnew_0) (WaypointPathRunnable.jnew_0)))))
  this)

    
(unless (fboundp 'jm_initRange_1) (cl-defgeneric jm_initRange_1 (this p1)))
(cl-defmethod jm_initRange_1 ((this UnitWaypointBehavior2) l_weaponRange)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote UnitWaypointBehavior) (function jm_initRange_1) this l_weaponRange)
        (setf (JR.lexicalField this 'f_closeRange) l_weaponRange)
        (setf (JR.lexicalField this 'f_sensorRange) (JR.i32 (* l_weaponRange 4)))
        (jm_initRange_3 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_closeRange) (JR.lexicalField this 'f_sensorRange)))))

    
(unless (fboundp 'jm_getNextUnvisitedPathGeographicMapCellPosition_0) (cl-defgeneric jm_getNextUnvisitedPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextUnvisitedPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior2))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this UnitWaypointBehavior2))
  (let ()
    (cl-block jreturn
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this UnitWaypointBehavior2) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (if (not (eq (JR.lexicalField this 'f_waypointPathsListP) (UnitWaypointBehavior2.jstatic_runningWaypointPathList)))
                (progn
                (jm_setRunning_1 (JR.lexicalField this 'f_waypointPathRunnable) nil)
                (if (JR.lexicalField this 'f_waitingOnTargetPath)
                    (progn
                    (jm_setTargetPath_0 this))
                    (if (JR.lexicalField this 'f_waitingOnWaypointPath)
                    (progn
                    (jm_setWaypointPath_1 this (jm_getTargetLayer_0 (JR.lexicalField this 'f_waypointPathRunnable))))
                    (progn
                    (JR.throw (JR.newException "Exception" "Should not happen"))))))
                (progn
                (cl-return-from jreturn)))))
        (jm_processTargetList_0 this)
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_processWaypoint_0 this))
            (progn
            (cl-return-from jreturn)))
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_processTargeting_0 this))
            (progn
            (cl-return-from jreturn)))
        (if (not (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable)))
            (progn
            (jm_teleportIfNoProgress_0 this))
            (progn
            (cl-return-from jreturn))))))

    
(unless (fboundp 'jm_onEnemyMovement_1) (cl-defgeneric jm_onEnemyMovement_1 (this p1)))
(cl-defmethod jm_onEnemyMovement_1 ((this UnitWaypointBehavior2) l_layerInterface)
  (let (l_anotherTargetDistance)
    (cl-block jreturn
        (setf l_anotherTargetDistance (jm_getDistance_2 (JR.lexicalField this 'f_layerDistanceUtil) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_layerInterface))
        (if (eq l_layerInterface (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
            (progn
            (jm_setCurrentTargetDistance_1 this l_anotherTargetDistance))
            (progn
            (jm_processPossibleTarget_2 this l_layerInterface l_anotherTargetDistance))))))

    
(unless (fboundp 'jm_processPossibleTarget_2) (cl-defgeneric jm_processPossibleTarget_2 (this p1 p2)))
(cl-defmethod jm_processPossibleTarget_2 ((this UnitWaypointBehavior2) l_layerInterface l_anotherTargetDistance)
  (let (l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed)
    (cl-block jreturn
        (setf l_isShorterThanCurrentTargetDistance (> (jm_getCurrentTargetDistance_0 this) l_anotherTargetDistance))
        (setf l_isCurrentTargetDestroyed (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))))
        (jm_processPossibleTarget_6 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_layerInterface l_anotherTargetDistance l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed)
        (if (and (and (jm_isWaypointListEmptyOrOnlyTargets_0 this) (jm_isInSensorRange_2 this l_layerInterface l_anotherTargetDistance)) (or l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed))
            (progn
            (jm_processSetTarget_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_layerInterface l_anotherTargetDistance)
            (jm_setTarget_2 this l_layerInterface l_anotherTargetDistance))
            (if (and (jm_isCloseRange_2 this l_layerInterface l_anotherTargetDistance) (or l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed))
            (progn
            (jm_processPossibleTargetCloser_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_layerInterface l_anotherTargetDistance)
            (jm_setTarget_2 this l_layerInterface l_anotherTargetDistance)))))))

    
(unless (fboundp 'jm_teleportIfNoProgress_0) (cl-defgeneric jm_teleportIfNoProgress_0 (this)))
(cl-defmethod jm_teleportIfNoProgress_0 ((this UnitWaypointBehavior2))
  (let (l_geographicMapCellPosition)
    (cl-block jreturn
        (if (or (jm_isTrackingWaypoint_0 this) (jm_isDestroyed_0 (jm_getParentLayer_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))
            (progn
            (if (and (jm_isTimeTNT_0 (JR.lexicalField this 'f_progressTimeDelayHelper)) (not (eq (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
                (progn
                (jm_teleportTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition))))
            (if (jm_isTimeTNT_0 (jm_getCompleteTimeDelayHelper_0 this))
                (progn
                (setf l_geographicMapCellPosition (jm_get_1 (jm_getTracked_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) 1))))
                (jm_teleportTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_geographicMapCellPosition))))))))

    
(unless (fboundp 'jm_setTarget_2) (cl-defgeneric jm_setTarget_2 (this p1 p2)))
(cl-defmethod jm_setTarget_2 ((this UnitWaypointBehavior2) l_layerInterface l_anotherTargetDistance)
  (let (l_geographicMapCellPosition l_pathFindingLayerInterface l_waypoint l_list)
    (cl-block jreturn
        (jm_setTarget_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_layerInterface l_anotherTargetDistance)
        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_TARGET) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREEN))
        (jm_setLoad_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 0)
        (jm_setCurrentTargetDistance_1 this l_anotherTargetDistance)
        (jm_setCurrentTargetLayerInterface_1 this l_layerInterface)
        (jm_setTrackingWaypoint_1 this nil)
        (jm_clear_0 (JR.lexicalField this 'f_targetList))
        (if (and (not (jm_isCloseRange_2 this l_layerInterface l_anotherTargetDistance)) (jm_canInsertWaypoint_2 this 0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
            (progn
            (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
            (setf l_pathFindingLayerInterface (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
            (setf l_waypoint (jm_getWaypoint_0 (jm_getWaypointBehavior_0 l_pathFindingLayerInterface)))
            (setf l_list (jm_getPathsListFromCacheOnly_1 l_waypoint l_geographicMapCellPosition))
            (jm_setWaypointPathsList_1 this l_list)
            (if (null (JR.lexicalField this 'f_waypointPathsListP))
                (progn
                (setf (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
                (if (/= (jm_size_0 (JR.lexicalField this 'f_waypointPathsListP)) 0)
                (progn
                (jm_setTargetPath_0 this)))))))))

    
(unless (fboundp 'jm_setTargetPath_0) (cl-defgeneric jm_setTargetPath_0 (this)))
(cl-defmethod jm_setTargetPath_0 ((this UnitWaypointBehavior2))
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (if (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_setTargetPath_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_KILL) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (cl-return-from jreturn)))
            (if (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (jm_getTargetLayer_0 (JR.lexicalField this 'f_waypointPathRunnable)))
                (progn
                (jm_setTargetPathIgnoreNewPath_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
                (jm_insertWaypoint_2 this 0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_waypointPathsListP)))))))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryPath_1) (cl-defgeneric jm_setGeographicMapCellHistoryPath_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellHistoryPath_1 ((this UnitWaypointBehavior2) l_geographicMapCellPositionBasicArrayList)
  (if (or (and l_geographicMapCellPositionBasicArrayList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_geographicMapCellPositionBasicArrayList 'BasicArrayList)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_setCurrentPathGeographicMapCellPosition_1 this (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR.superCall (quote UnitWaypointBehavior) (function jm_setGeographicMapCellHistoryPath_1) this l_geographicMapCellPositionBasicArrayList)))))

    
(unless (fboundp 'jm_processWaypoint_0) (cl-defgeneric jm_processWaypoint_0 (this)))
(cl-defmethod jm_processWaypoint_0 ((this UnitWaypointBehavior2))
  (let (l_size l_targetLayer l_geographicMapCellPosition l_list l_oldWaypointLayer)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_targetList)))
        (if (> l_size 0)
            (progn
            (setf l_targetLayer (jm_get_1 (JR.lexicalField this 'f_targetList) 0))
            (jm_processWaypoint_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_targetLayer l_size)
            (if (jm_isDestroyed_0 l_targetLayer)
                (progn
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED_SHORT) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_YELLOW))
                (jm_removeWaypoint_2 this l_targetLayer (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WAYPOINT_DESTROYED)))
                (progn
                (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
                (if (jm_isTrackingWaypoint_0 this)
                    (progn
                    (jm_processWaypointTracked_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this)
                    (if (jm_visitIfAtMidPoint_1 this l_geographicMapCellPosition)
                        (progn
                        (jm_processWaypointTrackedVisit_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_geographicMapCellPosition)))
                    (if (and (jm_isAllVisited2_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)) (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))))
                        (progn
                        (setf l_oldWaypointLayer (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                        (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 l_oldWaypointLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALL_VISITED_SHORT) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))
                        (jm_removeWaypoint_2 this (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALL_VISITED)))))
                    (if (or (null (JR.lexicalField this 'f_currentTargetLayerInterfaceP)) (JR.lexicalField this 'f_waypointOverridesAttacking))
                    (progn
                    (setf l_list (jm_getPathsListFromCacheOnly_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 l_targetLayer)) l_geographicMapCellPosition))
                    (jm_setWaypointPathsList_1 this l_list)
                    (if (null (JR.lexicalField this 'f_waypointPathsListP))
                        (progn
                        (setf (JR.lexicalField this 'f_waitingOnWaypointPath) t)
                        (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_THINKING) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))
                        (jm_runWaypointPathTask_1 this l_targetLayer)
                        (cl-return-from jreturn)))
                    (jm_setWaypointPath_1 this l_targetLayer)))))))))))

    
(unless (fboundp 'jm_wander_0) (cl-defgeneric jm_wander_0 (this)))
(cl-defmethod jm_wander_0 ((this UnitWaypointBehavior2))
  (let ()
    (cl-block jreturn
        (if (jm_isAllVisited2_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP))
            (progn
            (jm_wander_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_WANDERING) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED))
            (jm_clear_0 (JR.lexicalField this 'f_wanderPathsList))
            (jm_add_1 (JR.lexicalField this 'f_wanderPathsList) (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
            (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_wanderPathsList))))
        (jm_visitIfAtMidPoint_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_updateCurrentPathGeographicMapCellPosition_0 this)
        (jm_trackTo_1 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_NEXT_PATH_NODE)))))

    
(unless (fboundp 'jm_visitIfAtMidPoint_1) (cl-defgeneric jm_visitIfAtMidPoint_1 (this p1)))
(cl-defmethod jm_visitIfAtMidPoint_1 ((this UnitWaypointBehavior2) l_geographicMapCellPosition)
  (let (l_unitLayer l_point l_afterNextPoint l_beyondMidPoint)
    (cl-block jreturn
        (setf l_unitLayer (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (if (and (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (eq (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition) l_geographicMapCellPosition))
            (progn
            (setf l_point (jm_getMidPoint_0 l_geographicMapCellPosition))
            (setf l_afterNextPoint (jm_getMidPoint_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
            (setf l_beyondMidPoint t)
            (if (= (jm_getColumn_0 l_geographicMapCellPosition) (jm_getColumn_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getX_0 l_point) (jm_getX_0 l_afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getXP_0 l_unitLayer) (jm_getHalfWidth_0 l_unitLayer))) (jm_getX_0 l_point))
                    (progn
                    (setf l_beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getXP_0 l_unitLayer) (jm_getHalfWidth_0 l_unitLayer))) (jm_getX_0 l_point))
                    (progn
                    (setf l_beyondMidPoint nil))))))
            (if (= (jm_getRow_0 l_geographicMapCellPosition) (jm_getRow_0 (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition)))
                (progn
                nil)
                (if (< (jm_getY_0 l_point) (jm_getY_0 l_afterNextPoint))
                (progn
                (if (< (JR.i32 (+ (jm_getYP_0 l_unitLayer) (jm_getHalfHeight_0 l_unitLayer))) (jm_getY_0 l_point))
                    (progn
                    (setf l_beyondMidPoint nil))))
                (progn
                (if (> (JR.i32 (+ (jm_getYP_0 l_unitLayer) (jm_getHalfHeight_0 l_unitLayer))) (jm_getY_0 l_point))
                    (progn
                    (setf l_beyondMidPoint nil))))))
            (if l_beyondMidPoint
                (progn
                (cl-return-from jreturn (jm_visit_1 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) l_geographicMapCellPosition))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_processTargetList_0) (cl-defgeneric jm_processTargetList_0 (this)))
(cl-defmethod jm_processTargetList_0 ((this UnitWaypointBehavior2))
  (let (l_layerInterface l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (jm_getPossibleTargetList_0 this)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_layerInterface (jm_get_1 (jm_getPossibleTargetList_0 this) l_index))
            (if (jm_isDestroyed_0 l_layerInterface)
                (progn
                (jm_remove_1 (jm_getPossibleTargetList_0 this) l_layerInterface))
                (progn
                (jm_onEnemyMovement_1 this l_layerInterface))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (if (not (eq (JR.lexicalField this 'f_targetWithoutCachedPathLayerInterface) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (setf (JR.lexicalField this 'f_waitingOnTargetPath) t)
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_THINKING_ABOUT_TARGET) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))
            (jm_runWaypointPathTask_1 this (JR.lexicalField this 'f_currentTargetLayerInterfaceP))))
        (jm_clear_0 (jm_getPossibleTargetList_0 this)))))

    
(unless (fboundp 'jm_processTargeting_0) (cl-defgeneric jm_processTargeting_0 (this)))
(cl-defmethod jm_processTargeting_0 ((this UnitWaypointBehavior2))
  (let (l_dx l_dy l_point)
    (cl-block jreturn
        (if (and (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))) (or (jm_isInSensorRange_2 this (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (jm_getCurrentTargetDistance_0 this)) (jm_isTrackingWaypoint_0 this)))
            (progn
            (if (jm_isDestroyed_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP))
                (progn
                (jm_targetDestroyed_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
                (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_KILL) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_ORANGE))
                (jm_clearTarget_0 this)
                (cl-return-from jreturn)))
            (setf l_dx 0)
            (setf l_dy 0)
            (if (jm_isTrackingWaypoint_0 this)
                (progn
                (jm_updateCurrentPathGeographicMapCellPosition_0 this)
                (setf l_point (jm_getMidPoint_0 (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition)))
                (setf l_dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfWidth_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))) (jm_getX_0 l_point))))
                (setf l_dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfHeight_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))) (jm_getY_0 l_point))))
                (jm_processTargeting_3 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_dx l_dy))
                (progn
                (jm_processTargetingNonWayPoint_3 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_dx l_dy)
                (setf l_dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfWidth_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))) (JR.i32 (+ (jm_getXP_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)) (jm_getHalfWidth_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))
                (setf l_dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (jm_getHalfHeight_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))) (JR.i32 (+ (jm_getYP_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)) (jm_getHalfHeight_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))))))))
            (jm_trackToDXY_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_dx l_dy))
            (progn
            (if (jm_isDestroyed_0 (jm_getParentLayer_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))
                (progn
                (jm_wander_0 this))
                (progn
                (if (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_showMoreCaptionStates)
                    (progn
                    (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_STOP) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_YELLOW))))
                (jm_allStop_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)))))))))

    
(unless (fboundp 'jm_updateCurrentPathGeographicMapCellPosition_0) (cl-defgeneric jm_updateCurrentPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_updateCurrentPathGeographicMapCellPosition_0 ((this UnitWaypointBehavior2))
  (let ()
    (cl-block jreturn
        (jm_setLastPathGeographicMapCellPosition_1 this (jm_getCurrentPathGeographicMapCellPosition_0 this))
        (jm_setCurrentPathGeographicMapCellPosition_1 this (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition))
        (setf (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition) (jm_getFirstUnvisited_0 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP)))
        (setf (JR.lexicalField this 'f_afterNextUnvisitedPathGeographicMapCellPosition) (jm_getAfterIfNotLast_1 (JR.lexicalField this 'f_currentGeographicMapCellHistoryP) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition)))
        (if (not (eq (jm_getCurrentPathGeographicMapCellPosition_0 this) (JR.lexicalField this 'f_nextUnvisitedPathGeographicMapCellPosition)))
            (progn
            (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_progressTimeDelayHelper)))))))

    
(unless (fboundp 'jm_setWaypointPath_1) (cl-defgeneric jm_setWaypointPath_1 (this p1)))
(cl-defmethod jm_setWaypointPath_1 ((this UnitWaypointBehavior2) l_waypointLayer)
  (let (l_MAX)
    (cl-block jreturn
        (if (/= (jm_size_0 (JR.lexicalField this 'f_waypointPathsListP)) 0)
            (progn
            (jm_setCurrentTargetLayerInterface_1 this l_waypointLayer)
            (setf l_MAX (Integer.jstatic_MAX_VALUE))
            (jm_setCurrentTargetDistance_1 this l_MAX)
            (jm_setRandomGeographicMapCellHistory_1 this (JR.lexicalField this 'f_waypointPathsListP)))
            (progn
            (jm_visit_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 l_waypointLayer)) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_update_2 (jm_getCaptionAnimationHelper_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer)) (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALREADY_THERE_SHORT) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_YELLOW))
            (jm_removeWaypoint_2 this l_waypointLayer (slot-value (JR.lexicalField this 'f_unitWaypointStrings) 'f_ALREADY_THERE)))))))

    
(unless (fboundp 'jm_runWaypointPathTask_1) (cl-defgeneric jm_runWaypointPathTask_1 (this p1)))
(cl-defmethod jm_runWaypointPathTask_1 ((this UnitWaypointBehavior2) l_waypointLayer)
  (let ()
    (cl-block jreturn
        (jm_setWaypointPathsList_1 this (UnitWaypointBehavior2.jstatic_runningWaypointPathList))
        (if (jm_isRunning_0 (JR.lexicalField this 'f_waypointPathRunnable))
            (progn
            (JR.throw (JR.newException "Exception" "Should never be running here"))))
        (jm_setRunning_1 (JR.lexicalField this 'f_waypointPathRunnable) t)
        (jm_setUnitLayer_1 (JR.lexicalField this 'f_waypointPathRunnable) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (jm_setTargetLayer_1 (JR.lexicalField this 'f_waypointPathRunnable) l_waypointLayer)
        (jm_runTask_1 (JR.lexicalField this 'f_pathFindingThreadPool) (JR.lexicalField this 'f_waypointPathRunnable)))))

    
(unless (fboundp 'jm_removeWaypoint_2) (cl-defgeneric jm_removeWaypoint_2 (this p1 p2)))
(cl-defmethod jm_removeWaypoint_2 ((this UnitWaypointBehavior2) l_waypointLayer l_reason)
  (let ()
    (cl-block jreturn
        (jm_removeWaypoint_4 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this l_waypointLayer l_reason)
        (jm_remove_1 (JR.lexicalField this 'f_targetList) l_waypointLayer)
        (jm_removeWaypointList_3 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) this (JR.lexicalField this 'f_targetList))
        (if (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) l_waypointLayer)
            (progn
            (jm_removeWaypointClear_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
            (jm_clearTarget_0 this))))))

    
(unless (fboundp 'jm_clearTarget_0) (cl-defgeneric jm_clearTarget_0 (this)))
(cl-defmethod jm_clearTarget_0 ((this UnitWaypointBehavior2))
  (let (l_MAX)
    (cl-block jreturn
        (jm_clearTarget_1 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))
        (jm_setCurrentTargetLayerInterface_1 this (CollidableDestroyableDamageableLayer.jm_getNullInstance_0))
        (jm_setTrackingWaypoint_1 this nil)
        (setf l_MAX (Integer.jstatic_MAX_VALUE))
        (jm_setCurrentTargetDistance_1 this l_MAX)
        (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer))))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this UnitWaypointBehavior2))
  (let (l_list l_layerInterface l_index)
    (cl-block jreturn
        (setf l_list (JR.lexicalField this 'f_targetList))
        (if (= (jm_size_0 l_list) 0)
            (progn
            (cl-return-from jreturn t)))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_layerInterface (jm_get_1 l_list l_index))
            (if (jm_isWaypointListEmptyOrOnlyTargets_0 l_layerInterface)
                (progn
                (cl-return-from jreturn nil))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isCloseRange_2) (cl-defgeneric jm_isCloseRange_2 (this p1 p2)))
(cl-defmethod jm_isCloseRange_2 ((this UnitWaypointBehavior2) l_layerInterface l_targetDistance)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (< l_targetDistance (JR.i32 (+ (JR.lexicalField this 'f_closeRange) (jm_getHalfHeight_0 l_layerInterface))))))))

    
(unless (fboundp 'jm_isInSensorRange_2) (cl-defgeneric jm_isInSensorRange_2 (this p1 p2)))
(cl-defmethod jm_isInSensorRange_2 ((this UnitWaypointBehavior2) l_layerInterface l_targetDistance)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (< l_targetDistance (JR.i32 (+ (JR.lexicalField this 'f_sensorRange) (jm_getHalfHeight_0 l_layerInterface))))))))

    
(unless (fboundp 'jm_getCurrentTargetingStateString_0) (cl-defgeneric jm_getCurrentTargetingStateString_0 (this)))
(cl-defmethod jm_getCurrentTargetingStateString_0 ((this UnitWaypointBehavior2))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (not (eq (JR.lexicalField this 'f_currentTargetLayerInterfaceP) (CollidableDestroyableDamageableLayer.jm_getNullInstance_0)))
            (progn
            (jm_append_1 l_stringBuffer (UnitWaypointBehavior2.jstatic_TARGET_LAYER))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_currentTargetLayerInterfaceP)))
            (jm_append_1 l_stringBuffer " with ")
            (jm_append_1 l_stringBuffer (UnitWaypointBehavior2.jstatic_TARGET_DISTANCE))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (jm_appendint_1 l_stringBuffer (jm_getCurrentTargetDistance_0 this))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_addWaypointFromUser_1) (cl-defgeneric jm_addWaypointFromUser_1 (this p1)))
(cl-defmethod jm_addWaypointFromUser_1 ((this UnitWaypointBehavior2) l_advancedRTSGameLayer)
  (if (or (and l_advancedRTSGameLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AdvancedRTSGameLayer) (not (JR.instanceOf l_advancedRTSGameLayer 'AdvancedRTSGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isDestroyed_0 l_advancedRTSGameLayer)
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Trying to add a dead: " (JR.str l_advancedRTSGameLayer))))))
        (jm_addWaypointFromUser_2 (slot-value (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) 'f_waypoint2LogHelperP) (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_advancedRTSGameLayer)
        (jm_clear_0 (JR.lexicalField this 'f_targetList))
        (jm_add_1 (JR.lexicalField this 'f_targetList) l_advancedRTSGameLayer)
        (jm_clearTarget_0 this)))))

    
(unless (fboundp 'jm_addBuildingChase_2) (cl-defgeneric jm_addBuildingChase_2 (this p1 p2)))
(cl-defmethod jm_addBuildingChase_2 ((this UnitWaypointBehavior2) l_allbinaryLayer l_cellPosition)
  (if (or (and l_allbinaryLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_allbinaryLayer 'AllBinaryLayer))) (and l_cellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_cellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (jm_getList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) l_allbinaryLayer))
            (progn
            (jm_add_1 (jm_getList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) l_allbinaryLayer)
            (jm_add_1 (jm_getPositionList_0 (JR.lexicalField this 'f_buildingSteeringVisitor)) l_cellPosition)))
        (if (not (jm_contains_1 (jm_getSteeringVisitorList_0 this) (JR.lexicalField this 'f_buildingSteeringVisitor)))
            (progn
            (jm_add_1 (jm_getSteeringVisitorList_0 this) (JR.lexicalField this 'f_buildingSteeringVisitor))))))))

    
(unless (fboundp 'jm_buildingChase_2) (cl-defgeneric jm_buildingChase_2 (this p1 p2)))
(cl-defmethod jm_buildingChase_2 ((this UnitWaypointBehavior2) l_allbinaryLayer l_cellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_buildingChase_2 (JR.lexicalField this 'f_associatedAdvancedRTSGameLayer) l_allbinaryLayer l_cellPosition)))))
(JR.inheritStatics "UnitWaypointBehavior2" "UnitWaypointBehavior")


(JR.classPackage "UnitWaypointBehavior2" "org.allbinary.game.layer.unit")

