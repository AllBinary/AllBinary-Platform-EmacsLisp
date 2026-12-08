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

(defclass NormalRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setq NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC nil) (setq NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (NormalRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun NormalRaceTrackGeographicMapCellTypeFactory.jset_instanceC (value) (setq NormalRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))
(gv-define-simple-setter NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC NormalRaceTrackGeographicMapCellTypeFactory.jset_instanceC)

    
(defun NormalRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NormalRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun NormalRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'NormalRaceTrackGeographicMapCellTypeFactory)))
    (NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun NormalRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_EMPTY_CELL_TYPE) (slot-value (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0) 'f_EMPTY_CELL_TYPE))
        (setf (JR.lexicalField this 'f_EASY_CELL_TYPE) (JR.lexicalField this 'f_EMPTY_CELL_TYPE))
        (setf (JR.lexicalField this 'f_FINISH_LINE_ROAD_CELL_TYPE) (JR.lexicalField this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "NormalRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "NormalRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

