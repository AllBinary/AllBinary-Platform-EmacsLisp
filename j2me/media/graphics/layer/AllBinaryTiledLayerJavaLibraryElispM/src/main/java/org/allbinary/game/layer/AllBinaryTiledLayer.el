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
;;;; package org.allbinary.game.layer

(defclass AllBinaryTiledLayer (Layer)
  ((f_cellWidth :initform 0)
   (f_cellHeight :initform 0)
   (f_halfWidth :initform 0)
   (f_halfHeight :initform 0)
   (f_halfCellWidth :initform 0)
   (f_halfCellHeight :initform 0)
   (f_dataId :initform nil)))

(JR.registerInterfaces (quote AllBinaryTiledLayer) (quote (NamedInterface PaintableInterface )))

    
(defun AllBinaryTiledLayer.jnew_5 (l_dataId l_width l_height l_cellWidth l_cellHeight)
  (let ((this (make-instance 'AllBinaryTiledLayer)))
    (AllBinaryTiledLayer.jinit_5 this l_dataId l_width l_height l_cellWidth l_cellHeight)
    this))

(defun AllBinaryTiledLayer.jinit_5 (this l_dataId l_width l_height l_cellWidth l_cellHeight)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Layer" 2 this 0 0)
    
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_dataId) l_dataId)
        (jm_setLayerWidth_1 this l_width)
        (jm_setLayerHeight_1 this l_height)
        (JR.superCall (quote Layer) (function jm_setPosition_3) this 0 0 0)
        (setf (JR.lexicalField this 'f_cellWidth) l_cellWidth)
        (setf (JR.lexicalField this 'f_cellHeight) l_cellHeight)
        (setf (JR.lexicalField this 'f_halfWidth) (ash (jm_getWidth_0 this) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_halfHeight) (ash (jm_getHeight_0 this) (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_halfCellWidth) (ash l_cellWidth (- (logand 1 31))))
        (setf (JR.lexicalField this 'f_halfCellHeight) (ash l_cellHeight (- (logand 1 31))))))
  this)

    
(unless (fboundp 'jm_setCells_1) (cl-defgeneric jm_setCells_1 (this p1)))
(cl-defmethod jm_setCells_1 ((this AllBinaryTiledLayer) l_mapTwoDArray)
  (let (l_stringBuffer l_rows l_columns l_row l_col)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Start: r: ")
        (jm_appendint_1 l_stringBuffer (length l_mapTwoDArray))
        (jm_append_1 l_stringBuffer " c: ")
        (jm_appendint_1 l_stringBuffer (length (aref l_mapTwoDArray 0)))
        (jm_append_1 l_stringBuffer " rows: ")
        (jm_appendint_1 l_stringBuffer (jm_getRows_0 this))
        (jm_append_1 l_stringBuffer " columns: ")
        (jm_appendint_1 l_stringBuffer (jm_getColumns_0 this))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "setCells")
        (setf l_rows (jm_getRows_0 this))
        (setf l_columns (jm_getColumns_0 this))
        (progn
            (setf l_col 0)
            (cl-block jbreak (while (< l_col l_columns)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_rows)
                    (cl-block jcontinue
                (jm_setCell_3 this l_col l_row (aref (aref l_mapTwoDArray l_row) l_col)))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_col (JR.i32 (+ l_col 1)))))))))

    
(unless (fboundp 'jm_updateCells_3) (cl-defgeneric jm_updateCells_3 (this p1 p2 p3)))
(cl-defmethod jm_updateCells_3 ((this AllBinaryTiledLayer) l_mapTwoDArray l_fromTileId l_toTileId)
  (let (l_rows l_columns l_row l_col)
    (cl-block jreturn
        (setf l_rows (jm_getRows_0 this))
        (setf l_columns (jm_getColumns_0 this))
        (progn
            (setf l_col 0)
            (cl-block jbreak (while (< l_col l_columns)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_rows)
                    (cl-block jcontinue
                (if (= l_fromTileId (aref (aref l_mapTwoDArray l_row) l_col))
                    (progn
                    (setf (aref (aref l_mapTwoDArray l_row) l_col) l_toTileId)
                    (jm_setCell_3 this l_col l_row (aref (aref l_mapTwoDArray l_row) l_col)))))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_col (JR.i32 (+ l_col 1)))))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AllBinaryTiledLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this AllBinaryTiledLayer) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (JR.lexicalField this 'f_x) (jm_getWidth_0 this)))))))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (JR.lexicalField this 'f_y) (jm_getHeight_0 this)))))))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (JR.i64 (+ (JR.lexicalField this 'f_z) (jm_getDepth_0 this))))))))

    
(unless (fboundp 'jm_getCellWidth_0) (cl-defgeneric jm_getCellWidth_0 (this)))
(cl-defmethod jm_getCellWidth_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellWidth)))))

    
(unless (fboundp 'jm_getCellHeight_0) (cl-defgeneric jm_getCellHeight_0 (this)))
(cl-defmethod jm_getCellHeight_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellHeight)))))

    
(unless (fboundp 'jm_getCell_2) (cl-defgeneric jm_getCell_2 (this p1 p2)))
(cl-defmethod jm_getCell_2 ((this AllBinaryTiledLayer) l_col l_row)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getColumns_0) (cl-defgeneric jm_getColumns_0 (this)))
(cl-defmethod jm_getColumns_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getRows_0) (cl-defgeneric jm_getRows_0 (this)))
(cl-defmethod jm_getRows_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_setCell_3) (cl-defgeneric jm_setCell_3 (this p1 p2 p3)))
(cl-defmethod jm_setCell_3 ((this AllBinaryTiledLayer) l_col l_row l_tileIndex)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getHalfWidth_0) (cl-defgeneric jm_getHalfWidth_0 (this)))
(cl-defmethod jm_getHalfWidth_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfWidth)))))

    
(unless (fboundp 'jm_getHalfHeight_0) (cl-defgeneric jm_getHalfHeight_0 (this)))
(cl-defmethod jm_getHalfHeight_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfHeight)))))

    
(unless (fboundp 'jm_getDataId_0) (cl-defgeneric jm_getDataId_0 (this)))
(cl-defmethod jm_getDataId_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_dataId)))))

    
(unless (fboundp 'jm_getHalfCellWidth_0) (cl-defgeneric jm_getHalfCellWidth_0 (this)))
(cl-defmethod jm_getHalfCellWidth_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfCellWidth)))))

    
(unless (fboundp 'jm_getHalfCellHeight_0) (cl-defgeneric jm_getHalfCellHeight_0 (this)))
(cl-defmethod jm_getHalfCellHeight_0 ((this AllBinaryTiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_halfCellHeight)))))

    
(unless (fboundp 'jm_isOnTileLayer_2) (cl-defgeneric jm_isOnTileLayer_2 (this p1 p2)))
(cl-defmethod jm_isOnTileLayer_2 ((this AllBinaryTiledLayer) l_column l_row)
  (let ()
    (cl-block jreturn
        (if (and (and (and (> (jm_getColumns_0 this) l_column) (> (jm_getRows_0 this) l_row)) (>= l_row 0)) (>= l_column 0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getAnimatedTile_1) (cl-defgeneric jm_getAnimatedTile_1 (this p1)))
(cl-defmethod jm_getAnimatedTile_1 ((this AllBinaryTiledLayer) l_animationTileIndex)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_animationTileIndex))))
(JR.inheritStatics "AllBinaryTiledLayer" "Layer")
(JR.inheritStatics "AllBinaryTiledLayer" "NamedInterface")
(JR.inheritStatics "AllBinaryTiledLayer" "PaintableInterface")


(JR.classPackage "AllBinaryTiledLayer" "org.allbinary.game.layer")

