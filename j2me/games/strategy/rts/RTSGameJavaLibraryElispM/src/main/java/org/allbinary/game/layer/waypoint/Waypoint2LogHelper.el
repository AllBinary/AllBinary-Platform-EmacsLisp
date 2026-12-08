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

(defclass Waypoint2LogHelper (JObject)
  ())

(defvar Waypoint2LogHelper.jcell_instance :jnone)
(defun Waypoint2LogHelper.jstatic_instance ()
  (when (eq Waypoint2LogHelper.jcell_instance :jnone) (setq Waypoint2LogHelper.jcell_instance nil) (setq Waypoint2LogHelper.jcell_instance (Waypoint2LogHelper.jnew_0)))
  Waypoint2LogHelper.jcell_instance)
(defun Waypoint2LogHelper.jset_instance (value) (setq Waypoint2LogHelper.jcell_instance value))
(gv-define-simple-setter Waypoint2LogHelper.jstatic_instance Waypoint2LogHelper.jset_instance)

(defun Waypoint2LogHelper.jnew_0 ()
  (let ((this (make-instance 'Waypoint2LogHelper)))
    (Waypoint2LogHelper.jinit_0 this)
    this))

(defun Waypoint2LogHelper.jinit_0 (this)
  this)

    
(defun Waypoint2LogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Waypoint2LogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_initRange_3) (cl-defgeneric jm_initRange_3 (this p1 p2 p3)))
(cl-defmethod jm_initRange_3 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_closeRange l_sensorRange)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processPossibleTarget_6) (cl-defgeneric jm_processPossibleTarget_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_processPossibleTarget_6 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_layerInterface l_anotherTargetDistance l_isShorterThanCurrentTargetDistance l_isCurrentTargetDestroyed)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processSetTarget_4) (cl-defgeneric jm_processSetTarget_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processSetTarget_4 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_layerInterface l_anotherTargetDistance)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processPossibleTargetCloser_4) (cl-defgeneric jm_processPossibleTargetCloser_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processPossibleTargetCloser_4 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_layerInterface l_anotherTargetDistance)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTarget_4) (cl-defgeneric jm_setTarget_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setTarget_4 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_layerInterface l_anotherTargetDistance)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTargetPath_1) (cl-defgeneric jm_setTargetPath_1 (this p1)))
(cl-defmethod jm_setTargetPath_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTargetPathIgnoreNewPath_2) (cl-defgeneric jm_setTargetPathIgnoreNewPath_2 (this p1 p2)))
(cl-defmethod jm_setTargetPathIgnoreNewPath_2 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processWaypoint_4) (cl-defgeneric jm_processWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processWaypoint_4 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_targetLayer l_size)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTracked_2) (cl-defgeneric jm_processWaypointTracked_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTracked_2 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTrackedVisit_2) (cl-defgeneric jm_processWaypointTrackedVisit_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTrackedVisit_2 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processWaypointTrackedWithoutProgress_2) (cl-defgeneric jm_processWaypointTrackedWithoutProgress_2 (this p1 p2)))
(cl-defmethod jm_processWaypointTrackedWithoutProgress_2 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_reason)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_wander_1) (cl-defgeneric jm_wander_1 (this p1)))
(cl-defmethod jm_wander_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_targetDestroyed_1) (cl-defgeneric jm_targetDestroyed_1 (this p1)))
(cl-defmethod jm_targetDestroyed_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processTargeting_3) (cl-defgeneric jm_processTargeting_3 (this p1 p2 p3)))
(cl-defmethod jm_processTargeting_3 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processTargetingNonWayPoint_3) (cl-defgeneric jm_processTargetingNonWayPoint_3 (this p1 p2 p3)))
(cl-defmethod jm_processTargetingNonWayPoint_3 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_dx l_dy)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypoint_4) (cl-defgeneric jm_removeWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_removeWaypoint_4 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_waypointLayer l_reason)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypointList_3) (cl-defgeneric jm_removeWaypointList_3 (this p1 p2 p3)))
(cl-defmethod jm_removeWaypointList_3 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior2 l_list)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeWaypointClear_1) (cl-defgeneric jm_removeWaypointClear_1 (this p1)))
(cl-defmethod jm_removeWaypointClear_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_clearTarget_1) (cl-defgeneric jm_clearTarget_1 (this p1)))
(cl-defmethod jm_clearTarget_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromUser_2) (cl-defgeneric jm_addWaypointFromUser_2 (this p1 p2)))
(cl-defmethod jm_addWaypointFromUser_2 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_targetMovedSoRetarget_1) (cl-defgeneric jm_targetMovedSoRetarget_1 (this p1)))
(cl-defmethod jm_targetMovedSoRetarget_1 ((this Waypoint2LogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "Waypoint2LogHelper" "org.allbinary.game.layer.waypoint")

