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
  ((f_pathFindingNodeCostInfoAdjacencyList :initform nil)))

    
(defun PathFindingNodeCostInfoFactory.jnew_1 (l_max)
  (let ((this (make-instance 'PathFindingNodeCostInfoFactory)))
    (PathFindingNodeCostInfoFactory.jinit_1 this l_max)
    this))

(defun PathFindingNodeCostInfoFactory.jinit_1 (this l_max)
  (JR.superInit "PathFindingNodeCostInfoFactoryBase" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingNodeCostInfoAdjacencyList) (JR.newArray nil l_max l_max))))
  this)

    
(unless (fboundp 'jm_create_5) (cl-defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_create_5 ((this PathFindingNodeCostInfoFactory) l_geographicMapInterface l_goingToGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap))) (and l_goingToGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_goingToGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_getInstance_4 this l_goingToGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)))))

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this PathFindingNodeCostInfoFactory) l_goingToGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (let (l_pathFindingNodeCostInfo)
    (cl-block jreturn
        (setf l_pathFindingNodeCostInfo (jm_getInstance_2 this l_goingToGeographicMapCellPosition l_geographicMapCellPosition))
        (if (null l_pathFindingNodeCostInfo)
            (progn
            (setf l_pathFindingNodeCostInfo (PathFindingNodeCostInfo.jnew_2 l_costFromStart l_costToEnd))
            (jm_setCalculatedTotalCost_0 l_pathFindingNodeCostInfo)
            (setf (aref (aref (JR.lexicalField this 'f_pathFindingNodeCostInfoAdjacencyList) (jm_getId_0 l_geographicMapCellPosition)) (jm_getId_0 l_goingToGeographicMapCellPosition)) l_pathFindingNodeCostInfo))
            (progn
            (jm_setCostFromStart_1 l_pathFindingNodeCostInfo l_costFromStart)
            (jm_setCostToEnd_1 l_pathFindingNodeCostInfo l_costToEnd)
            (jm_setCalculatedTotalCost_0 l_pathFindingNodeCostInfo)))
        (cl-return-from jreturn l_pathFindingNodeCostInfo))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PathFindingNodeCostInfoFactory) l_goingToFromGeographicMapCellPosition l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (aref (JR.lexicalField this 'f_pathFindingNodeCostInfoAdjacencyList) (jm_getId_0 l_geographicMapCellPosition)) (jm_getId_0 l_goingToFromGeographicMapCellPosition))))))

    
(unless (fboundp 'jm_getTotalCost_3) (cl-defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(cl-defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactory) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap))) (and l_comingFromGeographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_comingFromGeographicMapCellPosition 'GeographicMapCellPosition))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (jm_getInstance_2 this l_comingFromGeographicMapCellPosition l_geographicMapCellPosition) 'f_totalCostP))))))
(JR.inheritStatics "PathFindingNodeCostInfoFactory" "PathFindingNodeCostInfoFactoryBase")


(JR.classPackage "PathFindingNodeCostInfoFactory" "org.allbinary.media.graphics.geography.pathfinding")

