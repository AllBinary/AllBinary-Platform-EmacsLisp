;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NullRaceTrackGeographicMap (JObject)
  ())

(JR.registerInterfaces (quote NullRaceTrackGeographicMap) (quote (RaceTrackGeographicMapInterface )))

(defvar NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP :jnone)
(defun NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP ()
  (when (eq NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP :jnone) (setq NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP nil) (setq NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP (NullRaceTrackGeographicMap.jnew_0)))
  NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP)
(defun NullRaceTrackGeographicMap.jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP (value) (setq NullRaceTrackGeographicMap.jcell_NULL_RACE_TRACK_GEOGRAPHIC_MAP value))
(gv-define-simple-setter NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP NullRaceTrackGeographicMap.jset_NULL_RACE_TRACK_GEOGRAPHIC_MAP)

(defun NullRaceTrackGeographicMap.jnew_0 ()
  (let ((this (make-instance 'NullRaceTrackGeographicMap)))
    (NullRaceTrackGeographicMap.jinit_0 this)
    this))

(defun NullRaceTrackGeographicMap.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getAllBinaryTiledLayer_0) (cl-defgeneric jm_getAllBinaryTiledLayer_0 (this)))
(cl-defmethod jm_getAllBinaryTiledLayer_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellPositionsAt_3) (cl-defgeneric jm_getCellPositionsAt_3 (this p1 p2 p3)))
(cl-defmethod jm_getCellPositionsAt_3 ((this NullRaceTrackGeographicMap) l_layer l_currentCellPositionArray l_cellPositionArray)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellPositionAtXY_2) (cl-defgeneric jm_getCellPositionAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXY_2 ((this NullRaceTrackGeographicMap) l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellPositionAtXYNoThrow_2) (cl-defgeneric jm_getCellPositionAtXYNoThrow_2 (this p1 p2)))
(cl-defmethod jm_getCellPositionAtXYNoThrow_2 ((this NullRaceTrackGeographicMap) l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellTypeFromMapCellTypeInt_1) (cl-defgeneric jm_getCellTypeFromMapCellTypeInt_1 (this p1)))
(cl-defmethod jm_getCellTypeFromMapCellTypeInt_1 ((this NullRaceTrackGeographicMap) l_cellTypeId)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellTypeAtXY_2) (cl-defgeneric jm_getCellTypeAtXY_2 (this p1 p2)))
(cl-defmethod jm_getCellTypeAtXY_2 ((this NullRaceTrackGeographicMap) l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCellTypeAt_1) (cl-defgeneric jm_getCellTypeAt_1 (this p1)))
(cl-defmethod jm_getCellTypeAt_1 ((this NullRaceTrackGeographicMap) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactory_0) (cl-defgeneric jm_getGeographicMapCellPositionFactory_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactory_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionFactoryInterface_0) (cl-defgeneric jm_getGeographicMapCellPositionFactoryInterface_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionFactoryInterface_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getForegroundBasicColor_0) (cl-defgeneric jm_getForegroundBasicColor_0 (this)))
(cl-defmethod jm_getForegroundBasicColor_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getBackgroundBasicColor_0) (cl-defgeneric jm_getBackgroundBasicColor_0 (this)))
(cl-defmethod jm_getBackgroundBasicColor_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRaceTrackInfo_0) (cl-defgeneric jm_getRaceTrackInfo_0 (this)))
(cl-defmethod jm_getRaceTrackInfo_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setRaceTrackInfo_1) (cl-defgeneric jm_setRaceTrackInfo_1 (this p1)))
(cl-defmethod jm_setRaceTrackInfo_1 ((this NullRaceTrackGeographicMap) l_aRaceTrackInfo)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRaceTrackData_0) (cl-defgeneric jm_getRaceTrackData_0 (this)))
(cl-defmethod jm_getRaceTrackData_0 ((this NullRaceTrackGeographicMap))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setRaceTrackData_1) (cl-defgeneric jm_setRaceTrackData_1 (this p1)))
(cl-defmethod jm_setRaceTrackData_1 ((this NullRaceTrackGeographicMap) l_raceTrackData)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullRaceTrackGeographicMap" "RaceTrackGeographicMapInterface")


(JR.classPackage "NullRaceTrackGeographicMap" "org.allbinary.media.graphics.geography.map.racetrack")

