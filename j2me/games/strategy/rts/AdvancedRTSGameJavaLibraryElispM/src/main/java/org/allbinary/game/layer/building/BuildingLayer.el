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
;;;; package org.allbinary.game.layer.building

(defclass BuildingLayer (AdvancedRTSGameLayer)
  ((f_buildingLevelCost :initform 0)
   (f_productivity :initform 0)
   (f_efficiency :initform 0)
   (f_efficiencyPerLevel :initform 0)
   (f_trackingEvent :initform nil)
   (f_damageFloaters :initform nil)
   (f_damageFloatersPaintableInterface :initform nil)
   (f_healthBar :initform nil)
   (f_pathsHashtable :initform nil)
   (f_local :initform nil)
   (f_timeDelayHelper :initform nil)))

(JR.registerInterfaces (quote BuildingLayer) (quote (RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface )))

    
(defun BuildingLayer.jm_createSimulated_0 ()
  (let (l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (cl-return-from jreturn (BuildingLayer.jnew_17 (RemoteInfo.jstatic_REMOTE_INFO) (SimulatedBuildingPropertiesFactory.jm_getInstance_0) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0)))))

    
(defun BuildingLayer.jnew_17 (l_remoteInfo l_buildingPropertiesFactory l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ((this (make-instance 'BuildingLayer)))
    (BuildingLayer.jinit_17 this l_remoteInfo l_buildingPropertiesFactory l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
    this))

(defun BuildingLayer.jinit_17 (this l_remoteInfo l_buildingPropertiesFactory l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AdvancedRTSGameLayer" 18 this l_remoteInfo (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y (TileLayerPositionIntoViewPosition.jnew_0))
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 3000)) nil)
        (jm_setCollidableInferface_1 this (CollidableRTSBehavior.jnew_1 t))
        (jm_setWaypoint_1 (jm_getWaypointBehavior_0 this) (Waypoint.jnew_2 this (SelectSound.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_damageFloaters) (jm_getDamageFloaters_1 l_buildingPropertiesFactory this))
        (setf (JR.lexicalField this 'f_damageFloatersPaintableInterface) (slot-value l_buildingPropertiesFactory 'f_damageFloatersPaintableInterface))
        (setf (JR.lexicalField this 'f_healthBar) (jm_getHealthBar_1 l_buildingPropertiesFactory this))
        (setf (JR.lexicalField this 'f_pathsHashtable) (jm_getHashtable_0 l_buildingPropertiesFactory))
        (jm_setMaxLevel_1 this 30)
        (jm_setProductivity_1 this 1)
        (jm_setEfficiency_1 this (jm_calculateEfficiency_0 this))
        (setf (JR.lexicalField this 'f_efficiencyPerLevel) (jm_getEfficiencyPerLevel_1 l_buildingPropertiesFactory this))
        (setf (JR.lexicalField this 'f_efficiency) (JR.lexicalField this 'f_efficiencyPerLevel))
        (jm_generateMoveOutOfBuildAreaPaths_0 this)
        (setf (JR.lexicalField this 'f_trackingEvent) (jm_getTrackingEvent_1 l_buildingPropertiesFactory this))))
  this)

    
(unless (fboundp 'jm_initVisibility_1) (cl-defgeneric jm_initVisibility_1 (this p1)))
(cl-defmethod jm_initVisibility_1 ((this BuildingLayer) l_rtsPlayerLayerInterface)
  (let (l_advancedRTSPlayerLayerInterface)
    (cl-block jreturn
        (setf l_advancedRTSPlayerLayerInterface l_rtsPlayerLayerInterface)
        (if (jm_isLocalPlayer_0 l_advancedRTSPlayerLayerInterface)
            (progn
            (setf (JR.lexicalField this 'f_local) t)
            (jm_addVisibility_0 this))
            (progn
            (setf (JR.lexicalField this 'f_local) nil)))
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_initVisibility_1) this l_rtsPlayerLayerInterface))))

    
(unless (fboundp 'jm_construct_1) (cl-defgeneric jm_construct_1 (this p1)))
(cl-defmethod jm_construct_1 ((this BuildingLayer) l_rtsPlayerLayerInterface)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_construct_1) this l_rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (TrackingEventHandler.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this BuildingLayer) l_trackingEvent)
  (let (l_layerInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_layerInterface (jm_getLayerInterface_0 l_trackingEvent))
            (if (not (eq (aref (jm_getGroupInterface_0 l_layerInterface) 0) (aref (jm_getGroupInterface_0 this) 0)))
                (progn
                (jm_onMovementFound_1 l_layerInterface (JR.lexicalField this 'f_trackingEvent))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onMovement" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processBuiltTick_1) (cl-defgeneric jm_processBuiltTick_1 (this p1)))
(cl-defmethod jm_processBuiltTick_1 ((this BuildingLayer) l_allBinaryLayerManager)
  (let (l_currentFrame l_size)
    (cl-block jreturn
        (if (jm_isDamaged_0 (jm_getHealthInterface_0 this))
            (progn
            (jm_setAnimationInterface_1 this (JR.lexicalField this 'f_destroyAnimationInterface))))
        (if (not (jm_isAlive_0 (jm_getHealthInterface_0 this)))
            (progn
            (if (jm_isReadyForExplosion_0 this)
                (progn
                (setf l_currentFrame (jm_getFrame_0 (JR.lexicalField this 'f_destroyAnimationInterface)))
                (setf l_size (JR.i32 (- (jm_getSize_0 (JR.lexicalField this 'f_destroyAnimationInterface)) 1)))
                (if (and (= l_currentFrame l_size) (not (jm_isTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))))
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
                (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_timeDelayHelper))
                (jm_setReadyForExplosion_1 this t))))
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_processBuiltTick_1) this l_allBinaryLayerManager)))
        (jm_nextFrame_0 (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_calculateEfficiency_0) (cl-defgeneric jm_calculateEfficiency_0 (this)))
(cl-defmethod jm_calculateEfficiency_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_efficiencyPerLevel)))))

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this BuildingLayer))
  (let (l_total)
    (cl-block jreturn
        (setf l_total (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i64 (JR.i32 (* (jm_getLevel_0 this) (jm_getBuildingLevelCost_0 this))))))
        (cl-return-from jreturn (JR.i32 l_total)))))

    
(unless (fboundp 'jm_getDowngradeCost_0) (cl-defgeneric jm_getDowngradeCost_0 (this)))
(cl-defmethod jm_getDowngradeCost_0 ((this BuildingLayer))
  (let (l_downgradeCost)
    (cl-block jreturn
        (setf l_downgradeCost (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i64 (JR.i32 (* (JR.i32 (- (jm_getLevel_0 this) 1)) (jm_getBuildingLevelCost_0 this))))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Cost: " (JR.str l_downgradeCost)) this "getDowngradeCost")
        (cl-return-from jreturn (JR.idiv (JR.i32 (* (JR.i32 l_downgradeCost) 9)) 10)))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (cl-defgeneric jm_getUpgradeCost_0 (this)))
(cl-defmethod jm_getUpgradeCost_0 ((this BuildingLayer))
  (let (l_upgradeCost)
    (cl-block jreturn
        (setf l_upgradeCost (jm_getCostExponential_1 (RTSLayerUtil.jm_getInstance_0) (JR.i64 (JR.i32 (* (JR.i32 (+ (jm_getLevel_0 this) 1)) (jm_getBuildingLevelCost_0 this))))))
        (cl-return-from jreturn (JR.i32 l_upgradeCost)))))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_downgrade_0) this)
        (jm_setProductivity_1 this (JR.i32 (- (jm_getProductivity_0 this) 1)))
        (jm_setEfficiency_1 this (JR.i32 (- (jm_getEfficiency_0 this) (jm_calculateEfficiency_0 this))))
        (jm_setMaxHealth_1 (jm_getHealthInterface_0 this) (JR.i32 (- (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)) (JR.i32 (* (JR.i32 (+ (jm_getLevel_0 this) 1)) 100))))))))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_upgrade_0) this)
        (jm_setProductivity_1 this (JR.i32 (+ (jm_getProductivity_0 this) 1)))
        (jm_setEfficiency_1 this (JR.i32 (+ (jm_getEfficiency_0 this) (jm_calculateEfficiency_0 this))))
        (jm_setMaxHealth_1 (jm_getHealthInterface_0 this) (JR.i32 (+ (jm_getMaxHealth_0 (jm_getHealthInterface_0 this)) (JR.i32 (* (jm_getLevel_0 this) 100))))))))

    
(unless (fboundp 'jm_getBuildingLevelCost_0) (cl-defgeneric jm_getBuildingLevelCost_0 (this)))
(cl-defmethod jm_getBuildingLevelCost_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_buildingLevelCost)))))

    
(unless (fboundp 'jm_setBuildingLevelCost_1) (cl-defgeneric jm_setBuildingLevelCost_1 (this p1)))
(cl-defmethod jm_setBuildingLevelCost_1 ((this BuildingLayer) l_buildingLevelCost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_buildingLevelCost) l_buildingLevelCost))))

    
(unless (fboundp 'jm_getProductivity_0) (cl-defgeneric jm_getProductivity_0 (this)))
(cl-defmethod jm_getProductivity_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_productivity)))))

    
(unless (fboundp 'jm_setProductivity_1) (cl-defgeneric jm_setProductivity_1 (this p1)))
(cl-defmethod jm_setProductivity_1 ((this BuildingLayer) l_productivity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_productivity) l_productivity))))

    
(unless (fboundp 'jm_getEfficiency_0) (cl-defgeneric jm_getEfficiency_0 (this)))
(cl-defmethod jm_getEfficiency_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_efficiency)))))

    
(unless (fboundp 'jm_setEfficiency_1) (cl-defgeneric jm_setEfficiency_1 (this p1)))
(cl-defmethod jm_setEfficiency_1 ((this BuildingLayer) l_efficiency)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_efficiency) l_efficiency))))

    
(unless (fboundp 'jm_generateMoveOutOfBuildAreaPaths_0) (cl-defgeneric jm_generateMoveOutOfBuildAreaPaths_0 (this)))
(cl-defmethod jm_generateMoveOutOfBuildAreaPaths_0 ((this BuildingLayer))
  (let (l_occupyList l_surroundList l_NO_DIRECTION l_geographicMapDirectionUtil l_pathsList l_occupyGeographicMapCellPosition l_surroundGeographicMapCellPosition l_list l_index l_index2)
    (cl-block jreturn
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase)))
        (setf l_surroundList (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase)))
        (setf l_NO_DIRECTION (slot-value (DirectionFactory.jm_getInstance_0) 'f_NO_DIRECTION))
        (setf l_geographicMapDirectionUtil (GeographicMapDirectionUtil.jm_getInstance_0))
        (setf l_pathsList nil)
        (setf l_occupyGeographicMapCellPosition nil)
        (setf l_surroundGeographicMapCellPosition nil)
        (setf l_list nil)
        (progn
            (setf l_index2 (JR.i32 (- (jm_size_0 l_occupyList) 1)))
            (cl-block jbreak (while (>= l_index2 0)
                (cl-block jcontinue
            (setf l_pathsList (BasicArrayListD.jnew_0))
            (setf l_occupyGeographicMapCellPosition (jm_get_1 l_occupyList l_index2))
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_surroundList) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_surroundGeographicMapCellPosition (jm_get_1 l_surroundList l_index))
                (if (not (eq (jm_getEightDirectionFromCellPositionToAdjacentCellPosition_2 l_geographicMapDirectionUtil l_surroundGeographicMapCellPosition l_occupyGeographicMapCellPosition) l_NO_DIRECTION))
                    (progn
                    (setf l_list (BasicArrayListS.jnew_1 1))
                    (jm_add_1 l_list l_surroundGeographicMapCellPosition)
                    (jm_add_1 l_pathsList l_list))))
                    (setf l_index (JR.i32 (- l_index 1))))))
            (jm_put_2 (JR.lexicalField this 'f_pathsHashtable) l_occupyGeographicMapCellPosition l_pathsList))
                (setf l_index2 (JR.i32 (- l_index2 1)))))))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (cl-defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(cl-defmethod jm_getMoveOutOfBuildAreaPath_1 ((this BuildingLayer) l_geographicMapCellPosition)
  (let (l_pathsList)
    (cl-block jreturn
        (setf l_pathsList (jm_get_1 (JR.lexicalField this 'f_pathsHashtable) l_geographicMapCellPosition))
        (cl-return-from jreturn l_pathsList))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (cl-defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getEndGeographicMapCellPositionList_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (cl-defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(cl-defmethod jm_shouldHandleStartSameAsEnd_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this BuildingLayer) l_graphics)
  (let ()
    (cl-block jreturn
        (if (jm_isVisible_0 this)
            (progn
            (JR.superCall (quote AdvancedRTSGameLayer) (function jm_paint_1) this l_graphics)
            (jm_paint_1 (JR.lexicalField this 'f_damageFloatersPaintableInterface) l_graphics)
            (jm_paint_1 (JR.lexicalField this 'f_healthBar) l_graphics))))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this BuildingLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_damage_2) this l_damage l_damageType)
        (jm_add_1 (JR.lexicalField this 'f_damageFloaters) l_damage)
        (if (> l_damage 0)
            (progn
            (jm_damage_1 (jm_getHealthInterface_0 this) l_damage))))))

    
(unless (fboundp 'jm_getDamage_1) (cl-defgeneric jm_getDamage_1 (this p1)))
(cl-defmethod jm_getDamage_1 ((this BuildingLayer) l_damageType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_addVisibility_0) (cl-defgeneric jm_addVisibility_0 (this)))
(cl-defmethod jm_addVisibility_0 ((this BuildingLayer))
  (let (l_geographicMapCellPositionArea l_occupyList l_surroundList)
    (cl-block jreturn
        (setf l_geographicMapCellPositionArea (JR.lexicalField this 'f_geographicMapCellPositionAreaBase))
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (jm_addStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) l_occupyList)
        (setf l_surroundList (jm_getSurroundingGeographicMapCellPositionList_0 l_geographicMapCellPositionArea))
        (jm_addStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) l_surroundList))))

    
(unless (fboundp 'jm_removeVisibility_0) (cl-defgeneric jm_removeVisibility_0 (this)))
(cl-defmethod jm_removeVisibility_0 ((this BuildingLayer))
  (let (l_occupyList l_surroundList)
    (cl-block jreturn
        (setf l_occupyList (jm_getOccupyingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase)))
        (jm_removeStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) l_occupyList)
        (setf l_surroundList (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase)))
        (jm_removeStationaryCellPositions_1 (VisibleCellPositionsSingleton.jm_getInstance_0) l_surroundList))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this BuildingLayer) l_destroyed)
  (let (l_damage)
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeAll_1 (DropCellPositionHistory.jm_getInstance_0) this)
            (jm_removeListener_1 (TrackingEventHandler.jm_getInstance_0) this)
            (if (JR.lexicalField this 'f_local)
                (progn
                (jm_removeVisibility_0 this)))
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

    
(unless (fboundp 'jm_createHudPaintable_0) (cl-defgeneric jm_createHudPaintable_0 (this)))
(cl-defmethod jm_createHudPaintable_0 ((this BuildingLayer))
  (let (l_buildingInfoHudPaintable)
    (cl-block jreturn
        (setf l_buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (jm_setBasicColorP_1 l_buildingInfoHudPaintable (jm_getForegroundBasicColor_0 (JR.lexicalField this 'f_allBinaryGameLayerManagerP)))
        (jm_setRtsLayer_1 l_buildingInfoHudPaintable this)
        (cl-return-from jreturn l_buildingInfoHudPaintable))))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this BuildingLayer))
  (let (l_buildingInfoHudPaintable)
    (cl-block jreturn
        (setf l_buildingInfoHudPaintable (BuildingInfoHudPaintable.jm_getInstance_0))
        (cl-return-from jreturn l_buildingInfoHudPaintable))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BuildingLayer.jm_getStaticType_0)))))

    
(defun BuildingLayer.jm_getStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 2))))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (cl-defgeneric jm_getRotationAnimationInterface_0 (this)))
(cl-defmethod jm_getRotationAnimationInterface_0 ((this BuildingLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote AdvancedRTSGameLayer) (function jm_getRotationAnimationInterface_0) this)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this BuildingLayer) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AdvancedRTSGameLayer) (function jm_setFrame_1) this l_index))))
(JR.inheritStatics "BuildingLayer" "AdvancedRTSGameLayer")
(JR.inheritStatics "BuildingLayer" "RotationAnimationInterfaceCompositeInterface")
(JR.inheritStatics "BuildingLayer" "TrackingEventListenerInterface")


(JR.classPackage "BuildingLayer" "org.allbinary.game.layer.building")

