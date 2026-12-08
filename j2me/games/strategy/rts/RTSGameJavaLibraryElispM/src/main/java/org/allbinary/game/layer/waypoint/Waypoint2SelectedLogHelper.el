;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.layer.waypoint

(defclass Waypoint2SelectedLogHelper (Waypoint2LogHelper)
  ((f_logUtil :initform nil)
   (f_commonSeps :initform nil)
   (f_positionStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_ENEMY_POSSIBLE_TARGET :initform nil)
   (f_CLOSE_RANGE :initform nil)
   (f_SENSOR_RANGE :initform nil)
   (f_ONLY_TARGETS :initform nil)
   (f_SHORTER_THAN_CURRENT_TARGET_DISTANCE :initform nil)
   (f_CURRENT_TARGET_DESTROYED :initform nil)
   (f_CURRENT_TARGET_NOT_AVAILABLE :initform nil)
   (f_PROCESS_POSSIBLE_TARGET :initform nil)))

(defvar Waypoint2SelectedLogHelper.jcell_instanceC :jnone)
(defun Waypoint2SelectedLogHelper.jstatic_instanceC ()
  (when (eq Waypoint2SelectedLogHelper.jcell_instanceC :jnone) (setq Waypoint2SelectedLogHelper.jcell_instanceC nil) (setq Waypoint2SelectedLogHelper.jcell_instanceC (Waypoint2SelectedLogHelper.jnew_0)))
  Waypoint2SelectedLogHelper.jcell_instanceC)
(defun Waypoint2SelectedLogHelper.jset_instanceC (value) (setq Waypoint2SelectedLogHelper.jcell_instanceC value))
(gv-define-simple-setter Waypoint2SelectedLogHelper.jstatic_instanceC Waypoint2SelectedLogHelper.jset_instanceC)

