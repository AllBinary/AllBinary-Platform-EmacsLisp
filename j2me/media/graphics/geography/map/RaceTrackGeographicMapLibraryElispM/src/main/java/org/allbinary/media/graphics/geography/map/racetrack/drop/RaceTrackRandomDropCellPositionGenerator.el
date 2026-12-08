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

(defclass RaceTrackRandomDropCellPositionGenerator (RaceTrackDropCellPositionGenerator)
  ((f_myRandomFactory :initform nil)
   (f_cellsPerRowOrColumn :initform 0)
   (f_totalCells :initform 0)
   (f_rowArray :initform nil)
   (f_columnArray :initform nil)
   (f_cellWidth :initform 0)
   (f_cellHeight :initform 0)))

(defvar RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON :jnone)
(defun RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON ()
  (when (eq RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON :jnone) (setq RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON nil) (setq RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON (RaceTrackRandomDropCellPositionGenerator.jnew_0)))
  RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON)
(defun RaceTrackRandomDropCellPositionGenerator.jset_SINGLETON (value) (setq RaceTrackRandomDropCellPositionGenerator.jcell_SINGLETON value))
(gv-define-simple-setter RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON RaceTrackRandomDropCellPositionGenerator.jset_SINGLETON)

    
(defun RaceTrackRandomDropCellPositionGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RaceTrackRandomDropCellPositionGenerator.jstatic_SINGLETON)))))

    
(defun RaceTrackRandomDropCellPositionGenerator.jnew_0 ()
  (let ((this (make-instance 'RaceTrackRandomDropCellPositionGenerator)))
    (RaceTrackRandomDropCellPositionGenerator.jinit_0 this)
    this))

(defun RaceTrackRandomDropCellPositionGenerator.jinit_0 (this)
  (JR.superInit "RaceTrackDropCellPositionGenerator" 0 this)
    (setf (slot-value this 'f_myRandomFactory) (MyRandomFactory.jm_getInstance_0))
    (setf (slot-value this 'f_cellsPerRowOrColumn) 3)
    (setf (slot-value this 'f_totalCells) (JR.i32 (* (JR.lexicalField this 'f_cellsPerRowOrColumn) (JR.lexicalField this 'f_cellsPerRowOrColumn))))
    (setf (slot-value this 'f_rowArray) (vector 0 1 2 0 1 2 0 1 2))
    (setf (slot-value this 'f_columnArray) (vector 0 0 0 1 1 1 2 2 2))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this RaceTrackRandomDropCellPositionGenerator) l_allBinaryGameLayerManager l_geographicMapInterface)
  (if (or (and l_allBinaryGameLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayerManager) (not (JR.instanceOf l_allBinaryGameLayerManager 'AllBinaryGameLayerManager))) (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_tiledLayer)
    (cl-block jreturn
        (JR.superCall (quote RaceTrackDropCellPositionGenerator) (function jm_update_2) this l_allBinaryGameLayerManager l_geographicMapInterface)
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf (JR.lexicalField this 'f_cellWidth) (JR.idiv (jm_getCellWidth_0 l_tiledLayer) (JR.lexicalField this 'f_cellsPerRowOrColumn)))
        (setf (JR.lexicalField this 'f_cellHeight) (JR.idiv (jm_getCellHeight_0 l_tiledLayer) (JR.lexicalField this 'f_cellsPerRowOrColumn)))))))

    
(unless (fboundp 'jm_drop_2) (cl-defgeneric jm_drop_2 (this p1 p2)))
(cl-defmethod jm_drop_2 ((this RaceTrackRandomDropCellPositionGenerator) l_allBinaryLayerManager l_index)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_point l_randomCell l_row l_column l_x l_y l_pickedUpLayerInterfaceFactory l_tiledLayer l_pickupLayer)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_get_1 (JR.lexicalField this 'f_list) l_index))
        (setf l_point (jm_getPoint_0 l_geographicMapCellPosition))
        (setf l_randomCell (jm_getAbsoluteNextInt_1 (JR.lexicalField this 'f_myRandomFactory) (JR.lexicalField this 'f_totalCells)))
        (setf l_row (aref (JR.lexicalField this 'f_rowArray) l_randomCell))
        (setf l_column (aref (JR.lexicalField this 'f_columnArray) l_randomCell))
        (setf l_x (JR.i32 (+ (jm_getX_0 l_point) (JR.i32 (* l_row (JR.lexicalField this 'f_cellWidth))))))
        (setf l_y (JR.i32 (+ (jm_getY_0 l_point) (JR.i32 (* l_column (JR.lexicalField this 'f_cellHeight))))))
        (setf l_pickedUpLayerInterfaceFactory (jm_getRandomInstance_0 (DropLayerFactory.jm_getInstance_0)))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_raceTrackGeographicMap)))
        (setf l_pickupLayer (jm_getInstanceXYZ_4 (PickupLayerCircularStaticPool.jm_getInstance_0) l_pickedUpLayerInterfaceFactory l_x l_y (JR.i32 (+ (jm_getZP_0 l_tiledLayer) 3))))
        (jm_setTiledLayer_1 l_pickupLayer l_tiledLayer)
        (jm_append_1 l_allBinaryLayerManager l_pickupLayer)))))
(JR.inheritStatics "RaceTrackRandomDropCellPositionGenerator" "RaceTrackDropCellPositionGenerator")


(JR.classPackage "RaceTrackRandomDropCellPositionGenerator" "org.allbinary.media.graphics.geography.map.racetrack.drop")

