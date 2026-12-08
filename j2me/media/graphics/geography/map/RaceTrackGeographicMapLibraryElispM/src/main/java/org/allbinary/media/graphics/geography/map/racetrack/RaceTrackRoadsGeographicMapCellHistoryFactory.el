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

(defclass RaceTrackRoadsGeographicMapCellHistoryFactory (JObject)
  ())

(defvar RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory :jnone)
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory ()
  (when (eq RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory :jnone) (setq RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory nil) (setq RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory (GeographicMapCellHistory.jnew_0)))
  RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory)
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jset_geographicMapCellHistory (value) (setq RaceTrackRoadsGeographicMapCellHistoryFactory.jcell_geographicMapCellHistory value))
(gv-define-simple-setter RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory RaceTrackRoadsGeographicMapCellHistoryFactory.jset_geographicMapCellHistory)

    
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jnew_0 ()
  (let ((this (make-instance 'RaceTrackRoadsGeographicMapCellHistoryFactory)))
    (RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 this)
    this))

(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (RaceTrackRoadsGeographicMapCellHistoryFactory.jstatic_geographicMapCellHistory)))))


(JR.classPackage "RaceTrackRoadsGeographicMapCellHistoryFactory" "org.allbinary.media.graphics.geography.map.racetrack")

