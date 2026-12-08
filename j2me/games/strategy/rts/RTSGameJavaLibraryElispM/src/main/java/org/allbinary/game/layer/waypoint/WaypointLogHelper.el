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

(defclass WaypointLogHelper (JObject)
  ())

(defvar WaypointLogHelper.jcell_instance :jnone)
(defun WaypointLogHelper.jstatic_instance ()
  (when (eq WaypointLogHelper.jcell_instance :jnone) (setq WaypointLogHelper.jcell_instance nil) (setq WaypointLogHelper.jcell_instance (WaypointLogHelper.jnew_0)))
  WaypointLogHelper.jcell_instance)
(defun WaypointLogHelper.jset_instance (value) (setq WaypointLogHelper.jcell_instance value))
(gv-define-simple-setter WaypointLogHelper.jstatic_instance WaypointLogHelper.jset_instance)

(defun WaypointLogHelper.jnew_0 ()
  (let ((this (make-instance 'WaypointLogHelper)))
    (WaypointLogHelper.jinit_0 this)
    this))

(defun WaypointLogHelper.jinit_0 (this)
  this)

    
(defun WaypointLogHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WaypointLogHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_onWaypointEvent_2) (cl-defgeneric jm_onWaypointEvent_2 (this p1 p2)))
(cl-defmethod jm_onWaypointEvent_2 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuilding_2) (cl-defgeneric jm_addWaypointFromBuilding_2 (this p1 p2)))
(cl-defmethod jm_addWaypointFromBuilding_2 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addWaypointFromBuildingList_3) (cl-defgeneric jm_addWaypointFromBuildingList_3 (this p1 p2 p3)))
(cl-defmethod jm_addWaypointFromBuildingList_3 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_advancedRTSGameLayer l_list)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_insertWaypoint_4) (cl-defgeneric jm_insertWaypoint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_insertWaypoint_4 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_index l_rtsLayer l_waypointName)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_insertWaypointList_5) (cl-defgeneric jm_insertWaypointList_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_insertWaypointList_5 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_index l_rtsLayer l_waypointName l_list)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistoryList_2) (cl-defgeneric jm_setRandomGeographicMapCellHistoryList_2 (this p1 p2)))
(cl-defmethod jm_setRandomGeographicMapCellHistoryList_2 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_pathsList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_moveAwayFromBuilding_1) (cl-defgeneric jm_moveAwayFromBuilding_1 (this p1)))
(cl-defmethod jm_moveAwayFromBuilding_1 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_needToMove_2) (cl-defgeneric jm_needToMove_2 (this p1 p2)))
(cl-defmethod jm_needToMove_2 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_unitWaypointBehavior)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setRandomGeographicMapCellHistory_1) (cl-defgeneric jm_setRandomGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setRandomGeographicMapCellHistory_1 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setCurrentPathGeographicMapCellPosition_3) (cl-defgeneric jm_setCurrentPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setCurrentPathGeographicMapCellPosition_3 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_existingCurrentPathGeographicMapCellPosition l_currentPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setNextUnvisitedPathGeographicMapCellPosition_3) (cl-defgeneric jm_setNextUnvisitedPathGeographicMapCellPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setNextUnvisitedPathGeographicMapCellPosition_3 ((this WaypointLogHelper) l_associatedAdvancedRTSGameLayer l_existingNextUnvisitedPathGeographicMapCellPosition l_nextUnvisitedPathGeographicMapCellPosition)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "WaypointLogHelper" "org.allbinary.game.layer.waypoint")

