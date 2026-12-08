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

(defclass RaceTrackAdjacentDropCellPositionGenerator (RaceTrackDropCellPositionGenerator)
  ((f_layerCoveringCellPositionsUtil :initform nil)
   (f_groupCommonFactory :initform nil)
   (f_surroundingCellPositions :initform nil)
   (f_hashtable :initform nil)
   (f_geographicMapDirectionUtil :initform nil)))

(defvar RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON :jnone)
(defun RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON ()
  (when (eq RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON :jnone) (setq RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON nil) (setq RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON (RaceTrackAdjacentDropCellPositionGenerator.jnew_0)))
  RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON)
(defun RaceTrackAdjacentDropCellPositionGenerator.jset_SINGLETON (value) (setq RaceTrackAdjacentDropCellPositionGenerator.jcell_SINGLETON value))
(gv-define-simple-setter RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON RaceTrackAdjacentDropCellPositionGenerator.jset_SINGLETON)

    
(defun RaceTrackAdjacentDropCellPositionGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RaceTrackAdjacentDropCellPositionGenerator.jstatic_SINGLETON)))))

    
(defun RaceTrackAdjacentDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackAdjacentDropCellPositionGenerator)))
    (RaceTrackAdjacentDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackAdjacentDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "RaceTrackDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_layerCoveringCellPositionsUtil) (LayerCoveringCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_groupCommonFactory) (GroupCommonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_surroundingCellPositions) (JR.newArray nil 4))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    (setf (slot-value this 'f_geographicMapDirectionUtil) (GeographicMapDirectionUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFirstNonRoadAdjacentCellPosition_2) (cl-defgeneric jm_getFirstNonRoadAdjacentCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getFirstNonRoadAdjacentCellPosition_2 ((this RaceTrackAdjacentDropCellPositionGenerator) l_column l_row)
  (let (l_nonRoadGeographicMapCellPosition l_geographicMapCellPositionFactory l_baseRaceTrackGeographicMap l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellPosition l_raceTrackGeographicMapCellType l_index)
    (cl-block jreturn
        (setf l_nonRoadGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_raceTrackGeographicMap)))
        (setf (aref (JR.lexicalField this 'f_surroundingCellPositions) 0) (jm_getAt_2 l_geographicMapCellPositionFactory l_column (JR.i32 (- l_row 1))))
        (setf (aref (JR.lexicalField this 'f_surroundingCellPositions) 1) (jm_getAt_2 l_geographicMapCellPositionFactory l_column (JR.i32 (+ l_row 1))))
        (setf (aref (JR.lexicalField this 'f_surroundingCellPositions) 2) (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (- l_column 1)) l_row))
        (setf (aref (JR.lexicalField this 'f_surroundingCellPositions) 3) (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (+ l_column 1)) l_row))
        (setf l_baseRaceTrackGeographicMap (JR.lexicalField this 'f_raceTrackGeographicMap))
        (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_baseRaceTrackGeographicMap))
        (setf l_geographicMapCellPosition nil)
        (setf l_raceTrackGeographicMapCellType nil)
        (progn
            (setf l_index (length (JR.lexicalField this 'f_surroundingCellPositions)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_geographicMapCellPosition (aref (JR.lexicalField this 'f_surroundingCellPositions) l_index))
            (setf l_raceTrackGeographicMapCellType (jm_getCellTypeAt_1 (JR.lexicalField this 'f_raceTrackGeographicMap) l_geographicMapCellPosition))
            (if (not (jm_isPath_1 l_raceTrackGeographicMapCellTypeFactory l_raceTrackGeographicMapCellType))
                (progn
                (setf l_nonRoadGeographicMapCellPosition l_geographicMapCellPosition)
                (cl-return-from jbreak)))))))
        (cl-return-from jreturn l_nonRoadGeographicMapCellPosition))))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this RaceTrackAdjacentDropCellPositionGenerator) l_allBinaryGameLayerManager l_geographicMapInterface)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager))) (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_put_2 (JR.lexicalField this 'f_hashtable) (AllBinaryGameLayerManager.jstatic_ID) l_allBinaryGameLayerManager)
        (JR.superCall (quote RaceTrackDropCellPositionGenerator) (function jm_update_2) this l_allBinaryGameLayerManager l_geographicMapInterface)))))

    
(unless (fboundp 'jm_drop_2) (cl-defgeneric jm_drop_2 (this p1 p2)))
(cl-defmethod jm_drop_2 ((this RaceTrackAdjacentDropCellPositionGenerator) l_allBinaryLayerManager l_index)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_randomGeographicMapCellPosition l_dropCellPositionHistory l_direction l_objectCanBeNull l_point l_x l_y l_z l_layerInterface l_baseRaceTrackGeographicMap l_list l_geographicMapCellType l_index2)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_get_1 (JR.lexicalField this 'f_list) l_index))
        (setf l_randomGeographicMapCellPosition (jm_getFirstNonRoadAdjacentCellPosition_2 this (jm_getColumn_0 l_geographicMapCellPosition) (jm_getRow_0 l_geographicMapCellPosition)))
        (if (null l_randomGeographicMapCellPosition)
            (progn
            (cl-return-from jreturn)))
        (setf l_dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (if (not (jm_isCellPositionWithDrop_1 l_dropCellPositionHistory l_geographicMapCellPosition))
            (progn
            (setf l_direction (jm_getDirectionFromCellPositionToAdjacentCellPosition_2 (JR.lexicalField this 'f_geographicMapDirectionUtil) l_randomGeographicMapCellPosition l_geographicMapCellPosition))
            (setf l_objectCanBeNull (jm_get_1 (JR.lexicalField this 'f_hashtable) (slot-value (JR.lexicalField this 'f_groupCommonFactory) 'f_ID)))
            (if (not (null l_objectCanBeNull))
                (progn
                nil)
                (progn
                (jm_put_2 (JR.lexicalField this 'f_hashtable) (slot-value (JR.lexicalField this 'f_groupCommonFactory) 'f_ID) (slot-value (BasicGroupFactory.jm_getInstance_0) 'f_NONE_ARRAY))))
            (jm_put_2 (JR.lexicalField this 'f_hashtable) (slot-value (DirectionFactory.jm_getInstance_0) 'f_NAME) l_direction)
            (setf l_point (jm_getPoint_0 l_randomGeographicMapCellPosition))
            (setf l_x (jm_getX_0 l_point))
            (setf l_y (jm_getY_0 l_point))
            (setf l_z (jm_getZ_0 l_point))
            (setf l_layerInterface (jm_getNextInstance_4 (jm_getRandomInstance_0 (RaceTrackAdjacentDropLayerFactory.jm_getInstance_0)) (JR.lexicalField this 'f_hashtable) l_x l_y l_z))
            (setf l_baseRaceTrackGeographicMap (JR.lexicalField this 'f_raceTrackGeographicMap))
            (setf l_list (jm_getAll_4 (JR.lexicalField this 'f_layerCoveringCellPositionsUtil) l_baseRaceTrackGeographicMap l_randomGeographicMapCellPosition l_layerInterface (BasicArrayListD.jnew_0)))
            (if (jm_anyCellPositionWithDrop_1 l_dropCellPositionHistory l_list)
                (progn
                (cl-return-from jreturn)))
            (setf l_geographicMapCellType nil)
            (progn
                (setf l_index2 (jm_size_0 l_list))
                (cl-block jbreak (while (>= (setf l_index2 (JR.i32 (- l_index2 1))) 0)
                    (cl-block jcontinue
                (setf l_geographicMapCellType (jm_getCellTypeAt_1 (JR.lexicalField this 'f_raceTrackGeographicMap) (jm_get_1 l_list l_index2)))
                (if (jm_isPath_1 (JR.lexicalField this 'f_raceTrackGeographicMapCellTypeFactory) l_geographicMapCellType)
                    (progn
                    (cl-return-from jreturn)))))))
            (jm_addAll_2 l_dropCellPositionHistory l_list l_layerInterface)
            (jm_append_1 l_allBinaryLayerManager l_layerInterface)))))))
(JR.inheritStatics "RaceTrackAdjacentDropCellPositionGenerator" "RaceTrackDropCellPositionGenerator")


(JR.classPackage "RaceTrackAdjacentDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

