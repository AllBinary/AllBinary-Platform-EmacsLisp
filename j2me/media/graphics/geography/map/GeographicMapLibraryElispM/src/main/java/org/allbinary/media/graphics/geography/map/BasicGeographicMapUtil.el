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

(defclass BasicGeographicMapUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar BasicGeographicMapUtil.jcell_instance :jnone)
(defun BasicGeographicMapUtil.jstatic_instance ()
  (when (eq BasicGeographicMapUtil.jcell_instance :jnone) (setq BasicGeographicMapUtil.jcell_instance nil) (setq BasicGeographicMapUtil.jcell_instance (BasicGeographicMapUtil.jnew_0)))
  BasicGeographicMapUtil.jcell_instance)
(defun BasicGeographicMapUtil.jset_instance (value) (setq BasicGeographicMapUtil.jcell_instance value))
(gv-define-simple-setter BasicGeographicMapUtil.jstatic_instance BasicGeographicMapUtil.jset_instance)

(defun BasicGeographicMapUtil.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapUtil)))
    (BasicGeographicMapUtil.jinit_0 this)
    this))

(defun BasicGeographicMapUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun BasicGeographicMapUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicGeographicMapUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getBorderingRow_2) (cl-defgeneric jm_getBorderingRow_2 (this p1 p2)))
(cl-defmethod jm_getBorderingRow_2 ((this BasicGeographicMapUtil) l_direction l_oldGeographicMapCellPosition)
  (let (l_LOCATION_CHANGE)
    (cl-block jreturn
        (setf l_LOCATION_CHANGE 1)
        (let ((jswitch l_direction))
            (cond
                ((or (equal jswitch 0))
                (cl-return-from jreturn (jm_getRow_0 l_oldGeographicMapCellPosition)))
                ((or (equal jswitch 1))
                (cl-return-from jreturn (jm_getRow_0 l_oldGeographicMapCellPosition)))
                ((or (equal jswitch 2))
                (cl-return-from jreturn (JR.i32 (+ (jm_getRow_0 l_oldGeographicMapCellPosition) l_LOCATION_CHANGE))))
                ((or (equal jswitch 3))
                (cl-return-from jreturn (JR.i32 (- (jm_getRow_0 l_oldGeographicMapCellPosition) l_LOCATION_CHANGE))))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_getBorderingColumn_2) (cl-defgeneric jm_getBorderingColumn_2 (this p1 p2)))
(cl-defmethod jm_getBorderingColumn_2 ((this BasicGeographicMapUtil) l_direction l_oldGeographicMapCellPosition)
  (let (l_LOCATION_CHANGE)
    (cl-block jreturn
        (setf l_LOCATION_CHANGE 1)
        (let ((jswitch l_direction))
            (cond
                ((or (equal jswitch 0))
                (cl-return-from jreturn (JR.i32 (- (jm_getColumn_0 l_oldGeographicMapCellPosition) l_LOCATION_CHANGE))))
                ((or (equal jswitch 1))
                (cl-return-from jreturn (JR.i32 (+ (jm_getColumn_0 l_oldGeographicMapCellPosition) l_LOCATION_CHANGE))))
                ((or (equal jswitch 2))
                (cl-return-from jreturn (jm_getColumn_0 l_oldGeographicMapCellPosition)))
                ((or (equal jswitch 3))
                (cl-return-from jreturn (jm_getColumn_0 l_oldGeographicMapCellPosition)))
                (t
                (JR.throw (JR.newException "Exception" "Only Four Directions"))))))))

    
(unless (fboundp 'jm_isSameCellPosition_2) (cl-defgeneric jm_isSameCellPosition_2 (this p1 p2)))
(cl-defmethod jm_isSameCellPosition_2 ((this BasicGeographicMapUtil) l_fromGeographicMapCellPosition l_toGeographicMapCellPosition)
  (let (l_fromColumn l_fromRow l_goColumn l_goRow)
    (cl-block jreturn
        (setf l_fromColumn (jm_getColumn_0 l_fromGeographicMapCellPosition))
        (setf l_fromRow (jm_getRow_0 l_fromGeographicMapCellPosition))
        (setf l_goColumn (jm_getColumn_0 l_toGeographicMapCellPosition))
        (setf l_goRow (jm_getRow_0 l_toGeographicMapCellPosition))
        (if (and (= l_fromColumn l_goColumn) (= l_fromRow l_goRow))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_createAllBinaryTiledLayerArray_1) (cl-defgeneric jm_createAllBinaryTiledLayerArray_1 (this p1)))
(cl-defmethod jm_createAllBinaryTiledLayerArray_1 ((this BasicGeographicMapUtil) l_geographicMapInterfaceArray)
  (let (l_tiledLayerArray)
    (cl-block jreturn
        (setf l_tiledLayerArray (JR.newArray nil (length l_geographicMapInterfaceArray)))
        (cl-return-from jreturn (jm_getAllBinaryTiledLayerArray_3 this l_geographicMapInterfaceArray l_tiledLayerArray 0)))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayerArray_3) (cl-defgeneric jm_getAllBinaryTiledLayerArray_3 (this p1 p2 p3)))
(cl-defmethod jm_getAllBinaryTiledLayerArray_3 ((this BasicGeographicMapUtil) l_geographicMapInterfaceArray l_tiledLayerArray l_startIndex)
  (let (l_geographicMapInterface l_size l_count l_index)
    (cl-block jreturn
        (setf l_geographicMapInterface nil)
        (setf l_size (length l_geographicMapInterfaceArray))
        (setf l_count 0)
        (progn
            (setf l_index (JR.i32 (+ l_size l_startIndex)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) l_startIndex)
                (cl-block jcontinue
            (setf l_geographicMapInterface (aref l_geographicMapInterfaceArray l_index))
            (setf (aref l_tiledLayerArray (prog1 l_count (setf l_count (JR.i32 (+ l_count 1))))) (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))))))
        (cl-return-from jreturn l_tiledLayerArray))))

    
(unless (fboundp 'jm_move_3) (cl-defgeneric jm_move_3 (this p1 p2 p3)))
(cl-defmethod jm_move_3 ((this BasicGeographicMapUtil) l_geographicMapInterfaceArray l_dx l_dy)
  (let (l_geographicMapInterface l_size l_index)
    (cl-block jreturn
        (setf l_geographicMapInterface nil)
        (setf l_size (length l_geographicMapInterfaceArray))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_geographicMapInterface (aref l_geographicMapInterfaceArray l_index))
            (jm_moveDXY_2 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface) l_dx l_dy))))))))

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this BasicGeographicMapUtil) l_geographicMapInterfaceArray l_x l_y)
  (let (l_geographicMapInterface l_size l_index)
    (cl-block jreturn
        (setf l_geographicMapInterface nil)
        (setf l_size (length l_geographicMapInterfaceArray))
        (progn
            (setf l_index l_size)
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_geographicMapInterface (aref l_geographicMapInterfaceArray l_index))
            (jm_setPosition_3 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface) l_x l_y (jm_getZP_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))))))))))


(JR.classPackage "BasicGeographicMapUtil" "org.allbinary.media.graphics.geography.map")

