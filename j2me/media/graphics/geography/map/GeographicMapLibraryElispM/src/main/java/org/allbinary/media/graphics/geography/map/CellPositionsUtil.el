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
;;;; package org.allbinary.media.graphics.geography.map

(defclass CellPositionsUtil (JObject)
  ((f_reusableSingleThreadedSurroundingList :initform nil)
   (f_surroundArray :initform nil)))

(defvar CellPositionsUtil.jcell_instance :jnone)
(defun CellPositionsUtil.jstatic_instance ()
  (when (eq CellPositionsUtil.jcell_instance :jnone) (setq CellPositionsUtil.jcell_instance nil) (setq CellPositionsUtil.jcell_instance (CellPositionsUtil.jnew_0)))
  CellPositionsUtil.jcell_instance)
(defun CellPositionsUtil.jset_instance (value) (setq CellPositionsUtil.jcell_instance value))
(gv-define-simple-setter CellPositionsUtil.jstatic_instance CellPositionsUtil.jset_instance)

(defun CellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'CellPositionsUtil)))
    (CellPositionsUtil.jinit_0 this)
    this))

(defun CellPositionsUtil.jinit_0 (this)
    (setf (slot-value this 'f_reusableSingleThreadedSurroundingList) (BasicArrayListS.jnew_1 8))
    (setf (slot-value this 'f_surroundArray) (vector (vector (JR.i32 (- 1)) (JR.i32 (- 1))) (vector 0 (JR.i32 (- 1))) (vector 1 (JR.i32 (- 1))) (vector (JR.i32 (- 1)) 1) (vector 0 1) (vector 1 1) (vector 1 0) (vector (JR.i32 (- 1)) 0)))
  this)

    
(defun CellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CellPositionsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getAll_5) (cl-defgeneric jm_getAll_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getAll_5 ((this CellPositionsUtil) l_geographicMapInterface l_topRightGeographicMapCellPosition l_columns l_rows l_reusableList)
  (let (l_geographicMapCellPositionFactory l_lastColumn l_lastRow l_geographicMapCellPosition l_columnIndex l_rowIndex)
    (cl-block jreturn
        (jm_clear_0 l_reusableList)
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_lastColumn (JR.i32 (+ (jm_getColumn_0 l_topRightGeographicMapCellPosition) l_columns)))
        (setf l_lastRow (JR.i32 (+ (jm_getRow_0 l_topRightGeographicMapCellPosition) l_rows)))
        (if (or (and (> l_columns 1) (> l_lastColumn (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface)))) (and (> l_rows 1) (> l_lastRow (jm_getRows_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface)))))
            (progn
            (cl-return-from jreturn l_reusableList)))
        (progn
            (setf l_rowIndex 0)
            (cl-block jbreak (while (< l_rowIndex l_rows)
                (cl-block jcontinue
            (progn
                (setf l_columnIndex 0)
                (cl-block jbreak (while (< l_columnIndex l_columns)
                    (cl-block jcontinue
                (setf l_geographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 l_topRightGeographicMapCellPosition) l_columnIndex)) (JR.i32 (+ (jm_getRow_0 l_topRightGeographicMapCellPosition) l_rowIndex))))
                (jm_add_1 l_reusableList l_geographicMapCellPosition))
                    (setf l_columnIndex (JR.i32 (+ l_columnIndex 1)))))))
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1))))))
        (cl-return-from jreturn l_reusableList))))

    
(unless (fboundp 'jm_getAllSurrounding_3) (cl-defgeneric jm_getAllSurrounding_3 (this p1 p2 p3)))
(cl-defmethod jm_getAllSurrounding_3 ((this CellPositionsUtil) l_geographicMapInterface l_occupyList l_reusableList)
  (let (l_layerGeographicMapCellPosition l_surroundingGeographicMapCellPositionList l_geographicMapCellPosition l_index2 l_index)
    (cl-block jreturn
        (jm_clear_0 l_reusableList)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_occupyList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_layerGeographicMapCellPosition (jm_get_1 l_occupyList l_index))
            (setf l_surroundingGeographicMapCellPositionList (jm_getAllSurroundingAt_3 this l_geographicMapInterface l_layerGeographicMapCellPosition (JR.lexicalField this 'f_reusableSingleThreadedSurroundingList)))
            (progn
                (setf l_index2 (JR.i32 (- (jm_size_0 l_surroundingGeographicMapCellPositionList) 1)))
                (cl-block jbreak (while (>= l_index2 0)
                    (cl-block jcontinue
                (setf l_geographicMapCellPosition (jm_get_1 l_surroundingGeographicMapCellPositionList l_index2))
                (if (and (not (jm_contains_1 l_reusableList l_geographicMapCellPosition)) (not (jm_contains_1 l_occupyList l_geographicMapCellPosition)))
                    (progn
                    (jm_add_1 l_reusableList l_geographicMapCellPosition))))
                    (setf l_index2 (JR.i32 (- l_index2 1)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (cl-return-from jreturn l_reusableList))))

    
(unless (fboundp 'jm_getAllSurroundingAt_3) (cl-defgeneric jm_getAllSurroundingAt_3 (this p1 p2 p3)))
(cl-defmethod jm_getAllSurroundingAt_3 ((this CellPositionsUtil) l_geographicMapInterface l_layerGeographicMapCellPosition l_reusableSurroundingList)
  (let (l_geographicMapCellPositionFactory l_tiledLayer l_row l_column l_geographicMapCellPosition l_index)
    (cl-block jreturn
        (jm_clear_0 l_reusableSurroundingList)
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_row 0)
        (setf l_column 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index 8)
                (cl-block jcontinue
            (setf l_column (JR.i32 (+ (jm_getColumn_0 l_layerGeographicMapCellPosition) (aref (aref (JR.lexicalField this 'f_surroundArray) l_index) 0))))
            (setf l_row (JR.i32 (+ (jm_getRow_0 l_layerGeographicMapCellPosition) (aref (aref (JR.lexicalField this 'f_surroundArray) l_index) 1))))
            (if (jm_isOnTileLayer_2 l_tiledLayer l_column l_row)
                (progn
                (setf l_geographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_row))
                (jm_add_1 l_reusableSurroundingList l_geographicMapCellPosition))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_reusableSurroundingList))))


(JR.classPackage "CellPositionsUtil" "org.allbinary.media.graphics.geography.map")

