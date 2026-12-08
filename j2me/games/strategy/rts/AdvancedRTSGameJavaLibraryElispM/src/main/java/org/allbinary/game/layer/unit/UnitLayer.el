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

(defclass UnitLayer (AdvancedRTSGameLayer)
  ((f_basicColorFactory :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_layerPartialCellPositionsUtil :initform nil)
   (f_layerDistanceUtil :initform nil)
   (f_angleFactory :initform nil)
   (f_cellPositionFactory :initform nil)
   (f_maxResourceLoad :initform 0)
   (f_vehicleProperties :initform nil)
   (f_accelerationBasicDecimal :initform nil)
   (f_decelerationBasicDecimal :initform nil)
   (f_trackingEvent :initform nil)
   (f_damageFloaters :initform nil)
   (f_damageFloatersPaintableInterface :initform nil)
   (f_healthBar :initform nil)
   (f_moveSoundInterface :initform nil)
   (f_initResourceAnimation :initform nil)
   (f_resourceAnimation :initform nil)
   (f_initPathAnimation :initform nil)
   (f_pathAnimation :initform nil)
   (f_captionAnimationHelper :initform nil)
   (f_decalAnimation :initform nil)
   (f_waypointLayerInterfaceFactoryInterface :initform nil)
   (f_resourceLoad :initform 0)
   (f_weaponRange :initform 0)
   (f_rtsLogHelper :initform nil)
   (f_rotationAnimationInterfaceP :initform nil)
   (f_movementAngle :initform nil)
   (f_steeringInsideGeographicMapCellPosition :initform nil)
   (f_sensorGeographicMapCellPositionList :initform nil)
   (f_CAPITAL_EVENT :initform nil)))

(JR.registerInterfaces (quote UnitLayer) (quote (BuildingEventListenerInterface TrackingEventListenerInterface )))

(defvar UnitLayer.jcell_partialPositionList :jnone)
(defun UnitLayer.jstatic_partialPositionList ()
  (when (eq UnitLayer.jcell_partialPositionList :jnone) (setq UnitLayer.jcell_partialPositionList nil) (setq UnitLayer.jcell_partialPositionList (BasicArrayListS.jnew_1 4)))
  UnitLayer.jcell_partialPositionList)
(defun UnitLayer.jset_partialPositionList (value) (setq UnitLayer.jcell_partialPositionList value))
(gv-define-simple-setter UnitLayer.jstatic_partialPositionList UnitLayer.jset_partialPositionList)

(defvar UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER :jnone)
(defun UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER ()
  (when (eq UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER :jnone) (setq UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 0) (setq UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER 6))
  UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER)
(defun UnitLayer.jset_SENSOR_RANGE_MULTIPLIER (value) (setq UnitLayer.jcell_SENSOR_RANGE_MULTIPLIER value))
(gv-define-simple-setter UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER UnitLayer.jset_SENSOR_RANGE_MULTIPLIER)

(defvar UnitLayer.jcell_MOVE :jnone)
(defun UnitLayer.jstatic_MOVE ()
  (when (eq UnitLayer.jcell_MOVE :jnone) (setq UnitLayer.jcell_MOVE nil) (setq UnitLayer.jcell_MOVE "Moving"))
  UnitLayer.jcell_MOVE)
