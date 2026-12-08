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

(defclass SimpleGeographicMapCellPositionFactory (JObject)
  ())

(JR.registerInterfaces (quote SimpleGeographicMapCellPositionFactory) (quote (GeographicMapCellPositionFactoryInterface )))

(defvar SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone)
(defun SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION ()
  (when (eq SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION :jnone) (setq SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION nil) (setq SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION (GeographicMapCellPosition.jnew_6 (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)))))
  SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION)
(defun SimpleGeographicMapCellPositionFactory.jset_NULL_GEOGRAPHIC_MAP_CELL_POSITION (value) (setq SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION value))
(gv-define-simple-setter SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION SimpleGeographicMapCellPositionFactory.jset_NULL_GEOGRAPHIC_MAP_CELL_POSITION)

(defun SimpleGeographicMapCellPositionFactory.jnew_0 ()
  (let ((this (make-instance 'SimpleGeographicMapCellPositionFactory)))
    (SimpleGeographicMapCellPositionFactory.jinit_0 this)
    this))

(defun SimpleGeographicMapCellPositionFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_7) (cl-defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_getInstance_7 ((this SimpleGeographicMapCellPositionFactory) l_geographicMapInterface l_i_column l_i_row l_columns l_rows l_width l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapCellPosition.jnew_6 l_i_column l_i_row l_columns l_rows l_width l_height)))))
(JR.inheritStatics "SimpleGeographicMapCellPositionFactory" "GeographicMapCellPositionFactoryInterface")


(JR.classPackage "SimpleGeographicMapCellPositionFactory" "org.allbinary.media.graphics.geography.map")

