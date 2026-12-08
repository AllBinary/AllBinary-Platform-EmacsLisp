;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NullPathFindingLayer (JObject)
  ())

(JR.registerInterfaces (quote NullPathFindingLayer) (quote (PathFindingLayerInterface )))

(defvar NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER :jnone)
(defun NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER ()
  (when (eq NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER :jnone) (setq NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER nil) (setq NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER (NullPathFindingLayer.jnew_0)))
  NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER)
(defun NullPathFindingLayer.jset_NULL_PATH_FINDING_LAYER (value) (setq NullPathFindingLayer.jcell_NULL_PATH_FINDING_LAYER value))
(gv-define-simple-setter NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER NullPathFindingLayer.jset_NULL_PATH_FINDING_LAYER)

(defun NullPathFindingLayer.jnew_0 ()
  (let ((this (make-instance 'NullPathFindingLayer)))
    (NullPathFindingLayer.jinit_0 this)
    this))

(defun NullPathFindingLayer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (cl-defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getEndGeographicMapCellPositionList_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (cl-defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(cl-defmethod jm_shouldHandleStartSameAsEnd_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (cl-defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionArea_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_handleCost_1) (cl-defgeneric jm_handleCost_1 (this p1)))
(cl-defmethod jm_handleCost_1 ((this NullPathFindingLayer) l_ownerLayer)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getParentLayer_0) (cl-defgeneric jm_getParentLayer_0 (this)))
(cl-defmethod jm_getParentLayer_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (cl-defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(cl-defmethod jm_getRTSLayer2LogHelper_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTarget_1) (cl-defgeneric jm_setTarget_1 (this p1)))
(cl-defmethod jm_setTarget_1 ((this NullPathFindingLayer) l_targetGameLayer)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this NullPathFindingLayer) l_geographicMapCellHistory l_geographicMapCellPositionBasicArrayList)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMoveOutOfBuildAreaPath_1) (cl-defgeneric jm_getMoveOutOfBuildAreaPath_1 (this p1)))
(cl-defmethod jm_getMoveOutOfBuildAreaPath_1 ((this NullPathFindingLayer) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setClosestGeographicMapCellHistory_1) (cl-defgeneric jm_setClosestGeographicMapCellHistory_1 (this p1)))
(cl-defmethod jm_setClosestGeographicMapCellHistory_1 ((this NullPathFindingLayer) l_pathsList)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_teleportTo_1) (cl-defgeneric jm_teleportTo_1 (this p1)))
(cl-defmethod jm_teleportTo_1 ((this NullPathFindingLayer) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setLoad_1) (cl-defgeneric jm_setLoad_1 (this p1)))
(cl-defmethod jm_setLoad_1 ((this NullPathFindingLayer) l_resource)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSurroundingGeographicMapCellPositionList_0) (cl-defgeneric jm_getSurroundingGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getSurroundingGeographicMapCellPositionList_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isSelected_0) (cl-defgeneric jm_isSelected_0 (this)))
(cl-defmethod jm_isSelected_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_shouldAddWaypointFromBuilding_0) (cl-defgeneric jm_shouldAddWaypointFromBuilding_0 (this)))
(cl-defmethod jm_shouldAddWaypointFromBuilding_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isShowMoreCaptionStates_0) (cl-defgeneric jm_isShowMoreCaptionStates_0 (this)))
(cl-defmethod jm_isShowMoreCaptionStates_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackTo_1) (cl-defgeneric jm_trackTo_1 (this p1)))
(cl-defmethod jm_trackTo_1 ((this NullPathFindingLayer) l_reason)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_trackToDXY_2) (cl-defgeneric jm_trackToDXY_2 (this p1 p2)))
(cl-defmethod jm_trackToDXY_2 ((this NullPathFindingLayer) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_buildingChase_2) (cl-defgeneric jm_buildingChase_2 (this p1 p2)))
(cl-defmethod jm_buildingChase_2 ((this NullPathFindingLayer) l_allbinaryLayer l_cellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTrackingEvent_0) (cl-defgeneric jm_getTrackingEvent_0 (this)))
(cl-defmethod jm_getTrackingEvent_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_allStop_0) (cl-defgeneric jm_allStop_0 (this)))
(cl-defmethod jm_allStop_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellPosition_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTopLeftGeographicMapCellPosition_0) (cl-defgeneric jm_getTopLeftGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getTopLeftGeographicMapCellPosition_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCaptionAnimationHelper_0) (cl-defgeneric jm_getCaptionAnimationHelper_0 (this)))
(cl-defmethod jm_getCaptionAnimationHelper_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointBehavior_0) (cl-defgeneric jm_getWaypointBehavior_0 (this)))
(cl-defmethod jm_getWaypointBehavior_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointLogHelper_0) (cl-defgeneric jm_getWaypointLogHelper_0 (this)))
(cl-defmethod jm_getWaypointLogHelper_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypoint2LogHelper_0) (cl-defgeneric jm_getWaypoint2LogHelper_0 (this)))
(cl-defmethod jm_getWaypoint2LogHelper_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointRunnableLogHelper_0) (cl-defgeneric jm_getWaypointRunnableLogHelper_0 (this)))
(cl-defmethod jm_getWaypointRunnableLogHelper_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGroupInterface_0) (cl-defgeneric jm_getGroupInterface_0 (this)))
(cl-defmethod jm_getGroupInterface_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this NullPathFindingLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullPathFindingLayer" "PathFindingLayerInterface")


(JR.classPackage "NullPathFindingLayer" "org.allbinary.game.layer")

