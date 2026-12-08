;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack.drop

(defclass RaceTrackDropCellPositionGenerator (BaseDropCellPositionGenerator)
  ((f_list :initform nil)
   (f_timeDelayHelper :initform nil)
   (f_STRAIGHTAWAY :initform 0)
   (f_raceTrackGeographicMap :initform nil)
   (f_raceTrackGeographicMapCellTypeFactory :initform nil)
   (f_basicArrayListUtil :initform nil)))

    
(defun RaceTrackDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackDropCellPositionGenerator)))
    (RaceTrackDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "BaseDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_STRAIGHTAWAY) 4)
    (setf (slot-value this 'f_raceTrackGeographicMap) (NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP))
    (setf (slot-value this 'f_raceTrackGeographicMapCellTypeFactory) (GeographicMapCellTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 10000))))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this RaceTrackDropCellPositionGenerator))
  (let ()
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_isDropAllowedAt_1) (cl-defgeneric jm_isDropAllowedAt_1 (this p1)))
(cl-defmethod jm_isDropAllowedAt_1 ((this RaceTrackDropCellPositionGenerator) l_geographicMapCellPosition)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_raceTrackGeographicMapCellType l_raceTrackGeographicMapCellTypeFactory)
    (cl-block jreturn
        (setf l_raceTrackGeographicMapCellType (jm_getCellTypeAt_1 (JR.lexicalField this 'f_raceTrackGeographicMap) l_geographicMapCellPosition))
        (setf l_raceTrackGeographicMapCellTypeFactory (JR.lexicalField this 'f_raceTrackGeographicMapCellTypeFactory))
        (if (or (eq l_raceTrackGeographicMapCellType (slot-value l_raceTrackGeographicMapCellTypeFactory 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) (eq l_raceTrackGeographicMapCellType (slot-value l_raceTrackGeographicMapCellTypeFactory 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this RaceTrackDropCellPositionGenerator) l_allBinaryGameLayerManager l_geographicMapInterface)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager))) (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_baseRaceTrackGeographicMap l_roadGeographicMapCellHistory l_trackedList l_geographicMapCellPosition l_lastIndex l_total l_ahead l_index l_size)
    (cl-block jreturn
        (jm_init_0 this)
        (setf l_baseRaceTrackGeographicMap l_geographicMapInterface)
        (setf (JR.lexicalField this 'f_raceTrackGeographicMap) l_baseRaceTrackGeographicMap)
        (setf (JR.lexicalField this 'f_raceTrackGeographicMapCellTypeFactory) (jm_getGeographicMapCellTypeFactory_0 l_baseRaceTrackGeographicMap))
        (setf l_roadGeographicMapCellHistory (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (setf l_trackedList (jm_getTracked_0 l_roadGeographicMapCellHistory))
        (setf l_geographicMapCellPosition nil)
        (setf l_lastIndex (JR.i32 (- (jm_size_0 l_trackedList) 1)))
        (setf l_total 0)
        (setf l_ahead 0)
        (progn
            (setf l_index l_lastIndex)
            (cl-block jbreak (while (> l_index 0)
                (cl-block jcontinue
            (setf l_geographicMapCellPosition (jm_get_1 l_trackedList l_index))
            (setf l_total 0)
            (setf l_ahead l_index)
            (cl-block jbreak (while (jm_isDropAllowedAt_1 this (jm_get_1 l_trackedList l_ahead))
                    (cl-block jcontinue
                (setf l_total (JR.i32 (+ l_total 1)))
                (if (> l_total (JR.lexicalField this 'f_STRAIGHTAWAY))
                    (progn
                    (jm_add_1 (JR.lexicalField this 'f_list) l_geographicMapCellPosition)
                    (cl-return-from jbreak)))
                (setf l_ahead (JR.i32 (+ l_ahead 1)))
                (if (> l_ahead l_lastIndex)
                    (progn
                    (cl-return-from jbreak)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_list)))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_drop_2 this l_allBinaryGameLayerManager l_index))
                (setf l_index (JR.i32 (- l_index 1))))))))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this RaceTrackDropCellPositionGenerator) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (setf l_index (jm_getRandomIndex_1 (JR.lexicalField this 'f_basicArrayListUtil) (JR.lexicalField this 'f_list)))
            (jm_drop_2 this l_allBinaryLayerManager l_index)))))))

    
(unless (fboundp 'jm_drop_2) (cl-defgeneric jm_drop_2 (this p1 p2)))
(cl-defmethod jm_drop_2 ((this RaceTrackDropCellPositionGenerator) l_allBinaryLayerManager l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "RaceTrackDropCellPositionGenerator" "BaseDropCellPositionGenerator")


(JR.classPackage "RaceTrackDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

