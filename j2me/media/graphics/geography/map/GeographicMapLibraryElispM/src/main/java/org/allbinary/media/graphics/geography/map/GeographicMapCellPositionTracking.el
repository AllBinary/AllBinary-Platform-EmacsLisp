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

(defclass GeographicMapCellPositionTracking (JObject)
  ((f_currentGeographicMapCellPosition :initform nil)
   (f_previousGeographicMapCellPosition :initform nil)
   (f_newGeographicMapCellPosition :initform nil)
   (f_currentCellType :initform nil)))

    
(defun GeographicMapCellPositionTracking.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionTracking)))
    (GeographicMapCellPositionTracking.jinit_0 this)
    this))

(defun GeographicMapCellPositionTracking.jinit_0 (this)
    (setf (slot-value this 'f_currentGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_newGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_currentCellType) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getCurrentOverCellType_1) (cl-defgeneric jm_getCurrentOverCellType_1 (this p1)))
(cl-defmethod jm_getCurrentOverCellType_1 ((this GeographicMapCellPositionTracking) l_geographicMap)
  (let (l_geographicMapCellPosition)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (JR.lexicalField this 'f_currentGeographicMapCellPosition))
        (if (not (eq l_geographicMapCellPosition (JR.lexicalField this 'f_previousGeographicMapCellPosition)))
            (progn
            (setf (JR.lexicalField this 'f_currentCellType) (jm_getCellTypeAt_1 l_geographicMap l_geographicMapCellPosition))))
        (cl-return-from jreturn (JR.lexicalField this 'f_currentCellType)))))

    
(unless (fboundp 'jm_updateStart_2) (cl-defgeneric jm_updateStart_2 (this p1 p2)))
(cl-defmethod jm_updateStart_2 ((this GeographicMapCellPositionTracking) l_gameCanvasInterface l_layer)
  (let (l_geographicMapCompositeInterface l_geographicMapInterface)
    (cl-block jreturn
        (if (not (eq l_gameCanvasInterface (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_geographicMapCompositeInterface (jm_getLayerManager_0 l_gameCanvasInterface))
            (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
            (setf (JR.lexicalField this 'f_newGeographicMapCellPosition) (jm_getCellPositionAtXY_2 l_geographicMapInterface (JR.i32 (+ (jm_getXP_0 l_layer) (jm_getHalfWidth_0 l_layer))) (JR.i32 (+ (jm_getYP_0 l_layer) (jm_getHalfHeight_0 l_layer)))))
            (if (not (eq (JR.lexicalField this 'f_newGeographicMapCellPosition) (JR.lexicalField this 'f_currentGeographicMapCellPosition)))
                (progn
                (setf (JR.lexicalField this 'f_currentGeographicMapCellPosition) (JR.lexicalField this 'f_newGeographicMapCellPosition))
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_updateEnd_0) (cl-defgeneric jm_updateEnd_0 (this)))
(cl-defmethod jm_updateEnd_0 ((this GeographicMapCellPositionTracking))
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_currentGeographicMapCellPosition) (JR.lexicalField this 'f_previousGeographicMapCellPosition)))
            (progn
            (setf (JR.lexicalField this 'f_previousGeographicMapCellPosition) (JR.lexicalField this 'f_currentGeographicMapCellPosition))
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getPreviousGeographicMapCellPosition_0) (cl-defgeneric jm_getPreviousGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getPreviousGeographicMapCellPosition_0 ((this GeographicMapCellPositionTracking))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_previousGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellPosition_0 ((this GeographicMapCellPositionTracking))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentGeographicMapCellPosition)))))


(JR.classPackage "GeographicMapCellPositionTracking" "org.allbinary.media.graphics.geography.map")

