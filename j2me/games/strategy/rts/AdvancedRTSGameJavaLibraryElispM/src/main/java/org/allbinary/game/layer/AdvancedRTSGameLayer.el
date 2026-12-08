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
;;;; package org.allbinary.game.layer

(defclass AdvancedRTSGameLayer (RTSLayer)
  ((f_shakeListener :initform nil)
   (f_vibration :initform nil)
   (f_duration :initform 0)
   (f_parentLayer :initform nil)
   (f_waypointBehaviorBase :initform nil)))

(JR.registerInterfaces (quote AdvancedRTSGameLayer) (quote (DestroyedEventListenerInterface )))

    
(defun AdvancedRTSGameLayer.jm_createSimulated_0 ()
  (let (l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (cl-return-from jreturn (AdvancedRTSGameLayer.jnew_18 (RemoteInfo.jstatic_REMOTE_INFO) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER) (AdvancedRTSProperties.jm_createPropertiesSimulated_0) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))

    
(defun AdvancedRTSGameLayer.jnew_18 (l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
  (let ((this (make-instance 'AdvancedRTSGameLayer)))
    (AdvancedRTSGameLayer.jinit_18 this l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
    this))

(defun AdvancedRTSGameLayer.jinit_18 (this l_remoteInfo l_parentLayer l_advancedRTSProperties l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RTSLayer" 16 this l_remoteInfo l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
    
    
    
    (setf (slot-value this 'f_parentLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_waypointBehaviorBase) (NullTickable.jm_getInstance_0)) nil)
        (jm_setVisible_1 this nil)
        (jm_setWaypointBehavior_1 this (WaypointBehaviorBase.jnew_0))
        (setf (JR.lexicalField this 'f_shakeListener) (slot-value l_advancedRTSProperties 'f_shakeListener))
        (setf (JR.lexicalField this 'f_vibration) (slot-value l_advancedRTSProperties 'f_vibration))
        (setf (JR.lexicalField this 'f_duration) (slot-value l_advancedRTSProperties 'f_duration))
        (jm_setParentLayer_1 this l_parentLayer)))
  this)

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (cl-defgeneric jm_updateWaypointBehavior_1 (this p1)))
(cl-defmethod jm_updateWaypointBehavior_1 ((this AdvancedRTSGameLayer) l_geographicMapInterface)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSLayer) (function jm_updateWaypointBehavior_1) this l_geographicMapInterface)
        (jm_setAllBinaryGameLayerManager_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)) (JR.lexicalField this 'f_allBinaryGameLayerManagerP))))))

    
(unless (fboundp 'jm_initVisibility_1) (cl-defgeneric jm_initVisibility_1 (this p1)))
(cl-defmethod jm_initVisibility_1 ((this AdvancedRTSGameLayer) l_rtsPlayerLayerInterface)
  (let (l_advancedRTSPlayerLayerInterface)
    (cl-block jreturn
        (setf l_advancedRTSPlayerLayerInterface l_rtsPlayerLayerInterface)
        (if (or (jm_isLocalPlayer_0 l_advancedRTSPlayerLayerInterface) (eq (jm_getGameType_0 l_advancedRTSPlayerLayerInterface) (slot-value (GameTypeFactory.jm_getInstance_0) 'f_BOT)))
            (progn
            (jm_setVisible_1 this t))
            (progn
            (jm_setVisible_1 this nil))))))

    
(unless (fboundp 'jm_construct_1) (cl-defgeneric jm_construct_1 (this p1)))
(cl-defmethod jm_construct_1 ((this AdvancedRTSGameLayer) l_rtsPlayerLayerInterface)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSLayer) (function jm_construct_1) this l_rtsPlayerLayerInterface)
        (jm_initVisibility_1 this l_rtsPlayerLayerInterface)
        (jm_addListenerInterface_1 (BuildingEventHandler.jm_getInstance_0) (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this))))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this AdvancedRTSGameLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSLayer) (function jm_setDestroyed_1) this l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)))
            (jm_removeListener_1 (BuildingEventHandler.jm_getInstance_0) this)
            (jm_addListener_1 (DestroyedEventHandler.jm_getInstance_0) this)
            (jm_destroyAndClear_1 (RTSLayerUtil.jm_getInstance_0) (jm_getOwnedWaypointList_0 (jm_getWaypointBehavior_0 this))))))))

    
(unless (fboundp 'jm_getParentLayer_0) (cl-defgeneric jm_getParentLayer_0 (this)))
(cl-defmethod jm_getParentLayer_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_parentLayer)))))

    
(unless (fboundp 'jm_setParentLayer_1) (cl-defgeneric jm_setParentLayer_1 (this p1)))
(cl-defmethod jm_setParentLayer_1 ((this AdvancedRTSGameLayer) l_parentLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_parentLayer) l_parentLayer))))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (cl-defgeneric jm_getWaypointBehavior_0 (this)))
(cl-defmethod jm_getWaypointBehavior_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointBehaviorBase)))))

    
(unless (fboundp 'jm_setWaypointBehavior_1) (cl-defgeneric jm_setWaypointBehavior_1 (this p1)))
(cl-defmethod jm_setWaypointBehavior_1 ((this AdvancedRTSGameLayer) l_unitWaypointHelper)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_waypointBehaviorBase) l_unitWaypointHelper))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (cl-defgeneric jm_getWaypointLogHelper_0 (this)))
(cl-defmethod jm_getWaypointLogHelper_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointLogHelperP)))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (cl-defgeneric jm_getWaypoint2LogHelper_0 (this)))
(cl-defmethod jm_getWaypoint2LogHelper_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypoint2LogHelperP)))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (cl-defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(cl-defmethod jm_getWaypointRunnableLogHelper_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointRunnableLogHelperP)))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (cl-defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(cl-defmethod jm_shouldAddWaypointFromBuilding_0 ((this AdvancedRTSGameLayer))
  (let (l_parentAdvancedRTSGameLayer)
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_parentLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)))
            (progn
            (setf l_parentAdvancedRTSGameLayer (JR.lexicalField this 'f_parentLayer))
            (if (not (eq (jm_getType_0 l_parentAdvancedRTSGameLayer) 1))
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this AdvancedRTSGameLayer))
  (let ()
    (cl-block jreturn
        (if (/= (jm_getType_0 this) 1)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_buildingChase_2) (cl-defgeneric jm_buildingChase_2 (this p1 p2)))
(cl-defmethod jm_buildingChase_2 ((this AdvancedRTSGameLayer) l_allbinaryLayer l_cellPosition)
  (if (or (and l_allbinaryLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_allbinaryLayer 'AllBinaryLayer))) (and l_cellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_cellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_buildingDirection l_angleInfo l_angle l_gameKeyEventFactory)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 this))
        (setf l_buildingDirection (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (GeographicMapDirectionUtil.jm_getInstance_0) l_geographicMapCellPosition l_cellPosition))
        (setf l_angleInfo (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 this)))
        (setf l_angle (jm_adjustAngleToFrameAngle_1 (FrameUtil.jm_getInstance_0) (JR.i32 (+ (JR.i32 (jm_getAngle_0 l_angleInfo)) 90))))
        (setf l_gameKeyEventFactory (GameKeyEventFactory.jm_getInstance_0))
        (if (eq l_buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_UP))
            (progn
            (jm_buildingAbove_1 (JR.lexicalField this 'f_rtsLayer2LogHelper) this)
            (if (and (> l_angle 180) (< l_angle 360))
                (progn
                (jm_buildingChaseLeft_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (<= l_angle 190)
                    (progn
                    (cl-return-from jreturn t))))
                (progn
                (jm_buildingChaseRight_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (>= l_angle 170)
                    (progn
                    (cl-return-from jreturn t))))))
            (if (eq l_buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_DOWN))
            (progn
            (jm_buildingDown_1 (JR.lexicalField this 'f_rtsLayer2LogHelper) this)
            (if (and (> l_angle 180) (< l_angle 360))
                (progn
                (jm_buildingChaseLeft_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> l_angle 315)
                    (progn
                    (cl-return-from jreturn t))))
                (progn
                (jm_buildingChaseRight_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (< l_angle 45)
                    (progn
                    (cl-return-from jreturn t))))))
            (if (eq l_buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
            (progn
            (jm_buildingLeft_0 (JR.lexicalField this 'f_rtsLayer2LogHelper))
            (if (and (> l_angle 90) (< l_angle 270))
                (progn
                (jm_buildingChaseDown_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (< l_angle 135)
                    (progn
                    (cl-return-from jreturn t))))
                (progn
                (jm_buildingChaseUp_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> l_angle 45)
                    (progn
                    (cl-return-from jreturn t))))))
            (if (eq l_buildingDirection (slot-value (DirectionFactory.jm_getInstance_0) 'f_RIGHT))
            (progn
            (jm_buildingRight_0 (JR.lexicalField this 'f_rtsLayer2LogHelper))
            (if (and (> l_angle 90) (< l_angle 270))
                (progn
                (jm_buildingChaseDown_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_RIGHT)))
                (if (> l_angle 225)
                    (progn
                    (cl-return-from jreturn t))))
                (progn
                (jm_buildingChaseUp_2 (JR.lexicalField this 'f_rtsLayer2LogHelper) this l_angle)
                (jm_add_1 (jm_getGameKeyEventList_0 this) (jm_getInstanceForKey_2 l_gameKeyEventFactory this (Canvas.jstatic_LEFT)))
                (if (and (< l_angle 315) (> l_angle 180))
                    (progn
                    (cl-return-from jreturn t))))))
            (progn
            (cl-return-from jreturn t))))))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this AdvancedRTSGameLayer))
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (jm_update_1 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase) l_geographicMapInterface)
        (cl-return-from jreturn (jm_getSurroundingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_setSelected_1) (cl-defgeneric jm_setSelected_1 (this p1)))
(cl-defmethod jm_setSelected_1 ((this AdvancedRTSGameLayer) l_selected)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RTSLayer) (function jm_setSelected_1) this l_selected)
        (if (JR.lexicalField this 'f_debug)
            (progn
            (if l_selected
                (progn
                (setf (JR.lexicalField this 'f_waypointLogHelperP) (WaypointSelectedLogHelper.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_waypoint2LogHelperP) (Waypoint2SelectedLogHelper.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_waypointRunnableLogHelperP) (WaypointRunnableSelectedLogHelper.jm_getInstance_0)))
                (progn
                (setf (JR.lexicalField this 'f_waypointLogHelperP) (WaypointLogHelper.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_waypoint2LogHelperP) (Waypoint2LogHelper.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_waypointRunnableLogHelperP) (WaypointRunnableLogHelper.jm_getInstance_0)))))))))

    
(unless (fboundp 'jm_onDestroyed_1) (cl-defgeneric jm_onDestroyed_1 (this p1)))
(cl-defmethod jm_onDestroyed_1 ((this AdvancedRTSGameLayer) l_destroyedEvent)
  (let (l_layerInterface l_waypoint)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_layerInterface (jm_getLayerInterface_0 l_destroyedEvent))
            (if (eq l_layerInterface this)
                (progn
                (jm_removeListener_1 (DestroyedEventHandler.jm_getInstance_0) this)
                (setf l_waypoint (jm_getWaypoint_0 (jm_getWaypointBehavior_0 this)))
                (jm_reset_0 l_waypoint)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onDestroyed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AdvancedRTSGameLayer" "RTSLayer")
(JR.inheritStatics "AdvancedRTSGameLayer" "DestroyedEventListenerInterface")


(JR.classPackage "AdvancedRTSGameLayer" "org.allbinary.game.layer")

