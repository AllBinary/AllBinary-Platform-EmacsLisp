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

(defclass LayerPartialCellPositionsUtil (JObject)
  ())

(defvar LayerPartialCellPositionsUtil.jcell_instance :jnone)
(defun LayerPartialCellPositionsUtil.jstatic_instance ()
  (when (eq LayerPartialCellPositionsUtil.jcell_instance :jnone) (setq LayerPartialCellPositionsUtil.jcell_instance nil) (setq LayerPartialCellPositionsUtil.jcell_instance (LayerPartialCellPositionsUtil.jnew_0)))
  LayerPartialCellPositionsUtil.jcell_instance)
(defun LayerPartialCellPositionsUtil.jset_instance (value) (setq LayerPartialCellPositionsUtil.jcell_instance value))
(gv-define-simple-setter LayerPartialCellPositionsUtil.jstatic_instance LayerPartialCellPositionsUtil.jset_instance)

(defun LayerPartialCellPositionsUtil.jnew_0 ()
  (let ((this (make-instance 'LayerPartialCellPositionsUtil)))
    (LayerPartialCellPositionsUtil.jinit_0 this)
    this))

(defun LayerPartialCellPositionsUtil.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAll_3) (cl-defgeneric jm_getAll_3 (this p1 p2 p3)))
(cl-defmethod jm_getAll_3 ((this LayerPartialCellPositionsUtil) l_geographicMapInterface l_layerInterface l_reusableList)
  (let (l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition l_bottomLeftGeographicMapCellPosition l_bottomRightGeographicMapCellPosition)
    (cl-block jreturn
        (jm_clear_0 l_reusableList)
        (setf l_topLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (jm_getXP_0 l_layerInterface) (jm_getYP_0 l_layerInterface)))
        (setf l_topRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getWidth_0 l_layerInterface))) (jm_getYP_0 l_layerInterface)))
        (setf l_bottomLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (jm_getXP_0 l_layerInterface) (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHeight_0 l_layerInterface)))))
        (setf l_bottomRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getWidth_0 l_layerInterface))) (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHeight_0 l_layerInterface)))))
        (if (not (eq l_topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 l_reusableList l_topLeftGeographicMapCellPosition)))
        (if (and (not (eq l_topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_topRightGeographicMapCellPosition)))
        (if (and (not (eq l_bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 l_reusableList l_bottomLeftGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_bottomLeftGeographicMapCellPosition)))
        (if (and (not (eq l_bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 l_reusableList l_bottomRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_bottomRightGeographicMapCellPosition)))
        (cl-return-from jreturn l_reusableList))))

    
(unless (fboundp 'jm_getAllDXY_5) (cl-defgeneric jm_getAllDXY_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getAllDXY_5 ((this LayerPartialCellPositionsUtil) l_geographicMapInterface l_layerInterface l_dx l_dy l_reusableList)
  (let (l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition l_bottomLeftGeographicMapCellPosition l_bottomRightGeographicMapCellPosition)
    (cl-block jreturn
        (jm_clear_0 l_reusableList)
        (setf l_topLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (jm_getXP_0 l_layerInterface) l_dx)) (JR.i32 (+ (jm_getYP_0 l_layerInterface) l_dy))))
        (setf l_topRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getWidth_0 l_layerInterface))) l_dx)) (JR.i32 (+ (jm_getYP_0 l_layerInterface) l_dy))))
        (setf l_bottomLeftGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (jm_getXP_0 l_layerInterface) l_dx)) (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHeight_0 l_layerInterface))) l_dy))))
        (setf l_bottomRightGeographicMapCellPosition (jm_getCellPositionAtXYNoThrow_2 l_geographicMapInterface (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 l_layerInterface) (jm_getWidth_0 l_layerInterface))) l_dx)) (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 l_layerInterface) (jm_getHeight_0 l_layerInterface))) l_dy))))
        (if (not (eq l_topLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_add_1 l_reusableList l_topLeftGeographicMapCellPosition)))
        (if (and (not (eq l_topRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (eq l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_topRightGeographicMapCellPosition)))
        (if (and (not (eq l_bottomLeftGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 l_reusableList l_bottomLeftGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_bottomLeftGeographicMapCellPosition)))
        (if (and (not (eq l_bottomRightGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) (not (jm_contains_1 l_reusableList l_bottomRightGeographicMapCellPosition)))
            (progn
            (jm_add_1 l_reusableList l_bottomRightGeographicMapCellPosition)))
        (cl-return-from jreturn l_reusableList))))

    
(defun LayerPartialCellPositionsUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LayerPartialCellPositionsUtil.jstatic_instance)))))


(JR.classPackage "LayerPartialCellPositionsUtil" "org.allbinary.game.layer.geographic.map")

