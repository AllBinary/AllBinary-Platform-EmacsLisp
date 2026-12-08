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
;;;; package org.allbinary.game.layer

(defclass RTSLayer (MultiPlayerGameLayer)
  ((f_debug :initform nil)
   (f_showMoreCaptionStates :initform nil)
   (f_inputProcessorArray :initform nil)
   (f_rtsLayer2LogHelper :initform nil)
   (f_waypointLogHelperP :initform nil)
   (f_waypoint2LogHelperP :initform nil)
   (f_waypointRunnableLogHelperP :initform nil)
   (f_rtsFormInput :initform nil)
   (f_verticleBuildAnimationInterface :initform nil)
   (f_rangeAnimation :initform nil)
   (f_initRangeAnimation :initform nil)
   (f_sensorRangeAnimation :initform nil)
   (f_initSensorRangeAnimation :initform nil)
   (f_baseAnimationInterface :initform nil)
   (f_buildFrameTimeHelper :initform nil)
   (f_buildAnimationInterface :initform nil)
   (f_animationInterface :initform nil)
   (f_initAnimationInterface :initform nil)
   (f_indexedButShouldBeRotationAnimationInterface :initform nil)
   (f_emptyAnimationInterface :initform nil)
   (f_destroyAnimationInterface :initform nil)
   (f_fireTimeHelper :initform nil)
   (f_rootName :initform nil)
   (f_hashtable :initform nil)
   (f_BUILD_VALUE :initform 0)
   (f_geographicMapCellPositionAreaBase :initform nil)
   (f_healthInterface :initform nil)
   (f_level :initform 0)
   (f_maxLevel :initform 0)
   (f_hackVerticleBuild :initform 0)
   (f_slightAngle :initform 0)
   (f_percentCompleteP :initform 0)
   (f_destroyed :initform nil)
   (f_selected :initform nil)
   (f_rtsLayerUtil :initform nil)
   (f_layerDistanceUtil :initform nil)))

(JR.registerInterfaces (quote RTSLayer) (quote (TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface )))

(defvar RTSLayer.jcell_id :jnone)
(defun RTSLayer.jstatic_id ()
  (when (eq RTSLayer.jcell_id :jnone) (setq RTSLayer.jcell_id 0) (setq RTSLayer.jcell_id 0))
  RTSLayer.jcell_id)
(defun RTSLayer.jset_id (value) (setq RTSLayer.jcell_id value))
(gv-define-simple-setter RTSLayer.jstatic_id RTSLayer.jset_id)

(defvar RTSLayer.jcell_MAIN_INDEX :jnone)
(defun RTSLayer.jstatic_MAIN_INDEX ()
  (when (eq RTSLayer.jcell_MAIN_INDEX :jnone) (setq RTSLayer.jcell_MAIN_INDEX 0) (setq RTSLayer.jcell_MAIN_INDEX 0))
  RTSLayer.jcell_MAIN_INDEX)
(defun RTSLayer.jset_MAIN_INDEX (value) (setq RTSLayer.jcell_MAIN_INDEX value))
(gv-define-simple-setter RTSLayer.jstatic_MAIN_INDEX RTSLayer.jset_MAIN_INDEX)

(defvar RTSLayer.jcell_SECONDARY_INDEX :jnone)
(defun RTSLayer.jstatic_SECONDARY_INDEX ()
  (when (eq RTSLayer.jcell_SECONDARY_INDEX :jnone) (setq RTSLayer.jcell_SECONDARY_INDEX 0) (setq RTSLayer.jcell_SECONDARY_INDEX 1))
  RTSLayer.jcell_SECONDARY_INDEX)
