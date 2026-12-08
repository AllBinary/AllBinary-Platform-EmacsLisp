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
;;;; package org.allbinary.game.layer.waypoint

(defclass MultipassNoCacheWaypoint (WaypointBase)
  ((f_logUtil :initform nil)
   (f_ownerLayer :initform nil)))

(JR.registerInterfaces (quote MultipassNoCacheWaypoint) (quote (BuildingEventListenerInterface )))

    
(defun MultipassNoCacheWaypoint.jnew_2 (l_ownerLayer l_sound)
  (let ((this (make-instance 'MultipassNoCacheWaypoint)))
    (MultipassNoCacheWaypoint.jinit_2 this l_ownerLayer l_sound)
    this))

(defun MultipassNoCacheWaypoint.jinit_2 (this l_ownerLayer l_sound)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WaypointBase" 1 this l_sound)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_ownerLayer) l_ownerLayer)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this MultipassNoCacheWaypoint) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote WaypointBase) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)))))

    
(unless (fboundp 'jm_releaseCachedPaths_0) (cl-defgeneric jm_releaseCachedPaths_0 (this)))
(cl-defmethod jm_releaseCachedPaths_0 ((this MultipassNoCacheWaypoint))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getPathFindingInfo_1) (cl-defgeneric jm_getPathFindingInfo_1 (this p1)))
(cl-defmethod jm_getPathFindingInfo_1 ((this MultipassNoCacheWaypoint) l_geographicMapCellPosition)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_startGeographicMapCellPosition l_endGeographicMapCellPosition l_geographicMapCompositeInterface l_geographicMapInterface l_raceTrackGeographicMap l_raceTrackGeographicMapCellTypeFactory l_customMapGenerator l_customMapArray l_pathFindingInfo)
    (cl-block jreturn
        (setf l_startGeographicMapCellPosition l_geographicMapCellPosition)
        (setf l_endGeographicMapCellPosition (jm_getEndGeographicMapCellPosition_1 this l_startGeographicMapCellPosition))
        (if (null l_endGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn (PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO))))
        (if (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition)
            (progn
            (if (jm_shouldHandleStartSameAsEnd_0 (JR.lexicalField this 'f_ownerLayer))
                (progn
                (cl-return-from jreturn (PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str l_endGeographicMapCellPosition))))))))
        (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_raceTrackGeographicMap l_geographicMapInterface)
        (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_raceTrackGeographicMap))
        (setf l_customMapGenerator (jm_getCustomMapGenerator_0 l_raceTrackGeographicMap))
        (jm_copyMapIntoCustomMap_0 l_customMapGenerator)
        (setf l_customMapArray (jm_getCustomMapArray_0 l_customMapGenerator))
        (setf (aref (aref l_customMapArray (jm_getRow_0 l_startGeographicMapCellPosition)) (jm_getColumn_0 l_startGeographicMapCellPosition)) (jm_getStartType_0 l_raceTrackGeographicMapCellTypeFactory))
        (setf (aref (aref l_customMapArray (jm_getRow_0 l_endGeographicMapCellPosition)) (jm_getColumn_0 l_endGeographicMapCellPosition)) (jm_getEndType_0 l_raceTrackGeographicMapCellTypeFactory))
        (setf l_pathFindingInfo (jm_getInstancePathFindingInfo_2 (PathFindingInfoFactory.jm_getInstance_0) l_raceTrackGeographicMap l_customMapArray))
        (cl-return-from jreturn l_pathFindingInfo)))))

    
(unless (fboundp 'jm_getPathsList_3) (cl-defgeneric jm_getPathsList_3 (this p1 p2 p3)))
(cl-defmethod jm_getPathsList_3 ((this MultipassNoCacheWaypoint) l_geographicMapCellPosition l_pathFindingInfo l_multipassState)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition))) (and l_pathFindingInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'PathFindingInfo) (not (JR.instanceOf l_pathFindingInfo 'PathFindingInfo))) (and l_multipassState (with-no-warnings (cl-next-method-p)) (cl-find-class 'MultipassState) (not (JR.instanceOf l_multipassState 'MultipassState)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_list l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (null l_pathFindingInfo)
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "pathFindingInfo: " (JR.str l_pathFindingInfo)) this "getPathsList")
                (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
            (setf l_geographicMapCompositeInterface (JR.lexicalField this 'f_allBinaryGameLayerManagerP))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (setf l_list (jm_createN_4 (PathGenerator.jm_getInstance_0) l_geographicMapInterface l_pathFindingInfo 2 l_multipassState))
            (if (and (not (null l_list)) (not (eq l_list (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
                (progn
                (if (< (jm_size_0 l_list) 1)
                    (progn
                    (JR.throw (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
                (cl-return-from jreturn l_list)))
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getPathsList" l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0))))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPosition_1) (cl-defgeneric jm_getEndGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_getEndGeographicMapCellPosition_1 ((this MultipassNoCacheWaypoint) l_startGeographicMapCellPosition)
  (let (l_endList l_endGeographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_endList (jm_getEndGeographicMapCellPositionList_0 (JR.lexicalField this 'f_ownerLayer)))
        (setf l_endGeographicMapCellPosition (jm_getRandom_1 (BasicArrayListUtil.jm_getInstance_0) l_endList))
        (if (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition)
            (progn
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 l_endList) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_endGeographicMapCellPosition (jm_get_1 l_endList l_index))
                (if (not (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition))
                    (progn
                    (cl-return-from jbreak))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (cl-return-from jreturn l_endGeographicMapCellPosition))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this MultipassNoCacheWaypoint) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (cl-defgeneric jm_onBuildingEvent_1 (this p1)))
(cl-defmethod jm_onBuildingEvent_1 ((this MultipassNoCacheWaypoint) l_event)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this MultipassNoCacheWaypoint))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (jm_getConnectedWaypointList_0 this)))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this MultipassNoCacheWaypoint) l_unitLayer)
  (let (l_size l_unitWaypointBehavior l_rtsLayer)
    (cl-block jreturn
        (if (not (eq (aref (jm_getGroupInterface_0 l_unitLayer) 0) (aref (jm_getGroupInterface_0 (JR.lexicalField this 'f_ownerLayer)) 0)))
            (progn
            (cl-return-from jreturn)))
        (setf l_size (jm_size_0 (jm_getConnectedWaypointList_0 this)))
        (if (> l_size 0)
            (progn
            (setf l_unitWaypointBehavior (jm_getWaypointBehavior_0 l_unitLayer))
            (cl-block jbreak (while (> (jm_size_0 (jm_getConnectedWaypointList_0 this)) 0)
                    (cl-block jcontinue
                (setf l_rtsLayer (jm_get_1 (jm_getConnectedWaypointList_0 this) 0))
                (if (jm_isDestroyed_0 l_rtsLayer)
                    (progn
                    (jm_remove_1 (jm_getConnectedWaypointList_0 this) l_rtsLayer))
                    (progn
                    (jm_handleCost_1 l_unitLayer (JR.lexicalField this 'f_ownerLayer))
                    (jm_insertWaypoint_2 l_unitWaypointBehavior 0 l_rtsLayer)
                    (cl-return-from jbreak)))))))))))
(JR.inheritStatics "MultipassNoCacheWaypoint" "WaypointBase")
(JR.inheritStatics "MultipassNoCacheWaypoint" "BuildingEventListenerInterface")


(JR.classPackage "MultipassNoCacheWaypoint" "org.allbinary.game.layer.waypoint")

