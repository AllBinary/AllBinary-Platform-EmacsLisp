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

(defclass PathFindingNodeCostInfoFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote PathFindingNodeCostInfoFactoryInterface) (quote (PathFindingNodeCostInfoFactoryBaseInterface )))

(defun PathFindingNodeCostInfoFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryInterface)))
    (PathFindingNodeCostInfoFactoryInterface.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this PathFindingNodeCostInfoFactoryInterface) l_comingFromGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PathFindingNodeCostInfoFactoryInterface) l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getTotalCost_2) (cl-defgeneric jm_getTotalCost_2 (this p1 p2)))
(cl-defmethod jm_getTotalCost_2 ((this PathFindingNodeCostInfoFactoryInterface) l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getTotalCost")))
(JR.inheritStatics "PathFindingNodeCostInfoFactoryInterface" "PathFindingNodeCostInfoFactoryBaseInterface")


(JR.classPackage "PathFindingNodeCostInfoFactoryInterface" "org.allbinary.media.graphics.geography.pathfinding")