(defun RTSLayer.jset_SECONDARY_INDEX (value) (setq RTSLayer.jcell_SECONDARY_INDEX value))
(gv-define-simple-setter RTSLayer.jstatic_SECONDARY_INDEX RTSLayer.jset_SECONDARY_INDEX)

    
(defun RTSLayer.jm_createSimulatedInstance_1 (l_remoteInfo)
  (let (l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_nullAnimationInterfaceFactoryInterface (NullAnimationFactory.jm_getFactoryInstance_0))
        (setf l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0))
        (cl-return-from jreturn (RTSLayer.jnew_16 (RemoteInfo.jstatic_REMOTE_INFO) (slot-value (GroupFactory.jm_getInstance_0) 'f_NULL_GROUP_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (Health.jstatic_NULL_HEALTH) (NullRTSFormInputFactory.jm_getInstance_0) l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullAnimationInterfaceFactoryInterface l_nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.jm_getFactoryInstance_0) (RectangleFactory.jstatic_SINGLETON) 0 0 (TileLayerPositionIntoViewPosition.jnew_0))))))

    
(defun RTSLayer.jnew_16 (l_remoteInfo l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
  (let ((this (make-instance 'RTSLayer)))
    (RTSLayer.jinit_16 this l_remoteInfo l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
    this))

(defun RTSLayer.jinit_16 (this l_remoteInfo l_groupInterface l_rootName l_name l_healthInterface l_rtsFormInput l_animationInterfaceFactoryInterface l_emptyAnimationInterfaceFactoryInterface l_baseAnimationInterfaceFactoryInterface l_buildAnimationInterfaceFactoryInterface l_verticleBuildAnimationInterfaceFactoryInterface l_proceduralAnimationInterfaceFactoryInterface l_rectangle l_x l_y l_viewPosition)
  (let (l_animation)
    (cl-block jreturn
        (progn (JR.superInit "MultiPlayerGameLayer" 5 this l_remoteInfo l_groupInterface l_name l_rectangle l_viewPosition)
    (setf (slot-value this 'f_debug) t)
    (setf (slot-value this 'f_showMoreCaptionStates) (JR.lexicalField this 'f_debug))
    (setf (slot-value this 'f_inputProcessorArray) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
    (setf (slot-value this 'f_rtsLayer2LogHelper) (RTSLayer2LogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypointLogHelperP) (WaypointLogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypoint2LogHelperP) (Waypoint2LogHelper.jm_getInstance_0))
    (setf (slot-value this 'f_waypointRunnableLogHelperP) (WaypointRunnableLogHelper.jm_getInstance_0))
    
    
    
    
    
    
    
    (setf (slot-value this 'f_buildFrameTimeHelper) (TimeDelayHelper.jnew_1 50))
    
    
    
    
    
    
    (setf (slot-value this 'f_fireTimeHelper) (TimeDelayHelper.jnew_1 700))
    
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_BUILD_VALUE) 63)
    
    (setf (slot-value this 'f_healthInterface) (Health.jstatic_NULL_HEALTH))
    (setf (slot-value this 'f_level) 1)
    (setf (slot-value this 'f_maxLevel) 1)
    (setf (slot-value this 'f_hackVerticleBuild) (JR.lexicalField this 'f_BUILD_VALUE))
    (setf (slot-value this 'f_slightAngle) 0)
    
    (setf (slot-value this 'f_destroyed) nil)
    (setf (slot-value this 'f_selected) nil)
    (setf (slot-value this 'f_rtsLayerUtil) (RTSLayerUtil.jm_getInstance_0))
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0)) nil)
        (jm_initInputProcessors_0 this)
        (setf (JR.lexicalField this 'f_rootName) l_rootName)
        (setf (JR.lexicalField this 'f_healthInterface) l_healthInterface)
        (setf (JR.lexicalField this 'f_rtsFormInput) l_rtsFormInput)
        (jm_setPosition_3 this l_x l_y (JR.lexicalField this 'f_z))
        (setf (JR.lexicalField this 'f_verticleBuildAnimationInterface) (jm_getInstance_1 l_verticleBuildAnimationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_buildAnimationInterface) (jm_getInstance_1 l_buildAnimationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_baseAnimationInterface) (jm_getInstance_1 l_baseAnimationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_emptyAnimationInterface) (jm_getInstance_1 l_emptyAnimationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface) (jm_getInstance_1 l_animationInterfaceFactoryInterface 0))
        (setf (JR.lexicalField this 'f_initAnimationInterface) (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface))
        (setf (JR.lexicalField this 'f_destroyAnimationInterface) (jm_getInstanceAnimation_1 l_proceduralAnimationInterfaceFactoryInterface (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface)))
        (setf l_animation (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (setf (JR.lexicalField this 'f_rangeAnimation) l_animation)
        (setf (JR.lexicalField this 'f_initRangeAnimation) l_animation)
        (setf (JR.lexicalField this 'f_sensorRangeAnimation) l_animation)
        (setf (JR.lexicalField this 'f_initSensorRangeAnimation) l_animation)
        (setf (JR.lexicalField this 'f_animationInterface) (JR.lexicalField this 'f_initAnimationInterface))
        (setf (JR.lexicalField this 'f_geographicMapCellPositionAreaBase) (GeographicMapCellPositionArea.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this RTSLayer) l_allBinaryGameLayerManager)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_tiledLayer l_viewPosition2)
    (cl-block jreturn
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_viewPosition2 (jm_getViewPosition_0 this))
        (jm_setTiledLayer_1 l_viewPosition2 l_tiledLayer)
        (jm_updateWaypointBehavior_1 this l_geographicMapInterface))))

    
(unless (fboundp 'jm_updateWaypointBehavior_1) (cl-defgeneric jm_updateWaypointBehavior_1 (this p1)))
(cl-defmethod jm_updateWaypointBehavior_1 ((this RTSLayer) l_geographicMapInterface)
  (let ()
    (cl-block jreturn
        (jm_update_1 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase) l_geographicMapInterface))))

    
(unless (fboundp 'jm_construct_1) (cl-defgeneric jm_construct_1 (this p1)))
(cl-defmethod jm_construct_1 ((this RTSLayer) l_rtsPlayerLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_addListener_1 (ViewPositionEventHandler.jm_getInstance_0) this)
        (setf (JR.lexicalField this 'f_animationInterface) (JR.lexicalField this 'f_buildAnimationInterface))
        (setf (JR.lexicalField this 'f_hackVerticleBuild) 0))))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rangeAnimation) (JR.lexicalField this 'f_initRangeAnimation))
        (setf (JR.lexicalField this 'f_sensorRangeAnimation) (JR.lexicalField this 'f_initSensorRangeAnimation))
        (jm_setSelected_1 this t))))

    
(unless (fboundp 'jm_deselect_0) (cl-defgeneric jm_deselect_0 (this)))
(cl-defmethod jm_deselect_0 ((this RTSLayer))
  (let (l_animation)
    (cl-block jreturn
        (setf l_animation (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0))
        (setf (JR.lexicalField this 'f_rangeAnimation) l_animation)
        (setf (JR.lexicalField this 'f_sensorRangeAnimation) l_animation)
        (jm_setSelected_1 this nil))))

    
(unless (fboundp 'jm_setSelected_1) (cl-defgeneric jm_setSelected_1 (this p1)))
(cl-defmethod jm_setSelected_1 ((this RTSLayer) l_selected)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selected) l_selected))))

    
(unless (fboundp 'jm_isSelected_0) (cl-defgeneric jm_isSelected_0 (this)))
(cl-defmethod jm_isSelected_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selected)))))

    
(unless (fboundp 'jm_getPercentComplete_0) (cl-defgeneric jm_getPercentComplete_0 (this)))
(cl-defmethod jm_getPercentComplete_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_percentCompleteP)))))

    
(unless (fboundp 'jm_getScrollSelectionForm_0) (cl-defgeneric jm_getScrollSelectionForm_0 (this)))
(cl-defmethod jm_getScrollSelectionForm_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScrollSelectionForm.jm_getNullScrollSelectionForm_0)))))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (GameInputProcessorUtil.jm_init_1 (JR.lexicalField this 'f_inputProcessorArray)))))

    
(unless (fboundp 'jm_processBuiltTick_1) (cl-defgeneric jm_processBuiltTick_1 (this p1)))
(cl-defmethod jm_processBuiltTick_1 ((this RTSLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this RTSLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isCompleted_0 this)
                (progn
                (jm_processBuiltTick_1 this l_allBinaryLayerManager))
                (progn
                (jm_build_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processTick" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this RTSLayer) l_layerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reload_0) (cl-defgeneric jm_reload_0 (this)))
(cl-defmethod jm_reload_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this RTSLayer) l_trackingEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onMovementFound_1) (cl-defgeneric jm_onMovementFound_1 (this p1)))
(cl-defmethod jm_onMovementFound_1 ((this RTSLayer) l_trackingEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this RTSLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_viewPosition l_viewX l_viewY)
    (cl-block jreturn
        (JR.superCall (quote MultiPlayerGameLayer) (function jm_paintFirst_1) this l_graphics)
        (setf l_viewPosition (jm_getViewPosition_0 this))
        (setf l_viewX (jm_getX_0 l_viewPosition))
        (setf l_viewY (jm_getY_0 l_viewPosition))
        (jm_paintXY_3 (jm_getAnimationInterface_0 this) l_graphics l_viewX l_viewY)))))

    
(unless (fboundp 'jm_damage_2) (cl-defgeneric jm_damage_2 (this p1 p2)))
(cl-defmethod jm_damage_2 ((this RTSLayer) l_damage l_damageType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RTSLayer.jstatic_id)))))

    
(unless (fboundp 'jm_downgrade_0) (cl-defgeneric jm_downgrade_0 (this)))
(cl-defmethod jm_downgrade_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (jm_downgrade_1 (JR.lexicalField this 'f_rtsLayerUtil) this))))

    
(unless (fboundp 'jm_upgrade_0) (cl-defgeneric jm_upgrade_0 (this)))
(cl-defmethod jm_upgrade_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (jm_upgrade_1 (JR.lexicalField this 'f_rtsLayerUtil) this))))

    
(unless (fboundp 'jm_isCompleted_0) (cl-defgeneric jm_isCompleted_0 (this)))
(cl-defmethod jm_isCompleted_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_hackVerticleBuild) (JR.lexicalField this 'f_BUILD_VALUE))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_build_0) (cl-defgeneric jm_build_0 (this)))
(cl-defmethod jm_build_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_buildFrameTimeHelper))
            (progn
            (setf (JR.lexicalField this 'f_animationInterface) (JR.lexicalField this 'f_buildAnimationInterface))
            (jm_nextFrame_0 (JR.lexicalField this 'f_verticleBuildAnimationInterface))
            (setf (JR.lexicalField this 'f_hackVerticleBuild) (JR.i32 (+ (JR.lexicalField this 'f_hackVerticleBuild) 1)))))
        (setf (JR.lexicalField this 'f_percentCompleteP) (JR.idiv (JR.i32 (* 100 (JR.lexicalField this 'f_hackVerticleBuild))) (JR.lexicalField this 'f_BUILD_VALUE)))
        (jm_updateInfo_0 (jm_getHudPaintable_0 this)))))

    
(unless (fboundp 'jm_isSelfUpgradeable_0) (cl-defgeneric jm_isSelfUpgradeable_0 (this)))
(cl-defmethod jm_isSelfUpgradeable_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCost_1 (JR.lexicalField this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_getDowngradeCost_0) (cl-defgeneric jm_getDowngradeCost_0 (this)))
(cl-defmethod jm_getDowngradeCost_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDowngradeCost_1 (JR.lexicalField this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_getUpgradeCost_0) (cl-defgeneric jm_getUpgradeCost_0 (this)))
(cl-defmethod jm_getUpgradeCost_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getUpgradeCost_1 (JR.lexicalField this 'f_rtsLayerUtil) this)))))

    
(unless (fboundp 'jm_isUpgradeable_0) (cl-defgeneric jm_isUpgradeable_0 (this)))
(cl-defmethod jm_isUpgradeable_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (if (< (jm_getLevel_0 this) (jm_getMaxLevel_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isDowngradeable_0) (cl-defgeneric jm_isDowngradeable_0 (this)))
(cl-defmethod jm_isDowngradeable_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (if (> (jm_getLevel_0 this) 1)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_level)))))

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this RTSLayer) l_level)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level))))

    
(unless (fboundp 'jm_getVerticleBuildAnimationInterface_0) (cl-defgeneric jm_getVerticleBuildAnimationInterface_0 (this)))
(cl-defmethod jm_getVerticleBuildAnimationInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_verticleBuildAnimationInterface)))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterface)))))

    
(unless (fboundp 'jm_setAnimationInterface_1) (cl-defgeneric jm_setAnimationInterface_1 (this p1)))
(cl-defmethod jm_setAnimationInterface_1 ((this RTSLayer) l_animationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterface) l_animationInterface))))

    
(unless (fboundp 'jm_setTarget_1) (cl-defgeneric jm_setTarget_1 (this p1)))
(cl-defmethod jm_setTarget_1 ((this RTSLayer) l_targetGameLayer)
  (let (l_anotherTargetDistance l_waypointBehaviorBase)
    (cl-block jreturn
        (setf l_anotherTargetDistance (jm_getDistance_2 (JR.lexicalField this 'f_layerDistanceUtil) this l_targetGameLayer))
        (setf l_waypointBehaviorBase (jm_getWaypointBehavior_0 this))
        (jm_setTargetWithDistance_2 l_waypointBehaviorBase l_targetGameLayer l_anotherTargetDistance))))

    
(unless (fboundp 'jm_createHudPaintable_0) (cl-defgeneric jm_createHudPaintable_0 (this)))
(cl-defmethod jm_createHudPaintable_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMaxLevel_0) (cl-defgeneric jm_getMaxLevel_0 (this)))
(cl-defmethod jm_getMaxLevel_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxLevel)))))

    
(unless (fboundp 'jm_setMaxLevel_1) (cl-defgeneric jm_setMaxLevel_1 (this p1)))
(cl-defmethod jm_setMaxLevel_1 ((this RTSLayer) l_maxLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_maxLevel) l_maxLevel))))

    
(unless (fboundp 'jm_getHealthInterface_0) (cl-defgeneric jm_getHealthInterface_0 (this)))
(cl-defmethod jm_getHealthInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_healthInterface)))))

    
(unless (fboundp 'jm_setHealthInterface_1) (cl-defgeneric jm_setHealthInterface_1 (this p1)))
(cl-defmethod jm_setHealthInterface_1 ((this RTSLayer) l_healthInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_healthInterface) l_healthInterface))))

    
(unless (fboundp 'jm_getRTSFormInput_0) (cl-defgeneric jm_getRTSFormInput_0 (this)))
(cl-defmethod jm_getRTSFormInput_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsFormInput)))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyed)))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this RTSLayer) l_destroyed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_destroyed) l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_add_1 (DestroyedLayerProcessor.jm_getInstance_0) this)
            (jm_removeListener_1 (ViewPositionEventHandler.jm_getInstance_0) this))))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (cl-defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getEndGeographicMapCellPositionList_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getOccupyingGeographicMapCellPositionList_0 (JR.lexicalField this 'f_geographicMapCellPositionAreaBase))))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (cl-defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionArea_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellPositionAreaBase)))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (cl-defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(cl-defmethod jm_shouldHandleStartSameAsEnd_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_handleCost_1) (cl-defgeneric jm_handleCost_1 (this p1)))
(cl-defmethod jm_handleCost_1 ((this RTSLayer) l_ownerLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (cl-defgeneric jm_getWaypointBehavior_0 (this)))
(cl-defmethod jm_getWaypointBehavior_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getParentLayer_0) (cl-defgeneric jm_getParentLayer_0 (this)))
(cl-defmethod jm_getParentLayer_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (cl-defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(cl-defmethod jm_getRTSLayer2LogHelper_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rtsLayer2LogHelper)))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (cl-defgeneric jm_getWaypointLogHelper_0 (this)))
(cl-defmethod jm_getWaypointLogHelper_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointLogHelperP)))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (cl-defgeneric jm_getWaypoint2LogHelper_0 (this)))
(cl-defmethod jm_getWaypoint2LogHelper_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypoint2LogHelperP)))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (cl-defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(cl-defmethod jm_getWaypointRunnableLogHelper_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointRunnableLogHelperP)))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (cl-defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(cl-defmethod jm_shouldAddWaypointFromBuilding_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (cl-defgeneric jm_getCaptionAnimationHelper_0 (this)))
(cl-defmethod jm_getCaptionAnimationHelper_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (cl-defgeneric jm_isShowMoreCaptionStates_0 (this)))
(cl-defmethod jm_isShowMoreCaptionStates_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_showMoreCaptionStates)))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this RTSLayer) l_geographicMapCellHistory l_geographicMapCellPositionBasicArrayList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellPosition_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (cl-defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (cl-defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(cl-defmethod jm_getMoveOutOfBuildAreaPath_1 ((this RTSLayer) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (cl-defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_1 ((this RTSLayer) l_pathsList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_teleportTo_1) (cl-defgeneric jm_teleportTo_1 (this p1)))
(cl-defmethod jm_teleportTo_1 ((this RTSLayer) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setLoad_1) (cl-defgeneric jm_setLoad_1 (this p1)))
(cl-defmethod jm_setLoad_1 ((this RTSLayer) l_resource)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackTo_1) (cl-defgeneric jm_trackTo_1 (this p1)))
(cl-defmethod jm_trackTo_1 ((this RTSLayer) l_reason)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_trackToDXY_2) (cl-defgeneric jm_trackToDXY_2 (this p1 p2)))
(cl-defmethod jm_trackToDXY_2 ((this RTSLayer) l_dx l_dy)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (cl-defgeneric jm_getTrackingEvent_0 (this)))
(cl-defmethod jm_getTrackingEvent_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_buildingChase_2) (cl-defgeneric jm_buildingChase_2 (this p1 p2)))
(cl-defmethod jm_buildingChase_2 ((this RTSLayer) l_allbinaryLayer l_cellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_allStop_0) (cl-defgeneric jm_allStop_0 (this)))
(cl-defmethod jm_allStop_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn nil)))

    
(defun RTSLayer.jm_getMinStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(defun RTSLayer.jm_getMaxStaticType_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 4))))

    
(defun RTSLayer.jm_isRTSLayer_1 (l_layerInterface)
  (let ()
    (cl-block jreturn
        (if (and (>= (jm_getType_0 l_layerInterface) (RTSLayer.jm_getMinStaticType_0)) (<= (jm_getType_0 l_layerInterface) (RTSLayer.jm_getMaxStaticType_0)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (cl-defgeneric jm_implmentsGameInputInterface_0 (this)))
(cl-defmethod jm_implmentsGameInputInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getRootName_0) (cl-defgeneric jm_getRootName_0 (this)))
(cl-defmethod jm_getRootName_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rootName)))))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (cl-defgeneric jm_getRotationAnimationInterface_0 (this)))
(cl-defmethod jm_getRotationAnimationInterface_0 ((this RTSLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this RTSLayer) l_index)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (jm_getRotationAnimationInterface_0 this) l_index))))

    
(unless (fboundp 'jm_setRotationAnimationInterface_1) (cl-defgeneric jm_setRotationAnimationInterface_1 (this p1)))
(cl-defmethod jm_setRotationAnimationInterface_1 ((this RTSLayer) l_rotationAnimationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_indexedButShouldBeRotationAnimationInterface) l_rotationAnimationInterface))))
(JR.inheritStatics "RTSLayer" "MultiPlayerGameLayer")
(JR.inheritStatics "RTSLayer" "TickableInterface")
(JR.inheritStatics "RTSLayer" "GameInputInterface")
(JR.inheritStatics "RTSLayer" "GameKeyEventSourceInterface")
(JR.inheritStatics "RTSLayer" "RTSInterface")
(JR.inheritStatics "RTSLayer" "PathFindingLayerInterface")


(JR.classPackage "RTSLayer" "org.allbinary.game.layer")

