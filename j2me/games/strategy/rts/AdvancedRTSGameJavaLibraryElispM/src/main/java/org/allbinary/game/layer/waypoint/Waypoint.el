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

(defclass Waypoint (WaypointBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_ownerLayer :initform nil)
   (f_endList :initform nil)
   (f_paths :initform nil)))

(JR.registerInterfaces (quote Waypoint) (quote (BuildingEventListenerInterface )))

    
(defun Waypoint.jnew_2 (l_ownerLayer l_sound)
  (let ((this (make-instance 'Waypoint)))
    (Waypoint.jinit_2 this l_ownerLayer l_sound)
    this))

(defun Waypoint.jinit_2 (this l_ownerLayer l_sound)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "WaypointBase" 1 this l_sound)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_endList) (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))
    (setf (slot-value this 'f_paths) (slot-value (JR.lexicalField this 'f_basicArrayListUtil) 'f_NULL_ARRAY_OF_ARRAY)) nil)
        (setf (JR.lexicalField this 'f_ownerLayer) l_ownerLayer)))
  this)

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this Waypoint) l_allBinaryGameLayerManager)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface l_tiledLayer)
    (cl-block jreturn
        (JR.superCall (quote WaypointBase) (function jm_setAllBinaryGameLayerManager_1) this l_allBinaryGameLayerManager)
        (setf l_geographicMapCompositeInterface l_allBinaryGameLayerManager)
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (if (not (eq (JR.lexicalField this 'f_paths) (slot-value (JR.lexicalField this 'f_basicArrayListUtil) 'f_NULL_ARRAY_OF_ARRAY)))
            (progn
            (JR.throw (JR.newException "RuntimeException"))))
        (setf (JR.lexicalField this 'f_endList) (jm_getEndGeographicMapCellPositionList_0 (JR.lexicalField this 'f_ownerLayer)))
        (setf (JR.lexicalField this 'f_paths) (JR.newArray nil (jm_getColumns_0 l_tiledLayer) (jm_getRows_0 l_tiledLayer)))
        (jm_clearPaths_0 this)))))

    
