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

(defclass BasicGeographicMap (SimpleGeographicMap)
  ((f_mathUtil :initform nil)
   (f_geographicMapCellPositionFactory :initform nil)
   (f_geographicMapCellPositionFactoryInterface :initform nil)
   (f_geographicMapCellTypeFactory :initform nil)))

(JR.registerInterfaces (quote BasicGeographicMap) (quote (GeographicMapInterface )))

(defvar BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone)
(defun BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY ()
  (when (eq BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY :jnone) (setq BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY nil) (setq BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (JR.newArray nil 0)))
  BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
(defun BasicGeographicMap.jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (value) (setq BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY value))
(gv-define-simple-setter BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY BasicGeographicMap.jset_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)

    
(defun BasicGeographicMap.jnew_9 (l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
  (let ((this (make-instance 'BasicGeographicMap)))
    (BasicGeographicMap.jinit_9 this l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
    this))

(defun BasicGeographicMap.jinit_9 (this l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor l_geographicMapCellPositionFactoryInterface l_geographicMapCellPositionBaseFactory l_geographicMapCellTypeFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SimpleGeographicMap" 6 this l_id l_name l_cellTypeIdToGeographicMapCellType l_tiledLayer l_foregroundBasicColor l_backgroundBasicColor)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    
    
     nil)
        (setf (JR.lexicalField this 'f_geographicMapCellPositionFactoryInterface) l_geographicMapCellPositionFactoryInterface)
        (setf (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getInstance_1 l_geographicMapCellPositionBaseFactory this))
        (setf (JR.lexicalField this 'f_geographicMapCellTypeFactory) l_geographicMapCellTypeFactory)))
  this)

    
(unless (fboundp 'jm_getCellPosition_2) (cl-defgeneric jm_getCellPosition_2 (this p1 p2)))
(cl-defmethod jm_getCellPosition_2 ((this BasicGeographicMap) l_direction l_oldGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (let ((jswitch l_direction))
            (cond
                ((or (equal jswitch 0))
                (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (JR.i32 (- (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) (jm_getRow_0 l_oldGeographicMapCellPosition))))
                ((or (equal jswitch 1))
                (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (JR.i32 (+ (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) (jm_getRow_0 l_oldGeographicMapCellPosition))))
                ((or (equal jswitch 2))
                (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 l_oldGeographicMapCellPosition) (JR.i32 (- (jm_getRow_0 l_oldGeographicMapCellPosition) 1)))))
                ((or (equal jswitch 3))
                (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 l_oldGeographicMapCellPosition) (JR.i32 (+ (jm_getRow_0 l_oldGeographicMapCellPosition) 1)))))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_getCellPositionNoThrow_2) (cl-defgeneric jm_getCellPositionNoThrow_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionNoThrow_2 ((this BasicGeographicMap) l_direction l_oldGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (let ((jswitch l_direction))
            (cond
                ((or (equal jswitch 0))
                (if (>= (JR.i32 (- (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) 0)
                    (progn
                    (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (JR.i32 (- (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) (jm_getRow_0 l_oldGeographicMapCellPosition))))
                    (progn
                    (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 1))
                (if (< (JR.i32 (+ (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 this)))
                    (progn
                    (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (JR.i32 (+ (jm_getColumn_0 l_oldGeographicMapCellPosition) 1)) (jm_getRow_0 l_oldGeographicMapCellPosition))))
                    (progn
                    (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 2))
                (if (>= (JR.i32 (- (jm_getRow_0 l_oldGeographicMapCellPosition) 1)) 0)
                    (progn
                    (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 l_oldGeographicMapCellPosition) (JR.i32 (- (jm_getRow_0 l_oldGeographicMapCellPosition) 1)))))
                    (progn
                    (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                ((or (equal jswitch 3))
                (if (< (JR.i32 (+ (jm_getRow_0 l_oldGeographicMapCellPosition) 1)) (jm_getRows_0 (jm_getAllBinaryTiledLayer_0 this)))
                    (progn
                    (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) (jm_getColumn_0 l_oldGeographicMapCellPosition) (JR.i32 (+ (jm_getRow_0 l_oldGeographicMapCellPosition) 1)))))
                    (progn
                    (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
                (t
                (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))))

    
(unless (fboundp 'jm_isOfFourDirections_2) (cl-defgeneric jm_isOfFourDirections_2 (this p1 p2)))
(cl-defmethod jm_isOfFourDirections_2 ((this BasicGeographicMap) l_oldGeographicMapCellPosition l_newGeographicMapCellPosition)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index 4)
                (cl-block jcontinue
            (if (eq l_newGeographicMapCellPosition (jm_getCellPositionNoThrow_2 this l_index l_oldGeographicMapCellPosition))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getCellPositionAtXY_2) (cl-defgeneric jm_getCellPositionAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXY_2 ((this BasicGeographicMap) l_x l_y)
  (let (l_allBinaryTiledLayer l_i_column l_i_row)
    (cl-block jreturn
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf l_i_column (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_x (jm_getCellHeight_0 l_allBinaryTiledLayer))))
        (setf l_i_row (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_y (jm_getCellWidth_0 l_allBinaryTiledLayer))))
        (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) l_i_column l_i_row)))))

    
(unless (fboundp 'jm_getCellPositionAtXYNoThrow_2) (cl-defgeneric jm_getCellPositionAtXYNoThrow_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXYNoThrow_2 ((this BasicGeographicMap) l_x l_y)
  (let (l_allBinaryTiledLayer l_i_column l_i_row)
    (cl-block jreturn
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf l_i_column (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_x (jm_getCellHeight_0 l_allBinaryTiledLayer))))
        (setf l_i_row (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_y (jm_getCellWidth_0 l_allBinaryTiledLayer))))
        (if (and (> (jm_getColumns_0 l_allBinaryTiledLayer) l_i_column) (> (jm_getRows_0 l_allBinaryTiledLayer) l_i_row))
            (progn
            (condition-case jcaught (progn
                (cl-return-from jreturn (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) l_i_column l_i_row))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))) (t (signal (car jcaught) (cdr jcaught)))))))
            (progn
            (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))))

    
(unless (fboundp 'jm_isOnMap_1) (cl-defgeneric jm_isOnMap_1 (this p1)))
(cl-defmethod jm_isOnMap_1 ((this BasicGeographicMap) l_geographicMapCellPosition)
  (let (l_allBinaryTiledLayer l_i_column l_i_row)
    (cl-block jreturn
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf l_i_column (jm_getColumn_0 l_geographicMapCellPosition))
        (setf l_i_row (jm_getRow_0 l_geographicMapCellPosition))
        (if (and (> (jm_getColumns_0 l_allBinaryTiledLayer) l_i_column) (> (jm_getRows_0 l_allBinaryTiledLayer) l_i_row))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getCellPositionAtNoThrow_5) (cl-defgeneric jm_getCellPositionAtNoThrow_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getCellPositionAtNoThrow_5 ((this BasicGeographicMap) l_x l_y l_x2 l_y2 l_geographicMapCellPositionList)
  (let (l_allBinaryTiledLayer l_i_columnMin l_i_rowMin l_i_columnMax l_i_rowMax l_rowIndex l_columnIndex)
    (cl-block jreturn
        (jm_clear_0 l_geographicMapCellPositionList)
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 this))
        (setf l_i_columnMin (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_x (jm_getCellHeight_0 l_allBinaryTiledLayer))))
        (setf l_i_rowMin (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_y (jm_getCellWidth_0 l_allBinaryTiledLayer))))
        (setf l_i_columnMax (JR.i32 (+ (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_x2 (jm_getCellHeight_0 l_allBinaryTiledLayer))) 1)))
        (setf l_i_rowMax (JR.i32 (+ (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.idiv l_y2 (jm_getCellWidth_0 l_allBinaryTiledLayer))) 1)))
        (progn
            (setf l_columnIndex l_i_columnMin)
            (cl-block jbreak (while (< l_columnIndex l_i_columnMax)
                (cl-block jcontinue
            (progn
                (setf l_rowIndex l_i_rowMin)
                (cl-block jbreak (while (< l_rowIndex l_i_rowMax)
                    (cl-block jcontinue
                (if (and (> (jm_getColumns_0 l_allBinaryTiledLayer) l_columnIndex) (> (jm_getRows_0 l_allBinaryTiledLayer) l_rowIndex))
                    (progn
                    (jm_add_1 l_geographicMapCellPositionList (jm_getAt_2 (JR.lexicalField this 'f_geographicMapCellPositionFactory) l_columnIndex l_rowIndex)))))
                    (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))))))
                (setf l_columnIndex (JR.i32 (+ l_columnIndex 1))))))
        (cl-return-from jreturn l_geographicMapCellPositionList))))

    
(unless (fboundp 'jm_getCellPositionsAt_3) (cl-defgeneric jm_getCellPositionsAt_3 (this p1 p2 p3)))
(cl-defmethod jm_getCellPositionsAt_3 ((this BasicGeographicMap) l_layer l_currentCellPositionArray l_cellPositionArray)
  (let (l_hasChanged l_size l_size2 l_xPortion l_yPortion l_x l_y l_index2 l_index)
    (cl-block jreturn
        (setf l_hasChanged nil)
        (setf l_size (length l_cellPositionArray))
        (setf l_size2 (length (aref l_cellPositionArray 0)))
        (setf l_xPortion (JR.idiv (jm_getXP_0 l_layer) (JR.i32 (- l_size 1))))
        (setf l_yPortion (JR.idiv (jm_getYP_0 l_layer) (JR.i32 (- l_size 1))))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (progn
                (setf l_index2 0)
                (cl-block jbreak (while (< l_index2 l_size2)
                    (cl-block jcontinue
                (setf l_x (JR.i32 (* l_xPortion l_index)))
                (setf l_y (JR.i32 (* l_yPortion l_index)))
                (setf (aref (aref l_cellPositionArray l_index) l_index2) (jm_getCellPositionAtXY_2 this l_x l_y))
                (if (not (eq (aref (aref l_currentCellPositionArray l_index) l_index2) (aref (aref l_cellPositionArray l_index) l_index2)))
                    (progn
                    (setf l_hasChanged t))))
                    (setf l_index2 (JR.i32 (+ l_index2 1)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_hasChanged))))

    
(unless (fboundp 'jm_getCellTypeAtXY_2) (cl-defgeneric jm_getCellTypeAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellTypeAtXY_2 ((this BasicGeographicMap) l_x l_y)
  (let (l_cellPosition)
    (cl-block jreturn
        (setf l_cellPosition (jm_getCellPositionAtXY_2 this l_x l_y))
        (cl-return-from jreturn (jm_getCellTypeAt_1 this l_cellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactory_0) (cl-defgeneric jm_getGeographicMapCellPositionFactory_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactory_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellPositionFactory)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactoryInterface_0) (cl-defgeneric jm_getGeographicMapCellPositionFactoryInterface_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactoryInterface_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellPositionFactoryInterface)))))

    
(unless (fboundp 'jm_getGeographicMapCellTypeFactory_0) (cl-defgeneric jm_getGeographicMapCellTypeFactory_0 (this)))
(cl-defmethod jm_getGeographicMapCellTypeFactory_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellTypeFactory)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getId_0) this)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getName_0) this)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote SimpleGeographicMap) (function jm_reset_0) this))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (cl-defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(cl-defmethod jm_getAllBinaryTiledLayer_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getAllBinaryTiledLayer_0) this)))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (cl-defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(cl-defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this BasicGeographicMap) l_cellTypeId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getCellTypeFromMapCellTypeInt_1) this l_cellTypeId)))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (cl-defgeneric jm_getCellTypeAt_1 (this p1)))
(cl-defmethod jm_getCellTypeAt_1 ((this BasicGeographicMap) l_cellPosition)
  (if (or (and l_cellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_cellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getCellTypeAt_1) this l_cellPosition))))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getForegroundBasicColor_0) this)))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this BasicGeographicMap))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote SimpleGeographicMap) (function jm_getBackgroundBasicColor_0) this)))))
(JR.inheritStatics "BasicGeographicMap" "SimpleGeographicMap")
(JR.inheritStatics "BasicGeographicMap" "GeographicMapInterface")


(JR.classPackage "BasicGeographicMap" "org.allbinary.media.graphics.geography.map")

