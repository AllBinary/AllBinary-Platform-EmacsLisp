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

(defclass WaypointLayerInterface (JObject)
  ())

(defun WaypointLayerInterface.jnew_0 ()
  (let ((this (make-instance 'WaypointLayerInterface)))
    (WaypointLayerInterface.jinit_0 this)
    this))

(defun WaypointLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this WaypointLayerInterface) l_geographicMapCellHistory l_geographicMapCellPositionBasicArrayList)
  (JR.throw (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (cl-defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(cl-defmethod jm_getMoveOutOfBuildAreaPath_1 ((this WaypointLayerInterface) l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getMoveOutOfBuildAreaPath")))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (cl-defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_1 ((this WaypointLayerInterface) l_pathsList)
  (JR.throw (JR.newException "AbstractMethodError" "setClosestGeographicMapCellHistory")))

    
(unless (fboundp 'jm_teleportTo_1) (cl-defgeneric jm_teleportTo_1 (this p1)))
(cl-defmethod jm_teleportTo_1 ((this WaypointLayerInterface) l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "teleportTo")))

    
(unless (fboundp 'jm_setLoad_1) (cl-defgeneric jm_setLoad_1 (this p1)))
(cl-defmethod jm_setLoad_1 ((this WaypointLayerInterface) l_resource)
  (JR.throw (JR.newException "AbstractMethodError" "setLoad")))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSurroundingGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_isSelected_0) (cl-defgeneric jm_isSelected_0 (this)))
(cl-defmethod jm_isSelected_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isSelected")))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (cl-defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(cl-defmethod jm_shouldAddWaypointFromBuilding_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "shouldAddWaypointFromBuilding")))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (cl-defgeneric jm_isShowMoreCaptionStates_0 (this)))
(cl-defmethod jm_isShowMoreCaptionStates_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isShowMoreCaptionStates")))

    
(unless (fboundp 'jm_trackTo_1) (cl-defgeneric jm_trackTo_1 (this p1)))
(cl-defmethod jm_trackTo_1 ((this WaypointLayerInterface) l_reason)
  (JR.throw (JR.newException "AbstractMethodError" "trackTo")))

    
(unless (fboundp 'jm_trackToDXY_2) (cl-defgeneric jm_trackToDXY_2 (this p1 p2)))
(cl-defmethod jm_trackToDXY_2 ((this WaypointLayerInterface) l_dx l_dy)
  (JR.throw (JR.newException "AbstractMethodError" "trackToDXY")))

    
(unless (fboundp 'jm_buildingChase_2) (cl-defgeneric jm_buildingChase_2 (this p1 p2)))
(cl-defmethod jm_buildingChase_2 ((this WaypointLayerInterface) l_allbinaryLayer l_cellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "buildingChase")))

    
(unless (fboundp 'jm_getTrackingEvent_0) (cl-defgeneric jm_getTrackingEvent_0 (this)))
(cl-defmethod jm_getTrackingEvent_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTrackingEvent")))

    
(unless (fboundp 'jm_allStop_0) (cl-defgeneric jm_allStop_0 (this)))
(cl-defmethod jm_allStop_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "allStop")))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isWaypointListEmptyOrOnlyTargets")))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellPosition_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (cl-defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTopLeftGeographicMapCellPosition")))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (cl-defgeneric jm_getCaptionAnimationHelper_0 (this)))
(cl-defmethod jm_getCaptionAnimationHelper_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCaptionAnimationHelper")))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (cl-defgeneric jm_getWaypointBehavior_0 (this)))
(cl-defmethod jm_getWaypointBehavior_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWaypointBehavior")))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (cl-defgeneric jm_getWaypointLogHelper_0 (this)))
(cl-defmethod jm_getWaypointLogHelper_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWaypointLogHelper")))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (cl-defgeneric jm_getWaypoint2LogHelper_0 (this)))
(cl-defmethod jm_getWaypoint2LogHelper_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWaypoint2LogHelper")))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (cl-defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(cl-defmethod jm_getWaypointRunnableLogHelper_0 ((this WaypointLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWaypointRunnableLogHelper")))


(JR.classPackage "WaypointLayerInterface" "org.allbinary.game.layer.waypoint")

