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
;;;; package org.allbinary.game.layer.geographic.map

(defclass LayerCoveringCellPositionsUtil (JObject)
  ((f_cellPositionsUtil :initform nil)))

(defvar LayerCoveringCellPositionsUtil.jcell_instance :jnone)
(defun LayerCoveringCellPositionsUtil.jstatic_instance ()
  (when (eq LayerCoveringCellPositionsUtil.jcell_instance :jnone) (setq LayerCoveringCellPositionsUtil.jcell_instance nil) (setq LayerCoveringCellPositionsUtil.jcell_instance (LayerCoveringCellPositionsUtil.jnew_0)))
  LayerCoveringCellPositionsUtil.jcell_instance)
(defun LayerCoveringCellPositionsUtil.jset_instance (value) (setq LayerCoveringCellPositionsUtil.jcell_instance value))
(gv-define-simple-setter LayerCoveringCellPositionsUtil.jstatic_instance LayerCoveringCellPositionsUtil.jset_instance)

(defun LayerCoveringCellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'LayerCoveringCellPositionsUtil)))
    (LayerCoveringCellPositionsUtil.jinit_0 this)
    this))

(defun LayerCoveringCellPositionsUtil.jinit_0 (this)
    (setf (slot-value this 'f_cellPositionsUtil) (CellPositionsUtil.jm_getInstance_0))
  this)

    
(defun LayerCoveringCellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerCoveringCellPositionsUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getAllXY_5) (cl-defgeneric jm_getAllXY_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getAllXY_5 ((this LayerCoveringCellPositionsUtil) l_geographicMapInterface l_layerInterface l_x l_y l_reusableList)
  (let (l_topLeftGeographicMapCellPosition)
    (cl-block jreturn
        (setf l_topLeftGeographicMapCellPosition (jm_getCellPositionAtXY_2 l_geographicMapInterface l_x l_y))
        (cl-return-from jreturn (jm_getAll_4 this l_geographicMapInterface l_topLeftGeographicMapCellPosition l_layerInterface l_reusableList)))))

    
(unless (fboundp 'jm_getAll_4) (cl-defgeneric jm_getAll_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getAll_4 ((this LayerCoveringCellPositionsUtil) l_geographicMapInterface l_topLeftGeographicMapCellPosition l_layerInterface l_reusableList)
  (let (l_columns l_rows)
    (cl-block jreturn
        (jm_clear_0 l_reusableList)
        (setf l_columns (JR.idiv (jm_getWidth_0 l_layerInterface) (jm_getCellWidth_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))))
        (setf l_rows (JR.idiv (jm_getHeight_0 l_layerInterface) (jm_getCellHeight_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))))
        (if (= l_columns 0)
            (progn
            (setf l_columns 1)))
        (if (= l_rows 0)
            (progn
            (setf l_rows 1)))
        (cl-return-from jreturn (jm_getAll_5 (JR.lexicalField this 'f_cellPositionsUtil) l_geographicMapInterface l_topLeftGeographicMapCellPosition l_columns l_rows l_reusableList)))))


(JR.classPackage "LayerCoveringCellPositionsUtil" "org.allbinary.game.layer.geographic.map")

