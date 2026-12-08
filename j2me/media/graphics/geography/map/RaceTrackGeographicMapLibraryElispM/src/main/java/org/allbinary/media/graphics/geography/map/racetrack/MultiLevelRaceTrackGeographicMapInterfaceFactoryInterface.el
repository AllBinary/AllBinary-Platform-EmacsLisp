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

(defclass MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface) (quote (RaceTrackGeographicMapInterfaceFactoryInterface )))

(defun MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface)))
    (MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
    this))

(defun MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getFirstWaveWithTrack_1) (cl-defgeneric jm_getFirstWaveWithTrack_1 (this p1)))
(cl-defmethod jm_getFirstWaveWithTrack_1 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface) l_track)
  (JR.throw (JR.newException "AbstractMethodError" "getFirstWaveWithTrack")))

    
(unless (fboundp 'jm_getTotalTracks_0) (cl-defgeneric jm_getTotalTracks_0 (this)))
(cl-defmethod jm_getTotalTracks_0 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotalTracks")))

    
(unless (fboundp 'jm_getTotalLevels_0) (cl-defgeneric jm_getTotalLevels_0 (this)))
(cl-defmethod jm_getTotalLevels_0 ((this MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotalLevels")))
(JR.inheritStatics "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" "RaceTrackGeographicMapInterfaceFactoryInterface")


(JR.classPackage "MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

