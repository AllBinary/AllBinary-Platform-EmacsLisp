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

(defclass TiledLayerFactory (JObject)
  ())

(defun TiledLayerFactory.jnew_0 ()
  (let ((this (make-instance 'TiledLayerFactory)))
    (TiledLayerFactory.jinit_0 this)
    this))

(defun TiledLayerFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this TiledLayerFactory) l_raceTrackData)
  (let (l_mapArray)
    (cl-block jreturn
        (setf l_mapArray (jm_getMapArray_0 l_raceTrackData))
        (cl-return-from jreturn (TiledLayer.jnew_5 (length (aref l_mapArray 0)) (length l_mapArray) (jm_getTileSetImage_0 l_raceTrackData) (jm_getCellWidth_0 l_raceTrackData) (jm_getCellHeight_0 l_raceTrackData))))))

    
(unless (fboundp 'jm_getMiniInstance_1) (cl-defgeneric jm_getMiniInstance_1 (this p1)))
(cl-defmethod jm_getMiniInstance_1 ((this TiledLayerFactory) l_raceTrackData)
  (let (l_mapArray)
    (cl-block jreturn
        (setf l_mapArray (jm_getMapArray_0 l_raceTrackData))
        (cl-return-from jreturn (TiledLayer.jnew_5 (length (aref l_mapArray 0)) (length l_mapArray) (jm_getMiniTileSetImage_0 l_raceTrackData) (jm_getMiniCellWidth_0 l_raceTrackData) (jm_getMiniCellHeight_0 l_raceTrackData))))))


(JR.classPackage "TiledLayerFactory" "org.allbinary.media.graphics.geography.map.racetrack")

