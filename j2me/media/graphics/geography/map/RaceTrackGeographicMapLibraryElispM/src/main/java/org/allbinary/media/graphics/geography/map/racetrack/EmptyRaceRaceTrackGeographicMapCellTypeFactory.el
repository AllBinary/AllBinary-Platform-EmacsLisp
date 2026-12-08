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

(defclass EmptyRaceRaceTrackGeographicMapCellTypeFactory (RaceTrackGeographicMapCellTypeFactory)
  ())

(defvar EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone)
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC ()
  (when (eq EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC :jnone) (setq EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC nil) (setq EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0)))
  EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC)
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jset_instanceC (value) (setq EmptyRaceRaceTrackGeographicMapCellTypeFactory.jcell_instanceC value))
(gv-define-simple-setter EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC EmptyRaceRaceTrackGeographicMapCellTypeFactory.jset_instanceC)

    
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jstatic_instanceC)))))

    
(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'EmptyRaceRaceTrackGeographicMapCellTypeFactory)))
    (EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_0 (this)
  (JR.superInit "RaceTrackGeographicMapCellTypeFactory" 0 this)
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_EMPTY_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 (slot-value l_commonStrings 'f_EMPTY) 0 (slot-value (PathFindingNodeCostInfoData.jm_getInstance_0) 'f_MAX_NODE_COST) 1))
        (setf (JR.lexicalField this 'f_EASY_CELL_TYPE) (RaceTrackGeographicMapCellType.jnew_4 "Easy" 19 1 0))
        (setf (JR.lexicalField this 'f_FINISH_LINE_ROAD_CELL_TYPE) (JR.lexicalField this 'f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE))))
  this)
(JR.inheritStatics "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "RaceTrackGeographicMapCellTypeFactory")


(JR.classPackage "EmptyRaceRaceTrackGeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map.racetrack")