(defun UnitLayer.jset_MOVE (value) (setq UnitLayer.jcell_MOVE value))
(gv-define-simple-setter UnitLayer.jstatic_MOVE UnitLayer.jset_MOVE)

    
(defun UnitLayer.jnew_25 (l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_vehicleProperties l_healthInterface l_maxResourceLoad l_moveSoundInterface l_waypointLayerInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_decalAnimationInterfaceFactoryInterface l_resourceAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_direction l_x l_y l_z l_viewPosition)
  (let ((this (make-instance 'UnitLayer)))
    (UnitLayer.jinit_25 this l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_vehicleProperties l_healthInterface l_maxResourceLoad l_moveSoundInterface l_waypointLayerInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_decalAnimationInterfaceFactoryInterface l_resourceAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_direction l_x l_y l_z l_viewPosition)
    this))

(defun UnitLayer.jinit_25 (this l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_vehicleProperties l_healthInterface l_maxResourceLoad l_moveSoundInterface l_waypointLayerInterfaceFactoryInterface l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_decalAnimationInterfaceFactoryInterface l_resourceAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_direction l_x l_y l_z l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface (WaypointRTSFormInput.jnew_2 l_groupInterface t) l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
    (setf (slot-value this 'f_basicColorFactory) (BasicColorFactory.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_layerPartialCellPositionsUtil) (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_angleFactory) (AngleFactory.jm_getInstance_0))
    (setf (slot-value this 'f_cellPositionFactory) (CellPositionFactory.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_accelerationBasicDecimal) (BasicDecimal.jnew_1 1600))
    (setf (slot-value this 'f_decelerationBasicDecimal) (BasicDecimal.jnew_1 (JR.i32 (- 1000))))
    
    
    
    
    
    
    (setf (slot-value this 'f_resourceAnimation) (jm_getInstance_1 (NullIndexedAnimationFactory.jm_getFactoryInstance_0) 0))
    
    (setf (slot-value this 'f_pathAnimation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
    (setf (slot-value this 'f_captionAnimationHelper) (CaptionAnimationHelper.jnew_5 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (LayerCaptionResources.jm_getInstance_0) 'f_RESOURCE)) 0) (JR.i32 (- 23)) (JR.i32 (- 25)) 6 0))
    
    
    (setf (slot-value this 'f_resourceLoad) 0)
    
    (setf (slot-value this 'f_rtsLogHelper) (RTSLayerLogHelper.jm_getInstance_0))
    
    (setf (slot-value this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_NOT_ANGLE))
    (setf (slot-value this 'f_steeringInsideGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_sensorGeographicMapCellPositionList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_CAPITAL_EVENT) (CapitalEvent.jnew_1 this)) nil)
        (jm_setCollidableInferface_1 this (CollidableUnitBehavior.jnew_1 t))
        (setf (JR.lexicalField this 'f_waypointLayerInterfaceFactoryInterface) l_waypointLayerInterfaceFactoryInterface)
        (setf (JR.lexicalField this 'f_maxResourceLoad) (jm_shortValue_0 l_maxResourceLoad))
        (setf (JR.lexicalField this 'f_moveSoundInterface) l_moveSoundInterface)
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_DAMAGE_FLOATERS))
            (progn
            (setf (JR.lexicalField this 'f_damageFloaters) (PtsDamageFloaters.jnew_1 this))
            (setf (JR.lexicalField this 'f_damageFloatersPaintableInterface) (JR.lexicalField this 'f_damageFloaters)))
            (progn
            (setf (JR.lexicalField this 'f_damageFloatersPaintableInterface) (NullPaintable.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_damageFloaters) (DamageFloaters.jnew_0))))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_HEALTH_BARS))
            (progn
            (setf (JR.lexicalField this 'f_healthBar) (HealthBar.jnew_4 this (jm_getHealthInterface_0 this) (HealthBarTwodAnimation.jnew_2 this (slot-value (BasicHudFactory.jm_getInstance_0) 'f_BOTTOMLEFT)) (JR.i32 (- 1)))))
            (progn
            (setf (JR.lexicalField this 'f_healthBar) (NullPaintable.jm_getInstance_0))))
        (setf (JR.lexicalField this 'f_decalAnimation) (jm_getInstance_1 l_decalAnimationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_initResourceAnimation) (jm_getInstance_1 l_resourceAnimationInterfaceFactoryInterface 0))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_initResourceAnimation) l_direction)
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_decalAnimation) l_direction)
        (setf (JR.lexicalField this 'f_rotationAnimationInterfaceP) (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface))
        (jm_setFrameByDirection_1 (JR.lexicalField this 'f_rotationAnimationInterfaceP) l_direction)
        (jm_setMaxLevel_1 this 12)
        (setf (JR.lexicalField this 'f_vehicleProperties) l_vehicleProperties)
        (setf (JR.lexicalField this 'f_trackingEvent) (TrackingEvent.jnew_1 this))
        (setf (JR.lexicalField this 'f_initPathAnimation) (PathAnimation.jnew_2 this (LinePathRelativeAnimation.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this UnitLayer) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (jm_setAllBinaryGameLayerManager_1 (JR.lexicalField this 'f_initPathAnimation) l_allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (cl-defgeneric jm_updateWaypointBehavior_1 (this p1)))
(cl-defmethod jm_updateWaypointBehavior_1 ((this UnitLayer) l_geographicMapInterface)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_hashtable l_features l_waypoint)
    (cl-block jreturn
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_groupCommonFactory) 'f_ID) (jm_getGroupInterface_0 this))
        (jm_put_2 l_hashtable (Layer.jstatic_ID) this)
        (jm_put_2 l_hashtable (AllBinaryGameLayerManager.jstatic_ID) (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
        (jm_setWaypointBehavior_1 this (UnitWaypointBehavior2.jnew_2 this (jm_getNextInstance_4 (JR.lexicalField this 'f_waypointLayerInterfaceFactoryInterface) l_hashtable (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (JR.lexicalField this 'f_z))))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_waypoint (if (J2MEUtil.jm_isHTML_0) (MultipassNoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0)) (NoCacheWaypoint.jnew_2 this (AttackSound.jm_getInstance_0))))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) l_waypoint)
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_updateWaypointBehavior_1) this l_geographicMapInterface)
        (jm_initRangeHack_0 this)))))

    
(unless (fboundp 'jm_construct_1) (cl-defgeneric jm_construct_1 (this p1)))
(cl-defmethod jm_construct_1 ((this UnitLayer) l_rtsPlayerLayerInterface)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_construct_1) this l_rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this)
        (jm_addListenerInterface_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 this) 0)) (jm_getUnitWaypointBehavior_0 this))
        (jm_addListenerInterface_1 (BuildingEventHandler.jm_getInstance_0) this)
        (jm_setCurrentPathGeographicMapCellPosition_1 (jm_getUnitWaypointBehavior_0 this) (jm_getCurrentGeographicMapCellPosition_0 this))
        (jm_updateSensorGeographicMapCellPositionList_0 this)
        (jm_setLastPathGeographicMapCellPosition_1 (jm_getUnitWaypointBehavior_0 this) (jm_getCurrentPathGeographicMapCellPosition_0 (jm_getUnitWaypointBehavior_0 this))))))

    
(unless (fboundp 'jm_updateSensorGeographicMapCellPositionList_0) (cl-defgeneric jm_updateSensorGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_updateSensorGeographicMapCellPositionList_0 ((this UnitLayer))
  (let (l_currentGeographicMapCellPosition l_sensorRange l_geographicMapCompositeInterface l_geographicMapInterface l_tiledLayer l_totalCells l_geographicMapCellPositionFactory l_column l_row l_lastColumn l_lastRow l_firstColumn l_firstRow l_geographicMapCellPosition l_index2 l_index)
    (cl-block jreturn
        (if (jm_shouldProcess_0 (VisibleCellPositionsSingleton.jm_getInstance_0))
            (progn
            (setf l_currentGeographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 this))
            (jm_clear_0 (JR.lexicalField this 'f_sensorGeographicMapCellPositionList))
            (jm_add_1 (JR.lexicalField this 'f_sensorGeographicMapCellPositionList) l_currentGeographicMapCellPosition)
            (setf l_sensorRange (JR.i32 (* (JR.lexicalField this 'f_weaponRange) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
            (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
            (setf l_totalCells (JR.idiv (JR.idiv l_sensorRange (jm_getCellHeight_0 l_tiledLayer)) 2))
            (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
            (setf l_column (jm_getColumn_0 l_currentGeographicMapCellPosition))
            (setf l_row (jm_getRow_0 l_currentGeographicMapCellPosition))
            (setf l_lastColumn (JR.i32 (+ l_column l_totalCells)))
            (setf l_lastRow (JR.i32 (+ l_row l_totalCells)))
            (if (> l_lastColumn (jm_getColumns_0 l_tiledLayer))
                (progn
                (setf l_lastColumn (jm_getColumns_0 l_tiledLayer))))
            (if (> l_lastRow (jm_getRows_0 l_tiledLayer))
                (progn
                (setf l_lastRow (jm_getRows_0 l_tiledLayer))))
            (setf l_firstColumn (JR.i32 (- l_column l_totalCells)))
            (setf l_firstRow (JR.i32 (- l_row l_totalCells)))
            (if (< l_firstColumn 0)
                (progn
                (setf l_firstColumn 0)))
            (if (< l_firstRow 0)
                (progn
                (setf l_firstRow 0)))
            (progn
                (setf l_index (JR.i32 (- l_lastColumn 1)))
                (cl-block jbreak (while (>= l_index l_firstColumn)
                    (cl-block jcontinue
                (progn
                    (setf l_index2 (JR.i32 (- l_lastRow 1)))
                    (cl-block jbreak (while (>= l_index2 l_firstRow)
                        (cl-block jcontinue
                    (setf l_geographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory l_index l_index2))
                    (if (not (jm_contains_1 (JR.lexicalField this 'f_sensorGeographicMapCellPositionList) l_geographicMapCellPosition))
                        (progn
                        (jm_add_1 (JR.lexicalField this 'f_sensorGeographicMapCellPositionList) l_geographicMapCellPosition))))
                        (setf l_index2 (JR.i32 (- l_index2 1)))))))
                    (setf l_index (JR.i32 (- l_index 1)))))))))))

    
(unless (fboundp 'jm_getSensorGeographicMapCellPositionList_0) (cl-defgeneric jm_getSensorGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSensorGeographicMapCellPositionList_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sensorGeographicMapCellPositionList)))))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathAnimation) (JR.lexicalField this 'f_initPathAnimation))
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_select_0) this))))

    
(unless (fboundp 'jm_deselect_0) (cl-defgeneric jm_deselect_0 (this)))
(cl-defmethod jm_deselect_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathAnimation) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_deselect_0) this))))

    
(unless (fboundp 'jm_setSelected_1) (cl-defgeneric jm_setSelected_1 (this p1)))
(cl-defmethod jm_setSelected_1 ((this UnitLayer) l_selected)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setSelected_1) this l_selected)
        (if l_selected
            (progn
            (if (JR.lexicalField this 'f_debug)
                (progn
                (setf (JR.lexicalField this 'f_rtsLogHelper) (RTSLayerSelectedLogHelper.jm_getInstance_0))))
            (setf (JR.lexicalField this 'f_rtsLayer2LogHelper) (RTSLayer2SelectedLogHelper.jm_getInstance_0)))
            (progn
            (if (JR.lexicalField this 'f_debug)
                (progn
                (setf (JR.lexicalField this 'f_rtsLogHelper) (RTSLayerLogHelper.jm_getInstance_0))))
            (setf (JR.lexicalField this 'f_rtsLayer2LogHelper) (RTSLayer2LogHelper.jm_getInstance_0)))))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (cl-defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_1 ((this UnitLayer) l_pathsList)
  (let (l_closestIndex l_shortestDistance l_currentDistance l_geographicMapCellPositionBasicArrayList l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (jm_setClosestGeographicMapCellHistory_2 (JR.lexicalField this 'f_rtsLogHelper) this l_pathsList)
        (setf l_closestIndex (JR.i32 (- 1)))
        (setf l_shortestDistance (Integer.jstatic_MAX_VALUE))
        (setf l_currentDistance (Integer.jstatic_MAX_VALUE))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_pathsList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_geographicMapCellPositionBasicArrayList (jm_get_1 l_pathsList l_index))
            (setf l_geographicMapCellPosition (jm_get_1 l_geographicMapCellPositionBasicArrayList (JR.i32 (- (jm_size_0 l_geographicMapCellPositionBasicArrayList) 1))))
            (setf l_currentDistance (jm_getDistanceAt_2 (JR.lexicalField this 'f_layerDistanceUtil) this (jm_getMidPoint_0 l_geographicMapCellPosition)))
            (if (< l_currentDistance l_shortestDistance)
                (progn
                (setf l_shortestDistance l_currentDistance)
                (setf l_closestIndex l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (if (>= l_closestIndex 0)
            (progn
            (setf l_geographicMapCellPositionBasicArrayList (jm_get_1 l_pathsList l_closestIndex))
            (setf l_geographicMapCellPosition (jm_get_1 l_geographicMapCellPositionBasicArrayList 0))
            (jm_teleportTo_1 this l_geographicMapCellPosition))))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this UnitLayer) l_geographicMapCellHistory l_geographicMapCellPositionBasicArrayList)
  (let ()
    (cl-block jreturn
        (jm_trackAll_1 l_geographicMapCellHistory l_geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this UnitLayer) l_trackingEvent)
  (let (l_layerInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_layerInterface (jm_getLayerInterface_0 l_trackingEvent))
            (if (not (eq (aref (jm_getGroupInterface_0 l_layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
                (progn
                (jm_add_1 (jm_getPossibleTargetList_0 (jm_getUnitWaypointBehavior_0 this)) l_layerInterface)
                (jm_onMovementFound_1 l_layerInterface (jm_getTrackingEvent_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onMovement" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onMovementFound_1) (cl-defgeneric jm_onMovementFound_1 (this p1)))
(cl-defmethod jm_onMovementFound_1 ((this UnitLayer) l_trackingEvent)
  (let (l_layerInterface)
    (cl-block jreturn
        (setf l_layerInterface (jm_getLayerInterface_0 l_trackingEvent))
        (if (not (eq (aref (jm_getGroupInterface_0 l_layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
            (progn
            (jm_add_1 (jm_getPossibleTargetList_0 (jm_getUnitWaypointBehavior_0 this)) l_layerInterface))))))

    
(unless (fboundp 'jm_initRangeHack_0) (cl-defgeneric jm_initRangeHack_0 (this)))
(cl-defmethod jm_initRangeHack_0 ((this UnitLayer))
  (let (l_basicWeaponPart l_weaponProperties l_sensorRange)
    (cl-block jreturn
        (setf l_basicWeaponPart (aref (jm_getPartInterfaceArray_0 this) 0))
        (setf l_weaponProperties (jm_getWeaponProperties_0 l_basicWeaponPart))
        (setf (JR.lexicalField this 'f_weaponRange) (jm_getRange_0 l_weaponProperties))
        (setf (JR.lexicalField this 'f_initRangeAnimation) (AdjustedCircleAnimation.jm_createW_4 (JR.lexicalField this 'f_weaponRange) (JR.lexicalField this 'f_weaponRange) (jm_getWidth_0 this) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN)))
        (setf l_sensorRange (JR.i32 (* (JR.lexicalField this 'f_weaponRange) (UnitLayer.jstatic_SENSOR_RANGE_MULTIPLIER))))
        (setf (JR.lexicalField this 'f_initSensorRangeAnimation) (AdjustedCircleAnimation.jm_createW_4 l_sensorRange l_sensorRange (jm_getWidth_0 this) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED)))
        (jm_initRange_1 (jm_getUnitWaypointBehavior_0 this) (JR.lexicalField this 'f_weaponRange))
        (setf (slot-value (JR.lexicalField this 'f_fireTimeHelper) 'f_delay) (JR.i32 (jm_getReloadTime_0 l_weaponProperties))))))

    
(unless (fboundp 'jm_processBuiltTick_1) (cl-defgeneric jm_processBuiltTick_1 (this p1)))
(cl-defmethod jm_processBuiltTick_1 ((this UnitLayer) l_allBinaryLayerManager)
  (let (l_currentFrame l_size)
    (cl-block jreturn
        (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
            (progn
            (if (jm_isReadyForExplosion_0 this)
                (progn
                (setf l_currentFrame (jm_getFrame_0 (JR.lexicalField this 'f_destroyAnimationInterface)))
                (setf l_size (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_destroyAnimationInterface)) 1)))
                (if (= l_currentFrame l_size)
                    (progn
                    (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
                        (progn
                        (jm_setDestroyed_1 this t))))
                    (progn
                    (jm_nextFrame_0 (JR.lexicalField this 'f_destroyAnimationInterface)))))
                (progn
                (jm_setAnimationInterface_1 this (JR.lexicalField this 'f_destroyAnimationInterface))
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (ExplosionBasicSound.jm_getInstance_0))
                (jm_onSmallShakeEvent_0 (JR.lexicalField this 'f_shakeListener))
                (jm_vibrate_3 (JR.lexicalField this 'f_vibration) (JR.lexicalField this 'f_duration) 0 0)
                (jm_setReadyForExplosion_1 this t))))
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_processBuiltTick_1) this l_allBinaryLayerManager)))
        (jm_tick_0 (JR.lexicalField this 'f_captionAnimationHelper))
        (jm_processTick_1 (jm_getUnitWaypointBehavior_0 this) l_allBinaryLayerManager))))

    
(unless (fboundp 'jm_teleportTo_1) (cl-defgeneric jm_teleportTo_1 (this p1)))
(cl-defmethod jm_teleportTo_1 ((this UnitLayer) l_geographicMapCellPosition)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getMidPoint_0 l_geographicMapCellPosition))
        (jm_setPosition_3 this (JR.i32 (- (jm_getX_0 l_point) (jm_getHalfWidth_0 this))) (JR.i32 (- (jm_getY_0 l_point) (jm_getHalfHeight_0 this))) (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellPosition_0 ((this UnitLayer))
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_geographicMapCellPosition l_raceTrackGeographicMap)
    (cl-block jreturn
        (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_geographicMapCellPosition (jm_getCellPositionAtXY_2 l_geographicMapInterface (JR.i32 (+ (JR.lexicalField this 'f_x) (jm_getHalfWidth_0 this))) (JR.i32 (+ (JR.lexicalField this 'f_y) (jm_getHalfHeight_0 this)))))
        (setf l_raceTrackGeographicMap l_geographicMapInterface)
        (if (not (jm_isValid_1 l_raceTrackGeographicMap l_geographicMapCellPosition))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "Position is not really on the map: " (JR.str l_geographicMapCellPosition))))))
        (cl-return-from jreturn l_geographicMapCellPosition))))

    
(unless (fboundp 'jm_fire_2) (cl-defgeneric jm_fire_2 (this p1 p2)))
(cl-defmethod jm_fire_2 ((this UnitLayer) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_fireTimeHelper))
            (progn
            (jm_fireAll_1 this l_layerManager))
            (progn
            (jm_reload_0 this))))))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (jm_previousRotation_0 (JR.lexicalField this 'f_initResourceAnimation))
        (jm_previousRotation_0 (JR.lexicalField this 'f_decalAnimation))
        (jm_previousRotation_0 (JR.lexicalField this 'f_rotationAnimationInterfaceP)))))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (jm_nextRotation_0 (JR.lexicalField this 'f_initResourceAnimation))
        (jm_nextRotation_0 (JR.lexicalField this 'f_decalAnimation))
        (jm_nextRotation_0 (JR.lexicalField this 'f_rotationAnimationInterfaceP)))))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this UnitLayer))
  (let (l_velocityProperties)
    (cl-block jreturn
        (setf l_velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (if (not (jm_isOverXYMaxForwardVelocity_0 l_velocityProperties))
            (progn
            (jm_accelerate_1 this (JR.lexicalField this 'f_decelerationBasicDecimal)))))))

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this UnitLayer))
  (let (l_velocityProperties)
    (cl-block jreturn
        (setf l_velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (if (not (jm_isOverXYMaxForwardVelocity_0 l_velocityProperties))
            (progn
            (jm_accelerate_1 this (JR.lexicalField this 'f_accelerationBasicDecimal)))))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_RIGHT)) (SpecialRightGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_LEFT)) (SpecialLeftGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)) (SpecialFireGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_POUND)) (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_KEY_NUM0)))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_DOWN)) (SpecialDownGameInputProcessor.jnew_1 this))
        (setf (aref (JR.lexicalField this 'f_inputProcessorArray) (Canvas.jstatic_UP)) (SpecialUpGameInputProcessor.jnew_1 this))
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_initInputProcessors_0) this))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this UnitLayer) l_layerManager)
  (let (l_list l_size l_anyType l_key l_index)
    (cl-block jreturn
        (setf l_list (jm_getGameKeyEventList_0 this))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 l_list l_index))
            (setf l_key (GameKeyEventUtil.jm_getKey_1 l_anyType))
            (jm_processEvent_2 (aref (JR.lexicalField this 'f_inputProcessorArray) l_key) l_layerManager (GameKeyEvent.jstatic_NONE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_clear_0 l_list)
        (jm_groundFriction_0 this)
        (jm_move_0 this))))

    
(unless (fboundp 'jm_accelerate_1) (cl-defgeneric jm_accelerate_1 (this p1)))
(cl-defmethod jm_accelerate_1 ((this UnitLayer) l_accelerate)
  (let ()
    (cl-block jreturn
        (jm_addVelocityi_3 (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)) (jm_getUnscaled_0 l_accelerate) (JR.i32 (jm_getAngle_0 (jm_getAngleInfoP_0 (JR.lexicalField this 'f_rotationAnimationInterfaceP)))) 90))))

    
(unless (fboundp 'jm_fireAll_1) (cl-defgeneric jm_fireAll_1 (this p1)))
(cl-defmethod jm_fireAll_1 ((this UnitLayer) l_layerManager)
  (let (l_angleInfo l_angle l_salvoInterface)
    (cl-block jreturn
        (setf l_angleInfo (jm_getAngleInfoP_0 (JR.lexicalField this 'f_rotationAnimationInterfaceP)))
        (setf l_angle (JR.i32 (JR.i32 (+ (jm_getAngle_0 l_angleInfo) (JR.lexicalField this 'f_slightAngle)))))
        (jm_put_2 (JR.lexicalField this 'f_hashtable) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 1) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.i32 (jm_getValue_0 (jm_getAt_1 (AngleFactory.jm_getInstance_0) l_angle)))))
        (setf l_salvoInterface (aref (jm_getPartInterfaceArray_0 this) 0))
        (jm_process_3 l_salvoInterface l_layerManager (JR.i16 l_angle) (JR.i16 90)))))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (if (> (jm_getLevel_0 this) 1)
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_downgrade_0) this))))))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_upgrade_0) this)
        (jm_initRangeHack_0 this))))

    
(unless (fboundp 'jm_groundFriction_0) (cl-defgeneric jm_groundFriction_0 (this)))
(cl-defmethod jm_groundFriction_0 ((this UnitLayer))
  (let (l_vehicleFrictionProperties)
    (cl-block jreturn
        (setf l_vehicleFrictionProperties (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 this)))
        (jm_friction_2 (jm_getVehicleFrictionProperties_0 (jm_getVehicleProperties_0 this)) (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)) (jm_getTireFrictionNominator_0 l_vehicleFrictionProperties)))))

    
(unless (fboundp 'jm_trackTo_1) (cl-defgeneric jm_trackTo_1 (this p1)))
(cl-defmethod jm_trackTo_1 ((this UnitLayer) l_reason)
  (let (l_waypointBehaviorBase l_nextUnvisitedPathGeographicMapCellPosition l_point l_dx l_dy)
    (cl-block jreturn
        (setf l_waypointBehaviorBase (JR.lexicalField this 'f_waypointBehaviorBase))
        (setf l_nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 l_waypointBehaviorBase))
        (setf l_point (jm_getMidPoint_0 l_nextUnvisitedPathGeographicMapCellPosition))
        (setf l_dx (JR.i32 (- (JR.i32 (+ (jm_getXP_0 this) (jm_getHalfWidth_0 this))) (jm_getX_0 l_point))))
        (setf l_dy (JR.i32 (- (JR.i32 (+ (jm_getYP_0 this) (jm_getHalfHeight_0 this))) (jm_getY_0 l_point))))
        (jm_trackTo_5 (JR.lexicalField this 'f_rtsLogHelper) this l_nextUnvisitedPathGeographicMapCellPosition l_dx l_dy l_reason)
        (jm_trackToDXY_2 this l_dx l_dy))))

    
(unless (fboundp 'jm_trackToDXY_2) (cl-defgeneric jm_trackToDXY_2 (this p1 p2)))
(cl-defmethod jm_trackToDXY_2 ((this UnitLayer) l_dx l_dy)
  (let (l_angleOfTarget)
    (cl-block jreturn
        (setf l_angleOfTarget 0)
        (jm_trackToDXYTargetAngle_3 this l_dx l_dy l_angleOfTarget))))

    
(unless (fboundp 'jm_turnTo_3) (cl-defgeneric jm_turnTo_3 (this p1 p2 p3)))
(cl-defmethod jm_turnTo_3 ((this UnitLayer) l_dx l_dy l_targetAngle)
  (let (l_waypointBehaviorBase l_nextUnvisitedPathGeographicMapCellPosition l_evading l_angleInfo l_angle l_gameKeyEventFactory l_deltaAngle2)
    (cl-block jreturn
        (setf l_waypointBehaviorBase (JR.lexicalField this 'f_waypointBehaviorBase))
        (setf l_nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 l_waypointBehaviorBase))
        (setf l_evading nil)
        (if (eq (jm_getSensorAction_0 (jm_getUnitWaypointBehavior_0 this)) (slot-value (SensorActionFactory.jm_getInstance_0) 'f_EVADE))
            (progn
            (jm_evade_1 (JR.lexicalField this 'f_rtsLogHelper) this)
            (setf l_evading t)
            (setf l_targetAngle (JR.i32 (+ l_targetAngle 180)))))
        (setf l_angleInfo (jm_getAngleInfoP_0 (JR.lexicalField this 'f_rotationAnimationInterfaceP)))
        (setf l_angle (jm_adjustAngleToFrameAngle_1 (FrameUtil.jm_getInstance_0) (JR.i32 (- (JR.i32 (jm_getAngle_0 l_angleInfo)) 270))))
        (jm_turnTo_8 (JR.lexicalField this 'f_rtsLogHelper) this l_dx l_dy l_angleInfo l_angle (JR.lexicalField this 'f_movementAngle) l_evading l_targetAngle)
        (setf l_gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (and (= l_dx 0) (= l_dy 0))
            (progn
            (jm_doneMoving_1 (JR.lexicalField this 'f_rtsLogHelper) this)
            (cl-return-from jreturn t))
            (if (= (JR.i32 (jm_getValue_0 (JR.lexicalField this 'f_movementAngle))) l_angle)
            (progn
            (if (and (> l_dx 0) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_LEFT)))
                (progn
                (jm_movingLeft_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                (cl-return-from jreturn nil)))
            (if (and (< l_dx 0) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_RIGHT)))
                (progn
                (jm_movingRight_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                (cl-return-from jreturn nil)))
            (if (and (> l_dy 0) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_UP)))
                (progn
                (jm_movingUp_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                (cl-return-from jreturn nil)))
            (if (and (< l_dy 0) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_DOWN)))
                (progn
                (jm_movingDown_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                (cl-return-from jreturn nil)))
            (jm_currentMoveEnded_1 (JR.lexicalField this 'f_rtsLogHelper) this)
            (if (or (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_LEFT)) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_RIGHT)))
                (progn
                (jm_handleDeltalY_2 this l_dx l_dy))
                (if (or (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_UP)) (eq (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_DOWN)))
                (progn
                (jm_handleDeltalX_2 this l_dx l_dy))))
            (cl-return-from jreturn t))
            (progn
            (if (not (eq l_nextUnvisitedPathGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                (progn
                (if (not (eq (JR.lexicalField this 'f_steeringInsideGeographicMapCellPosition) l_nextUnvisitedPathGeographicMapCellPosition))
                    (progn
                    (if (and (> (abs l_dx) (abs l_dy)) (/= l_dy 0))
                        (progn
                        (jm_handleDeltalY_2 this l_dx l_dy))
                        (if (/= l_dx 0)
                        (progn
                        (jm_handleDeltalX_2 this l_dx l_dy))
                        (progn
                        (jm_handleDeltalY_2 this l_dx l_dy))))))
                (setf l_deltaAngle2 (JR.i32 (- (jm_getValue_0 (JR.lexicalField this 'f_movementAngle)) l_angle)))
                (if (> l_deltaAngle2 0)
                    (progn
                    (jm_rotateRight_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                    (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_RIGHT))))
                    (progn
                    (jm_rotateLeft_1 (JR.lexicalField this 'f_rtsLogHelper) this)
                    (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_LEFT)))))
                (cl-return-from jreturn t))
                (progn
                (jm_noRotation_1 (JR.lexicalField this 'f_rtsLogHelper) this)))
            (cl-return-from jreturn nil)))))))

    
(unless (fboundp 'jm_handleDeltalX_2) (cl-defgeneric jm_handleDeltalX_2 (this p1 p2)))
(cl-defmethod jm_handleDeltalX_2 ((this UnitLayer) l_dx l_dy)
  (let (l_waypointBehaviorBase l_nextUnvisitedPathGeographicMapCellPosition)
    (cl-block jreturn
        (setf l_waypointBehaviorBase (JR.lexicalField this 'f_waypointBehaviorBase))
        (setf l_nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 l_waypointBehaviorBase))
        (if (> l_dx 0)
            (progn
            (setf (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_LEFT))
            (setf (JR.lexicalField this 'f_steeringInsideGeographicMapCellPosition) l_nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (setf (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_RIGHT))
            (setf (JR.lexicalField this 'f_steeringInsideGeographicMapCellPosition) l_nextUnvisitedPathGeographicMapCellPosition)))
        (jm_handle_2 (JR.lexicalField this 'f_rtsLogHelper) this (JR.lexicalField this 'f_movementAngle)))))

    
(unless (fboundp 'jm_handleDeltalY_2) (cl-defgeneric jm_handleDeltalY_2 (this p1 p2)))
(cl-defmethod jm_handleDeltalY_2 ((this UnitLayer) l_dx l_dy)
  (let (l_waypointBehaviorBase l_nextUnvisitedPathGeographicMapCellPosition)
    (cl-block jreturn
        (setf l_waypointBehaviorBase (JR.lexicalField this 'f_waypointBehaviorBase))
        (setf l_nextUnvisitedPathGeographicMapCellPosition (jm_getNextUnvisitedPathGeographicMapCellPosition_0 l_waypointBehaviorBase))
        (if (> l_dy 0)
            (progn
            (setf (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_UP))
            (setf (JR.lexicalField this 'f_steeringInsideGeographicMapCellPosition) l_nextUnvisitedPathGeographicMapCellPosition))
            (progn
            (setf (JR.lexicalField this 'f_movementAngle) (slot-value (JR.lexicalField this 'f_angleFactory) 'f_DOWN))
            (setf (JR.lexicalField this 'f_steeringInsideGeographicMapCellPosition) l_nextUnvisitedPathGeographicMapCellPosition)))
        (jm_handle_2 (JR.lexicalField this 'f_rtsLogHelper) this (JR.lexicalField this 'f_movementAngle)))))

    
(unless (fboundp 'jm_trackToDXYTargetAngle_3) (cl-defgeneric jm_trackToDXYTargetAngle_3 (this p1 p2 p3)))
(cl-defmethod jm_trackToDXYTargetAngle_3 ((this UnitLayer) l_dx l_dy l_targetAngle)
  (let (l_list l_steeringVisitor l_anyType l_index)
    (cl-block jreturn
        (setf l_list (jm_getSteeringVisitorList_0 (jm_getUnitWaypointBehavior_0 this)))
        (if (> (jm_size_0 l_list) 0)
            (progn
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_list) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_steeringVisitor (jm_get_1 l_list l_index))
                (setf l_anyType (jm_visit_1 l_steeringVisitor this))
                (if (null l_anyType)
                    (progn
                    (jm_removeAt_1 l_list l_index))))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (jm_fireOrMove_0 this))
            (if (not (jm_turnTo_3 this l_dx l_dy l_targetAngle))
            (progn
            (jm_fireOrMove_0 this)))))))

    
(unless (fboundp 'jm_fireOrMove_0) (cl-defgeneric jm_fireOrMove_0 (this)))
(cl-defmethod jm_fireOrMove_0 ((this UnitLayer))
  (let (l_gameKeyEventFactory)
    (cl-block jreturn
        (setf l_gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (jm_needToMove_0 (jm_getUnitWaypointBehavior_0 this))
            (progn
            (jm_steeringUp_1 (JR.lexicalField this 'f_rtsLayer2LogHelper) this)
            (if (and (JR.lexicalField this 'f_showMoreCaptionStates) (not (jm_isShowing_0 (JR.lexicalField this 'f_captionAnimationHelper))))
                (progn
                (jm_update_2 (JR.lexicalField this 'f_captionAnimationHelper) (UnitLayer.jstatic_MOVE) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_GREEN))))
            (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_UP))))
            (progn
            (jm_update_2 (JR.lexicalField this 'f_captionAnimationHelper) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_FIRE) (slot-value (JR.lexicalField this 'f_basicColorFactory) 'f_RED))
            (jm_steeringFireOrStop_1 (JR.lexicalField this 'f_rtsLayer2LogHelper) this)
            (jm_allStop_0 this)
            (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_KEY_NUM0)))
            (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 this)))))))

    
(unless (fboundp 'jm_move_0) (cl-defgeneric jm_move_0 (this)))
(cl-defmethod jm_move_0 ((this UnitLayer))
  (let (l_velocityProperties l_velocityXScaled l_velocityYScaled l_geographicMapCompositeInterface l_geographicMapInterface l_cellPosition l_allbinaryLayer l_tiledLayer l_tiledLayerUtil l_x l_y)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
            (setf l_velocityXScaled (JR.i64 (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties))))
            (setf l_velocityYScaled (JR.i64 (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties))))
            (jm_move_0 (jm_getUnitWaypointBehavior_0 this))
            (if (or (/= l_velocityXScaled 0) (/= l_velocityYScaled 0))
                (progn
                (jm_setMoving_1 (jm_getUnitWaypointBehavior_0 this) t)
                (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
                (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
                (jm_getAllDXY_5 (JR.lexicalField this 'f_layerPartialCellPositionsUtil) l_geographicMapInterface this (JR.i32 l_velocityXScaled) (JR.i32 l_velocityYScaled) (UnitLayer.jm_getPartialpositionlist_0))
                (setf l_cellPosition (jm_getCellPositionWithDrop_1 (DropCellPositionHistory.jm_getInstance_0) (UnitLayer.jm_getPartialpositionlist_0)))
                (if (eq l_cellPosition (slot-value (JR.lexicalField this 'f_cellPositionFactory) 'f_NONE))
                    (progn
                    (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
                    (setf l_tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
                    (setf l_x (JR.i32 (+ (JR.lexicalField this 'f_x) (JR.i32 l_velocityXScaled))))
                    (setf l_y (JR.i32 (+ (JR.lexicalField this 'f_y) (JR.i32 l_velocityYScaled))))
                    (setf l_x (jm_keepOnMapX_3 l_tiledLayerUtil l_tiledLayer l_x (jm_getWidth_0 this)))
                    (setf l_y (jm_keepOnMapY_3 l_tiledLayerUtil l_tiledLayer l_y (jm_getHeight_0 this)))
                    (jm_setPosition_3 this l_x l_y (JR.lexicalField this 'f_z)))
                    (progn
                    (setf l_allbinaryLayer (jm_getLayerInterface_1 (DropCellPositionHistory.jm_getInstance_0) l_cellPosition))
                    (jm_setMovingFromStopped_1 (jm_getUnitWaypointBehavior_0 this) nil)
                    (jm_addBuildingChase_2 (jm_getUnitWaypointBehavior_0 this) l_allbinaryLayer l_cellPosition)))))
            (if (jm_isMoving_0 (jm_getUnitWaypointBehavior_0 this))
                (progn
                (jm_fireEvent_1 (TrackingEventHandler.jm_getInstance_0) (jm_getTrackingEvent_0 this)))
                (progn
                (jm_setMovingFromStopped_1 (jm_getUnitWaypointBehavior_0 this) nil)))
            (if (and (jm_isMovingFromStopped_0 (jm_getUnitWaypointBehavior_0 this)) (jm_isVisible_0 this))
                (progn
                (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (JR.lexicalField this 'f_moveSoundInterface))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "move" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_allStop_0) (cl-defgeneric jm_allStop_0 (this)))
(cl-defmethod jm_allStop_0 ((this UnitLayer))
  (let (l_velocityProperties)
    (cl-block jreturn
        (setf l_velocityProperties (jm_getVelocityProperties_0 (jm_getVehicleProperties_0 this)))
        (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties) 0)
        (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) 0))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this UnitLayer) l_graphics)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_paint_1) this l_graphics)
            (setf l_viewPosition (jm_getViewPosition_0 this))
            (setf l_viewX (jm_getX_0 l_viewPosition))
            (setf l_viewY (jm_getY_0 l_viewPosition))
            (jm_paintXY_3 (JR.lexicalField this 'f_decalAnimation) l_graphics l_viewX l_viewY)
            (jm_paintXY_3 (JR.lexicalField this 'f_rangeAnimation) l_graphics l_viewX l_viewY)
            (jm_paintXY_3 (JR.lexicalField this 'f_sensorRangeAnimation) l_graphics l_viewX l_viewY)
            (jm_paint_1 (JR.lexicalField this 'f_damageFloatersPaintableInterface) l_graphics)
            (jm_paint_1 (JR.lexicalField this 'f_healthBar) l_graphics)
            (jm_paintXY_3 (JR.lexicalField this 'f_captionAnimationHelper) l_graphics l_viewX l_viewY)
            (jm_paintXY_3 (JR.lexicalField this 'f_pathAnimation) l_graphics l_viewX l_viewY)
            (jm_paintXY_3 (JR.lexicalField this 'f_resourceAnimation) l_graphics l_viewX l_viewY))))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (cl-defgeneric jm_onBuildingEvent_1 (this p1)))
(cl-defmethod jm_onBuildingEvent_1 ((this UnitLayer) l_event)
  (let (l_buildingLayer)
    (cl-block jreturn
        (setf l_buildingLayer (jm_getRtsLayer_0 l_event))
        (jm_moveAwayFromBuilding_1 (jm_getUnitWaypointBehavior_0 this) l_buildingLayer))))

    
(unless (fboundp 'jm_getVehicleProperties_0) (cl-defgeneric jm_getVehicleProperties_0 (this)))
(cl-defmethod jm_getVehicleProperties_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vehicleProperties)))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this UnitLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_damage_2) this l_damage l_damageType)
        (jm_add_1 (JR.lexicalField this 'f_damageFloaters) l_damage)
        (if (> l_damage 0)
            (progn
            (jm_damage_1 (jm_getHealthInterface_0 this) l_damage))))))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this UnitLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this UnitLayer) l_destroyed)
  (let (l_damage)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "setDestroyed")
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (WaypointEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 this) 0)) (jm_getUnitWaypointBehavior_0 this))
            (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this)
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) this)
            (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
                (progn
                (setf l_damage (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)))
                (if (> l_damage 10)
                    (progn
                    (jm_add_1 (SecondaryPlayerQueueFactory.jm_getInstance_0) (ExplosionBasicSound.jm_getInstance_0))
                    (if (< l_damage 100)
                        (progn
                        (jm_onSmallShakeEvent_0 (JR.lexicalField this 'f_shakeListener))
                        (jm_vibrate_3 (JR.lexicalField this 'f_vibration) (JR.lexicalField this 'f_duration) 0 0))
                        (if (< l_damage 1000)
                        (progn
                        (jm_onMediumShakeEvent_0 (JR.lexicalField this 'f_shakeListener))
                        (jm_vibrate_3 (JR.lexicalField this 'f_vibration) (JR.i32 (* (JR.lexicalField this 'f_duration) 2)) 0 0))
                        (if (< l_damage 3000)
                        (progn
                        (jm_onLargeShakeEvent_0 (JR.lexicalField this 'f_shakeListener))
                        (jm_vibrate_3 (JR.lexicalField this 'f_vibration) (JR.i32 (* (JR.lexicalField this 'f_duration) 4)) 0 0))))))))))))))

    
(unless (fboundp 'jm_getLoad_0) (cl-defgeneric jm_getLoad_0 (this)))
(cl-defmethod jm_getLoad_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_resourceLoad)))))

    
(unless (fboundp 'jm_clearResourceAnimation_0) (cl-defgeneric jm_clearResourceAnimation_0 (this)))
(cl-defmethod jm_clearResourceAnimation_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resourceAnimation) (jm_getInstance_1 (NullIndexedAnimationFactory.jm_getFactoryInstance_0) 0)))))

    
(unless (fboundp 'jm_setLoad_1) (cl-defgeneric jm_setLoad_1 (this p1)))
(cl-defmethod jm_setLoad_1 ((this UnitLayer) l_resource)
  (let ()
    (cl-block jreturn
        (if (> l_resource 0)
            (progn
            (setf (JR.lexicalField this 'f_resourceAnimation) (JR.lexicalField this 'f_initResourceAnimation)))
            (progn
            (jm_clearResourceAnimation_0 this)))
        (setf (JR.lexicalField this 'f_resourceLoad) l_resource))))

    
(unless (fboundp 'jm_addLoad_1) (cl-defgeneric jm_addLoad_1 (this p1)))
(cl-defmethod jm_addLoad_1 ((this UnitLayer) l_resource)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_resourceLoad) (JR.i32 (+ (JR.lexicalField this 'f_resourceLoad) l_resource))))))

    
(unless (fboundp 'jm_handleCost_1) (cl-defgeneric jm_handleCost_1 (this p1)))
(cl-defmethod jm_handleCost_1 ((this UnitLayer) l_ownerLayer)
  (let ()
    (cl-block jreturn
        (if (> (jm_getLoad_0 this) 0)
            (progn
            (jm_setValue_1 (JR.lexicalField this 'f_CAPITAL_EVENT) (jm_getLoad_0 this))
            (jm_fireEvent_1 (CapitalEventHandlerFactory.jm_getInstance_1 (aref (jm_getGroupInterface_0 l_ownerLayer) 0)) (JR.lexicalField this 'f_CAPITAL_EVENT))
            (jm_setLoad_1 this 0))))))

    
(unless (fboundp 'jm_createHudPaintable_0) (cl-defgeneric jm_createHudPaintable_0 (this)))
(cl-defmethod jm_createHudPaintable_0 ((this UnitLayer))
  (let (l_rtsLayerHudPaintable)
    (cl-block jreturn
        (setf l_rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (jm_setBasicColorP_1 l_rtsLayerHudPaintable (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 l_rtsLayerHudPaintable this)
        (cl-return-from jreturn l_rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this UnitLayer))
  (let (l_rtsLayerHudPaintable)
    (cl-block jreturn
        (setf l_rtsLayerHudPaintable (RTSLayerHudPaintable.jm_getInstance_0))
        (cl-return-from jreturn l_rtsLayerHudPaintable))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(defun UnitLayer.jm_getStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(unless (fboundp 'jm_getUnitWaypointBehavior_0) (cl-defgeneric jm_getUnitWaypointBehavior_0 (this)))
(cl-defmethod jm_getUnitWaypointBehavior_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWaypointBehavior_0 this)))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (cl-defgeneric jm_getTrackingEvent_0 (this)))
(cl-defmethod jm_getTrackingEvent_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_trackingEvent)))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (cl-defgeneric jm_getCaptionAnimationHelper_0 (this)))
(cl-defmethod jm_getCaptionAnimationHelper_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_captionAnimationHelper)))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (cl-defgeneric jm_isSelfUpgradeable_0 (this)))
(cl-defmethod jm_isSelfUpgradeable_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getMaxResourceLoad_0) (cl-defgeneric jm_getMaxResourceLoad_0 (this)))
(cl-defmethod jm_getMaxResourceLoad_0 ((this UnitLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxResourceLoad)))))

    
(defun UnitLayer.jm_getPartialpositionlist_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UnitLayer.jstatic_partialPositionList)))))
(JR.inheritStatics "UnitLayer" "AdvancedRTSGameLayer")
(JR.inheritStatics "UnitLayer" "BuildingEventListenerInterface")
(JR.inheritStatics "UnitLayer" "TrackingEventListenerInterface")


(JR.classPackage "UnitLayer" "org.allbinary.game.layer.unit")

