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

(defclass CloseLoopRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setq CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC nil) (setq CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jset_instanceC (value) (setq CloseLoopRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))
(gv-define-simple-setter CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC CloseLoopRaceTrackGeographicMapCellTypeFactory.jset_instanceC)

    
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CloseLoopRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'CloseLoopRaceTrackGeographicMapCellTypeFactory)))
    (CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_EMPTY_CELL_TYPE) (slot-value (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0) 'f_EMPTY_CELL_TYPE))
        (setf (JR.lexicalField this 'f_EASY_CELL_TYPE) (JR.lexicalField this 'f_EMPTY_CELL_TYPE))
        (setf (JR.lexicalField this 'f_FINISH_LINE_ROAD_CELL_TYPE) (JR.lexicalField this 'f_START_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "CloseLoopRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "CloseLoopRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

