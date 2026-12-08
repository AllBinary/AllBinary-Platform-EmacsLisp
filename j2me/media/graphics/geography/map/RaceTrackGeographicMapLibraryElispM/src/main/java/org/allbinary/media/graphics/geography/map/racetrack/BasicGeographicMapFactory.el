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

(defclass BasicGeographicMapFactory (JObject)
  ())

(defun BasicGeographicMapFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGeographicMapFactory)))
    (BasicGeographicMapFactory.jinit_0 this)
    this))

(defun BasicGeographicMapFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_5) (cl-defgeneric jm_getInstance_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getInstance_5 ((this BasicGeographicMapFactory) l_raceTrackInfo l_raceTrackData l_tiledLayerFactoryInterface l_geographicMapCellPositionFactoryInterface l_geographicMapCellTypeFactory)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicGeographicMap.jnew_9 (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.i32 (+ (JR.i32 (+ (jm_intValue_0 (jm_getId_0 l_raceTrackInfo)) 100)) 1))) (jm_getName_0 l_raceTrackInfo) (jm_getCellTypeIdToGeographicMapCellTypeArray_0 l_raceTrackData) (jm_getMiniInstance_1 l_tiledLayerFactoryInterface l_raceTrackData) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR) l_geographicMapCellPositionFactoryInterface (GeographicMapCellPositionBaseFactory.jnew_0) l_geographicMapCellTypeFactory)))))


(JR.classPackage "BasicGeographicMapFactory" "org.allbinary.media.graphics.geography.map.racetrack")

