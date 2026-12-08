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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass RaceTrackGeographicMapCellTypeFactory (GeographicMapCellTypeFactory)
  ((f_EMPTY_CELL_TYPE :initform nil)
   (f_EASY_CELL_TYPE :initform nil)
   (f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_LEFT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_TOP_RIGHT_TURN_ROAD_CELL_TYPE :initform nil)
   (f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE :initform nil)
   (f_START_LINE_ROAD_CELL_TYPE :initform nil)
   (f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE :initform nil)
   (f_FINISH_LINE_ROAD_CELL_TYPE :initform nil)))

(defvar RaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq RaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setq RaceTrackGeographicMapCellTypeFactory.jcell_instanceC nil) (setq RaceTrackGeographicMapCellTypeFactory.jcell_instanceC (RaceTrackGeographicMapCellTypeFactory.jnew_0)))
  RaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun RaceTrackGeographicMapCellTypeFactory.jset_instanceC (value) (setq RaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))
(gv-define-simple-setter RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC RaceTrackGeographicMapCellTypeFactory.jset_instanceC)

    
(defun RaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun RaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapCellTypeFactory)))
    (RaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun RaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (JR.superInit "GeographicMapCellTypeFactory" 0 this)
    (setf (slot-value this 'f_EMPTY_CELL_TYPE) (GeographicMapCellType.jnew_2 0 (JR.i32 (- 1))))
    (setf (slot-value this 'f_EASY_CELL_TYPE) (JR.lexicalField this 'f_EMPTY_CELL_TYPE))
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_FINISH_LINE_ROAD_CELL_TYPE) (GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
  (let (l_raceTrackGeographicMapCellTypes)
    (cl-block jreturn
        (setf l_raceTrackGeographicMapCellTypes (RaceTrackGeographicMapCellTypes.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_TOP_LEFT_TURN_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_TOP_LEFT_TURN_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_TOP_RIGHT_TURN_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_TOP_RIGHT_TURN_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_START_LINE_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_START_LINE_ROAD_CELL_TYPE))
        (setf (JR.lexicalField this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE) (slot-value l_raceTrackGeographicMapCellTypes 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)

    
(unless (fboundp 'jm_getStartType_0) (cl-defgeneric jm_getStartType_0 (this)))
(cl-defmethod jm_getStartType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getType_0 (JR.lexicalField this 'f_START_LINE_ROAD_CELL_TYPE))))))

    
(unless (fboundp 'jm_getEndType_0) (cl-defgeneric jm_getEndType_0 (this)))
(cl-defmethod jm_getEndType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getType_0 (JR.lexicalField this 'f_FINISH_LINE_ROAD_CELL_TYPE))))))

    
(unless (fboundp 'jm_getEmptyType_0) (cl-defgeneric jm_getEmptyType_0 (this)))
(cl-defmethod jm_getEmptyType_0 ((this RaceTrackGeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getType_0 (JR.lexicalField this 'f_EMPTY_CELL_TYPE))))))

    
(unless (fboundp 'jm_isPath_1) (cl-defgeneric jm_isPath_1 (this p1)))
(cl-defmethod jm_isPath_1 ((this RaceTrackGeographicMapCellTypeFactory) l_cellType)
  (if (or (and l_cellType (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellType) (not (JR.instanceOf l_cellType 'GeographicMapCellType)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (and (not (eq l_cellType (JR.lexicalField this 'f_EMPTY_CELL_TYPE))) (not (eq l_cellType (JR.lexicalField this 'f_EASY_CELL_TYPE))))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))))
(JR.inheritStatics "RaceTrackGeographicMapCellTypeFactory" "GeographicMapCellTypeFactory")


(JR.classPackage "RaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

