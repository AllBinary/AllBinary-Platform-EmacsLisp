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

(defclass AllBinaryJ2METiledLayer (AllBinaryTiledLayer)
  ((f_tiledLayerP :initform nil)
   (f_debugColor :initform 0)
   (f_font2 :initform nil)))

    
(defun AllBinaryJ2METiledLayer.jnew_4 (l_dataId l_tiledLayer l_mapTwoDArray l_debugColor)
  (let ((this (make-instance 'AllBinaryJ2METiledLayer)))
    (AllBinaryJ2METiledLayer.jinit_4 this l_dataId l_tiledLayer l_mapTwoDArray l_debugColor)
    this))

(defun AllBinaryJ2METiledLayer.jinit_4 (this l_dataId l_tiledLayer l_mapTwoDArray l_debugColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryTiledLayer" 5 this l_dataId (jm_getWidth_0 l_tiledLayer) (jm_getHeight_0 l_tiledLayer) (jm_getCellWidth_0 l_tiledLayer) (jm_getCellHeight_0 l_tiledLayer))
    
    
    (setf (slot-value this 'f_font2) (Font.jm_getFont_3 (Font.jstatic_FACE_SYSTEM) (Font.jstatic_STYLE_PLAIN) 4)) nil)
        (setf (JR.lexicalField this 'f_tiledLayerP) l_tiledLayer)
        (setf (JR.lexicalField this 'f_debugColor) l_debugColor)
        (jm_setCells_1 this l_mapTwoDArray)))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this AllBinaryJ2METiledLayer) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_tiledLayerP) l_graphics)))))

    
(unless (fboundp 'jm_paintDebug_1) (cl-defgeneric jm_paintDebug_1 (this p1)))
(cl-defmethod jm_paintDebug_1 ((this AllBinaryJ2METiledLayer) l_graphics)
  (let (l_font l_x l_y l_firstColumn l_firstRow l_totalColumns l_totalRows l_x0 l_tile l_tileHeight l_tileWidth l_commonSeps l_stringMaker l_columnIndex l_rowIndex)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (jm_setFont_1 l_graphics (JR.lexicalField this 'f_font2))
        (jm_setColor_1 l_graphics (JR.lexicalField this 'f_debugColor))
        (setf l_x (jm_getX_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_y (jm_getY_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_firstColumn 0)
        (setf l_firstRow 0)
        (setf l_totalColumns (jm_getColumns_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_totalRows (jm_getRows_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_x0 l_x)
        (setf l_tile 0)
        (setf l_tileHeight (jm_getCellHeight_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_tileWidth (jm_getCellWidth_0 (JR.lexicalField this 'f_tiledLayerP)))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringMaker (StringMaker.jnew_0))
        (progn
            (setf l_rowIndex l_firstRow)
            (cl-block jbreak (while (< l_rowIndex l_totalRows)
                (cl-block jcontinue
            (setf l_x l_x0)
            (progn
                (setf l_columnIndex l_firstColumn)
                (cl-block jbreak (while (< l_columnIndex l_totalColumns)
                    (cl-block jcontinue
                (setf l_tile (jm_getCell_2 (JR.lexicalField this 'f_tiledLayerP) l_columnIndex l_rowIndex))
                (if (< l_tile 0)
                    (progn
                    (setf l_tile (jm_getAnimatedTile_1 (JR.lexicalField this 'f_tiledLayerP) l_tile))))
                (if (= l_tile 0)
                    (progn
                    (cl-return-from jcontinue)))
                (setf l_tile (JR.i32 (- l_tile 1)))
                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                (jm_drawString_4 l_graphics (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 l_stringMaker l_columnIndex) (slot-value l_commonSeps 'f_COMMA)) l_rowIndex) (slot-value l_commonSeps 'f_COLON)) l_tile)) (JR.i32 (+ l_x 5)) (JR.i32 (+ l_y 10)) 0))
                    (setf l_columnIndex (JR.i32 (+ l_columnIndex 1)))
                    (setf l_x (JR.i32 (+ l_x l_tileWidth)))))))
                (setf l_rowIndex (JR.i32 (+ l_rowIndex 1)))
                (setf l_y (JR.i32 (+ l_y l_tileHeight))))))
        (jm_setFont_1 l_graphics l_font))))

    
(unless (fboundp 'jm_moveDXY_2) (cl-defgeneric jm_moveDXY_2 (this p1 p2)))
(cl-defmethod jm_moveDXY_2 ((this AllBinaryJ2METiledLayer) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (jm_move_2 (JR.lexicalField this 'f_tiledLayerP) l_dx l_dy)
        (JR.superCall (quote AllBinaryTiledLayer) (function jm_moveDXY_2) this (JR.i32 (- l_dx)) (JR.i32 (- l_dy))))))

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this AllBinaryJ2METiledLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_tiledLayerP) l_x l_y)
        (JR.superCall (quote AllBinaryTiledLayer) (function jm_setPosition_3) this (JR.i32 (- l_x)) (JR.i32 (- l_y)) l_z))))

    
(unless (fboundp 'jm_getTiledLayer_0) (cl-defgeneric jm_getTiledLayer_0 (this)))
(cl-defmethod jm_getTiledLayer_0 ((this AllBinaryJ2METiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tiledLayerP)))))

    
(unless (fboundp 'jm_getCellWidth_0) (cl-defgeneric jm_getCellWidth_0 (this)))
(cl-defmethod jm_getCellWidth_0 ((this AllBinaryJ2METiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCellWidth_0 (JR.lexicalField this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getCellHeight_0) (cl-defgeneric jm_getCellHeight_0 (this)))
(cl-defmethod jm_getCellHeight_0 ((this AllBinaryJ2METiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCellHeight_0 (JR.lexicalField this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getCell_2) (cl-defgeneric jm_getCell_2 (this p1 p2)))
(cl-defmethod jm_getCell_2 ((this AllBinaryJ2METiledLayer) l_col l_row)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getCell_2 (JR.lexicalField this 'f_tiledLayerP) l_col l_row)))))

    
(unless (fboundp 'jm_getColumns_0) (cl-defgeneric jm_getColumns_0 (this)))
(cl-defmethod jm_getColumns_0 ((this AllBinaryJ2METiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getColumns_0 (JR.lexicalField this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_getRows_0) (cl-defgeneric jm_getRows_0 (this)))
(cl-defmethod jm_getRows_0 ((this AllBinaryJ2METiledLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRows_0 (JR.lexicalField this 'f_tiledLayerP))))))

    
(unless (fboundp 'jm_setCell_3) (cl-defgeneric jm_setCell_3 (this p1 p2 p3)))
(cl-defmethod jm_setCell_3 ((this AllBinaryJ2METiledLayer) l_col l_row l_index)
  (let ()
    (cl-block jreturn
        (jm_setCell_3 (JR.lexicalField this 'f_tiledLayerP) l_col l_row l_index))))

    
(unless (fboundp 'jm_getAnimatedTile_1) (cl-defgeneric jm_getAnimatedTile_1 (this p1)))
(cl-defmethod jm_getAnimatedTile_1 ((this AllBinaryJ2METiledLayer) l_animationTileIndex)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAnimatedTile_1 (JR.lexicalField this 'f_tiledLayerP) l_animationTileIndex)))))
(JR.inheritStatics "AllBinaryJ2METiledLayer" "AllBinaryTiledLayer")


(JR.classPackage "AllBinaryJ2METiledLayer" "org.allbinary.game.layer")

