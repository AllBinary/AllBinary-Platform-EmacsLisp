;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2006 AllBinary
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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass PathFindingNodeCostInfoFactory (PathFindingNodeCostInfoFactoryBase)
  ())

    
(defun PathFindingNodeCostInfoFactory.jnew_1 (l_max)
  (let ((this (make-instance 'PathFindingNodeCostInfoFactory)))
    (PathFindingNodeCostInfoFactory.jinit_1 this l_max)
    this))

(defun PathFindingNodeCostInfoFactory.jinit_1 (this l_max)
  (JR.superInit "PathFindingNodeCostInfoFactoryBase" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_5) (cl-defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_create_5 ((this PathFindingNodeCostInfoFactory) l_geographicMapInterface l_goingToGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap))) (and l_goingToGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_goingToGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_getTotalCost_3) (cl-defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(cl-defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactory) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap))) (and l_comingFromGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_comingFromGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_geographicMapCellType l_geographicMapCellType2 l_raceTrackGeographicMapCellType l_raceTrackGeographicMapCellType2)
    (cl-block jreturn
        (setf l_geographicMapCellType (jm_getCellTypeAt_1 l_geographicMapInterface l_comingFromGeographicMapCellPosition))
        (setf l_geographicMapCellType2 (jm_getCellTypeAt_1 l_geographicMapInterface l_geographicMapCellPosition))
        (setf l_raceTrackGeographicMapCellType l_geographicMapCellType)
        (setf l_raceTrackGeographicMapCellType2 l_geographicMapCellType2)
        (cl-return-from jreturn (JR.i64 (+ (JR.i64 (jm_getTravelCost_0 l_raceTrackGeographicMapCellType)) (JR.i64 (jm_getTravelCost_0 l_raceTrackGeographicMapCellType2)))))))))
(JR.inheritStatics "PathFindingNodeCostInfoFactory" "PathFindingNodeCostInfoFactoryBase")


(JR.classPackage "PathFindingNodeCostInfoFactory" "org.allbinary.media.graphics.geography.pathfinding")