(defun Waypoint2SelectedLogHelper.jnew_0 ()
  (let ((this (make-instance 'Waypoint2SelectedLogHelper)))
    (Waypoint2SelectedLogHelper.jinit_0 this)
    this))

(defun Waypoint2SelectedLogHelper.jinit_0 (this)
  (JR.superInit "Waypoint2LogHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
    (setf (slot-value this 'f_positionStrings) (PositionStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_ENEMY_POSSIBLE_TARGET) " Enemy Possible Target: ")
    (setf (slot-value this 'f_CLOSE_RANGE) "closeRange: ")
    (setf (slot-value this 'f_SENSOR_RANGE) " sensorRange: ")
    (setf (slot-value this 'f_ONLY_TARGETS) " Only Targets: ")
    (setf (slot-value this 'f_SHORTER_THAN_CURRENT_TARGET_DISTANCE) " isShorterThanCurrentTargetDistance: ")
    (setf (slot-value this 'f_CURRENT_TARGET_DESTROYED) " isCurrentTargetDestroyed: ")
    (setf (slot-value this 'f_CURRENT_TARGET_NOT_AVAILABLE) " isCurrentTargetNotAvailable: ")
    (setf (slot-value this 'f_PROCESS_POSSIBLE_TARGET) "selected: processPossibleTarget1")
  this)

    
(defun Waypoint2SelectedLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Waypoint2SelectedLogHelper.jstatic_instanceC)))))

    
(unless (fboundp 'jm_initRange_3) (cl-defgeneric jm_initRange_3 (this p1 p2 p3)))
(cl-defmethod jm_initRange_3 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_closeRange l_sensorRange)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CLOSE_RANGE))
        (jm_appendint_1 l_stringBuffer l_closeRange)
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SENSOR_RANGE))
        (jm_appendint_1 l_stringBuffer l_sensorRange)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: initRange"))))

    
(unless (fboundp 'jm_processPossibleTarget_6) (cl-defgeneric jm_processPossibleTarget_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_processPossibleTarget_6 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase l_layerInterface l_anotherTargetDistance l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (and (jm_isWaypointListEmptyOrOnlyTargets_0 l_waypointBehaviorBase) (jm_isInSensorRange_2 l_waypointBehaviorBase l_layerInterface l_anotherTargetDistance))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ONLY_TARGETS))
            (jm_appendboolean_1 l_stringBuffer (jm_isWaypointListEmptyOrOnlyTargets_0 l_waypointBehaviorBase))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_SHORTER_THAN_CURRENT_TARGET_DISTANCE))
            (jm_appendboolean_1 l_stringBuffer l_isShorterThanCurrentTargetDistance)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CURRENT_TARGET_DESTROYED))
            (jm_appendboolean_1 l_stringBuffer l_isCurrentTargetDestroyed)
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_CURRENT_TARGET_NOT_AVAILABLE))
            (jm_appendboolean_1 l_stringBuffer (null (jm_getCurrentTargetLayerInterface_0 l_waypointBehaviorBase)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (JR.lexicalField this 'f_PROCESS_POSSIBLE_TARGET))))))))

    
(unless (fboundp 'jm_processSetTarget_4) (cl-defgeneric jm_processSetTarget_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processSetTarget_4 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase l_layerInterface l_anotherTargetDistance)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getCurrentTargetingStateString_0 l_waypointBehaviorBase))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ENEMY_POSSIBLE_TARGET))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_layerInterface))
        (jm_append_1 l_stringBuffer " anotherTargetDistance: ")
        (jm_appendint_1 l_stringBuffer l_anotherTargetDistance)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processPossibleTarget2")))))

    
(unless (fboundp 'jm_processPossibleTargetCloser_4) (cl-defgeneric jm_processPossibleTargetCloser_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processPossibleTargetCloser_4 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase l_layerInterface l_anotherTargetDistance)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getCurrentTargetingStateString_0 l_waypointBehaviorBase))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_ENEMY_POSSIBLE_TARGET))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_layerInterface))
        (jm_append_1 l_stringBuffer " anotherTargetDistance: ")
        (jm_appendint_1 l_stringBuffer l_anotherTargetDistance)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processPossibleTarget3")))))

    
(unless (fboundp 'jm_setTarget_4) (cl-defgeneric jm_setTarget_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setTarget_4 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase l_layerInterface l_anotherTargetDistance)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_waypointBehaviorBase))
        (jm_append_1 l_stringBuffer " targeting: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_layerInterface))
        (jm_append_1 l_stringBuffer " at: ")
        (jm_appendint_1 l_stringBuffer l_anotherTargetDistance)
        (jm_append_1 l_stringBuffer " instead of: ")
        (jm_append_1 l_stringBuffer (jm_getCurrentTargetingStateString_0 l_waypointBehaviorBase))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: setTarget")))))

    
(unless (fboundp 'jm_setTargetPath_1) (cl-defgeneric jm_setTargetPath_1 (this p1)))
(cl-defmethod jm_setTargetPath_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Target Destroyed" this "selected: setTargetPath"))))

    
(unless (fboundp 'jm_setTargetPathIgnoreNewPath_2) (cl-defgeneric jm_setTargetPathIgnoreNewPath_2 (this p1 p2)))
(cl-defmethod jm_setTargetPathIgnoreNewPath_2 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Set Path To Target: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getCurrentTargetLayerInterface_0 l_waypointBehaviorBase)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (jm_getCurrentTargetLayerInterface_0 l_waypointBehaviorBase)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: setTargetPath")))))

    
(unless (fboundp 'jm_processWaypoint_4) (cl-defgeneric jm_processWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processWaypoint_4 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase l_targetLayer l_size)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Size: ")
        (jm_appendint_1 l_stringBuffer l_size)
        (jm_append_1 l_stringBuffer " Waypoint: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_targetLayer))
        (jm_append_1 l_stringBuffer " Target: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (jm_getCurrentTargetLayerInterface_0 l_waypointBehaviorBase)))
        (jm_append_1 l_stringBuffer " isTrackingWaypoint: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isTrackingWaypoint_0 l_waypointBehaviorBase))
        (jm_append_1 l_stringBuffer " WaypointOverridesAttacking: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isWaypointOverridesAttacking_0 l_waypointBehaviorBase))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processWaypoint")))))

    
(unless (fboundp 'jm_processWaypointTracked_2) (cl-defgeneric jm_processWaypointTracked_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTracked_2 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_waypointBehaviorBase)
  (if (or (and l_waypointBehaviorBase (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_waypointBehaviorBase 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " currentPathGeographicMapCellPosition: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (jm_getCurrentPathGeographicMapCellPosition_0 l_waypointBehaviorBase)))
        (jm_append_1 l_stringBuffer " nextUnvisitedPathGeographicMapCellPosition: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (jm_getNextUnvisitedPathGeographicMapCellPosition_0 l_waypointBehaviorBase)))
        (jm_append_1 l_stringBuffer " Tracked: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (jm_getTracked_0 (jm_getCurrentGeographicMapCellHistory_0 l_waypointBehaviorBase))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processWaypoint")))))

    
(unless (fboundp 'jm_processWaypointTrackedVisit_2) (cl-defgeneric jm_processWaypointTrackedVisit_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTrackedVisit_2 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_geographicMapCellPosition)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Visited: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_geographicMapCellPosition))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processWaypoint")))))

    
(unless (fboundp 'jm_processWaypointTrackedWithoutProgress_2) (cl-defgeneric jm_processWaypointTrackedWithoutProgress_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTrackedWithoutProgress_2 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_reason)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) l_reason)) this "turnTo"))))

    
(unless (fboundp 'jm_wander_1) (cl-defgeneric jm_wander_1 (this p1)))
(cl-defmethod jm_wander_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getName_0 l_associatedAdvancedRTSGameLayer) this "wander"))))

    
(unless (fboundp 'jm_targetDestroyed_1) (cl-defgeneric jm_targetDestroyed_1 (this p1)))
(cl-defmethod jm_targetDestroyed_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " Target Destroyed")) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_processTargeting_3) (cl-defgeneric jm_processTargeting_3 (this p1 p2 p3)))
(cl-defmethod jm_processTargeting_3 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 l_stringBuffer l_dx)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 l_stringBuffer l_dy)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_processTargetingNonWayPoint_3) (cl-defgeneric jm_processTargetingNonWayPoint_3 (this p1 p2 p3)))
(cl-defmethod jm_processTargetingNonWayPoint_3 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Targeting Non Waypoint ")
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DX_LABEL))
        (jm_appendint_1 l_stringBuffer l_dx)
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_positionStrings) 'f_DY_LABEL))
        (jm_appendint_1 l_stringBuffer l_dy)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: processTargeting"))))

    
(unless (fboundp 'jm_removeWaypoint_4) (cl-defgeneric jm_removeWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_removeWaypoint_4 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_waypointLayer l_reason)
  (if (or (and l_unitWaypointBehavior2 (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_unitWaypointBehavior2 'WaypointBehaviorBase)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_unitWaypointBehavior2))
        (jm_append_1 l_stringBuffer " remove: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_waypointLayer))
        (jm_append_1 l_stringBuffer " because: ")
        (jm_append_1 l_stringBuffer l_reason)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: removeWaypoint")))))

    
(unless (fboundp 'jm_removeWaypointList_3) (cl-defgeneric jm_removeWaypointList_3 (this p1 p2 p3)))
(cl-defmethod jm_removeWaypointList_3 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_list)
  (if (or (and l_unitWaypointBehavior2 (with-no-warnings (cl-next-method-p)) (cl-find-class 'WaypointBehaviorBase) (not (JR.instanceOf l_unitWaypointBehavior2 'WaypointBehaviorBase))) (and l_list (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_list 'BasicArrayList)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_unitWaypointBehavior2))
        (jm_append_1 l_stringBuffer " Waypoints: ")
        (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_list))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: removeWaypoint")))))

    
(unless (fboundp 'jm_removeWaypointClear_1) (cl-defgeneric jm_removeWaypointClear_1 (this p1)))
(cl-defmethod jm_removeWaypointClear_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " Clearing removed waypoint")) this "selected: removeWaypoint"))))

    
(unless (fboundp 'jm_clearTarget_1) (cl-defgeneric jm_clearTarget_1 (this p1)))
(cl-defmethod jm_clearTarget_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " Cleared Target")) this "selected: clearTarget"))))

    
(unless (fboundp 'jm_addWaypointFromUser_2) (cl-defgeneric jm_addWaypointFromUser_2 (this p1 p2)))
(cl-defmethod jm_addWaypointFromUser_2 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_associatedAdvancedRTSGameLayer))
        (jm_append_1 l_stringBuffer " Adding Waypoint to Selected: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 l_advancedRTSGameLayer))
        (if (not (null (jm_getParentLayer_0 l_advancedRTSGameLayer)))
            (progn
            (jm_append_1 l_stringBuffer " With Parent: ")
            (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getParentLayer_0 l_advancedRTSGameLayer)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "selected: onWaypointEvent"))))

    
(unless (fboundp 'jm_targetMovedSoRetarget_1) (cl-defgeneric jm_targetMovedSoRetarget_1 (this p1)))
(cl-defmethod jm_targetMovedSoRetarget_1 ((this Waypoint2SelectedLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_associatedAdvancedRTSGameLayer)) " - target moved so retargeting")) this "turnTo"))))
(JR.inheritStatics "Waypoint2SelectedLogHelper" "Waypoint2LogHelper")


(JR.classPackage "Waypoint2SelectedLogHelper" "org.allbinary.game.layer.waypoint")

