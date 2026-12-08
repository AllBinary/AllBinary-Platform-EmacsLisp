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

(defclass RaceTrackStartPointUtil (JObject)
  ())

(defun RaceTrackStartPointUtil.jnew_0 ()
  (let ((this (make-instance 'RaceTrackStartPointUtil)))
    (RaceTrackStartPointUtil.jinit_0 this)
    this))

(defun RaceTrackStartPointUtil.jinit_0 (this)
  this)

    
(defun RaceTrackStartPointUtil.jm_get_3 (l_geographicMapInterface l_pathFindingInfo l_index)
  (let (l_list l_startPathFindingNode l_geographicMapCellPosition l_point)
    (cl-block jreturn
        (setf l_list (jm_getStartPathFindingNodeList_0 l_pathFindingInfo))
        (setf l_startPathFindingNode (jm_get_1 l_list l_index))
        (setf l_geographicMapCellPosition (slot-value l_startPathFindingNode 'f_geographicMapCellPosition))
        (setf l_point (jm_getPoint_0 l_geographicMapCellPosition))
        (cl-return-from jreturn (jm_createXY_2 (PointFactory.jm_getInstance_0) (jm_getX_0 l_point) (JR.i32 (+ (jm_getY_0 l_point) (jm_getHalfCellHeight_0 (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface)))))))))


(JR.classPackage "RaceTrackStartPointUtil" "org.allbinary.media.graphics.geography.map.racetrack")