(unless (fboundp 'jm_releaseCachedPaths_0) (cl-defgeneric jm_releaseCachedPaths_0 (this)))
(cl-defmethod jm_releaseCachedPaths_0 ((this Waypoint))
  (let (l_pathsList l_rowIndex l_columnIndex)
    (cl-block jreturn
        (progn
            (setf l_columnIndex (length (JR.lexicalField this 'f_paths)))
            (cl-block jbreak (while (>= (setf l_columnIndex (JR.i32 (- l_columnIndex 1))) 0)
                (cl-block jcontinue
            (progn
                (setf l_rowIndex (length (JR.lexicalField this 'f_paths)))
                (cl-block jbreak (while (>= (setf l_rowIndex (JR.i32 (- l_rowIndex 1))) 0)
                    (cl-block jcontinue
                (setf l_pathsList (aref (aref (JR.lexicalField this 'f_paths) l_columnIndex) l_rowIndex))
                (if (not (eq l_pathsList (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))
                    (progn
                    (jm_release_1 (BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0) l_pathsList))))))))))))))

    
(unless (fboundp 'jm_getPathsListFromCacheOnly_1) (cl-defgeneric jm_getPathsListFromCacheOnly_1 (this p1)))
(cl-defmethod jm_getPathsListFromCacheOnly_1 ((this Waypoint) l_geographicMapCellPosition)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (aref (JR.lexicalField this 'f_paths) (jm_getColumn_0 l_geographicMapCellPosition)) (jm_getRow_0 l_geographicMapCellPosition)))))))

    
(unless (fboundp 'jm_getPathsListRunnable_1) (cl-defgeneric jm_getPathsListRunnable_1 (this p1)))
(cl-defmethod jm_getPathsListRunnable_1 ((this Waypoint) l_geographicMapCellPosition)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_pathsList)
    (cl-block jreturn
        (setf l_pathsList (aref (aref (JR.lexicalField this 'f_paths) (jm_getColumn_0 l_geographicMapCellPosition)) (jm_getRow_0 l_geographicMapCellPosition)))
        (if (eq l_pathsList (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))
            (progn
            (setf l_pathsList (jm_createPaths_1 this l_geographicMapCellPosition))
            (setf (aref (aref (JR.lexicalField this 'f_paths) (jm_getColumn_0 l_geographicMapCellPosition)) (jm_getRow_0 l_geographicMapCellPosition)) l_pathsList)))
        (cl-return-from jreturn l_pathsList)))))

    
(unless (fboundp 'jm_getEndGeographicMapCellPosition_1) (cl-defgeneric jm_getEndGeographicMapCellPosition_1 (this p1)))
(cl-defmethod jm_getEndGeographicMapCellPosition_1 ((this Waypoint) l_startGeographicMapCellPosition)
  (let (l_endGeographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_endGeographicMapCellPosition (jm_getRandom_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_endList)))
        (if (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition)
            (progn
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_endList)) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_endGeographicMapCellPosition (jm_get_1 (JR.lexicalField this 'f_endList) l_index))
                (if (not (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition))
                    (progn
                    (cl-return-from jbreak))))
                    (setf l_index (JR.i32 (- l_index 1))))))))
        (cl-return-from jreturn l_endGeographicMapCellPosition))))

    
(unless (fboundp 'jm_createPaths_1) (cl-defgeneric jm_createPaths_1 (this p1)))
(cl-defmethod jm_createPaths_1 ((this Waypoint) l_startGeographicMapCellPosition)
  (let (l_endGeographicMapCellPosition l_geographicMapCompositeInterface l_geographicMapInterface l_raceTrackGeographicMap l_raceTrackGeographicMapCellTypeFactory l_customMapGenerator l_customMapArray l_pathFindingInfo l_list)
    (cl-block jreturn
        (if (= (jm_size_0 (JR.lexicalField this 'f_endList)) 0)
            (progn
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))
        (setf l_endGeographicMapCellPosition (jm_getEndGeographicMapCellPosition_1 this l_startGeographicMapCellPosition))
        (if (null l_endGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))
        (if (eq l_startGeographicMapCellPosition l_endGeographicMapCellPosition)
            (progn
            (if (jm_shouldHandleStartSameAsEnd_0 (JR.lexicalField this 'f_ownerLayer))
                (progn
                (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "Start should not be End: " (JR.str (jm_size_0 (JR.lexicalField this 'f_endList))))))))))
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
        (setf l_list (jm_getInstanceNoCache_3 (PathGenerator.jm_getInstance_0) l_geographicMapInterface l_pathFindingInfo 2))
        (if (< (jm_size_0 l_list) 1)
            (progn
            (JR.throw (JR.newException "Exception" "Path may have been cleared by clearing caching"))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this Waypoint) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onBuildingEvent_1) (cl-defgeneric jm_onBuildingEvent_1 (this p1)))
(cl-defmethod jm_onBuildingEvent_1 ((this Waypoint) l_event)
  (let ()
    (cl-block jreturn
        (jm_clearPaths_0 this))))

    
(unless (fboundp 'jm_clearPaths_0) (cl-defgeneric jm_clearPaths_0 (this)))
(cl-defmethod jm_clearPaths_0 ((this Waypoint))
  (let (l_rowIndex l_columnIndex)
    (cl-block jreturn
        (progn
            (setf l_columnIndex (length (JR.lexicalField this 'f_paths)))
            (cl-block jbreak (while (>= (setf l_columnIndex (JR.i32 (- l_columnIndex 1))) 0)
                (cl-block jcontinue
            (progn
                (setf l_rowIndex (length (JR.lexicalField this 'f_paths)))
                (cl-block jbreak (while (>= (setf l_rowIndex (JR.i32 (- l_rowIndex 1))) 0)
                    (cl-block jcontinue
                (setf (aref (aref (JR.lexicalField this 'f_paths) l_columnIndex) l_rowIndex) (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))))))))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this Waypoint))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (jm_getConnectedWaypointList_0 this))
        (jm_releaseCachedPaths_0 this))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this Waypoint) l_unitLayer)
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
(JR.inheritStatics "Waypoint" "WaypointBase")
(JR.inheritStatics "Waypoint" "BuildingEventListenerInterface")


(JR.classPackage "Waypoint" "org.allbinary.game.layer.waypoint")

