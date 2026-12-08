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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(defclass PathFindingNodeCostInfoFactoryBaseInterface (JObject)
  ())

(defun PathFindingNodeCostInfoFactoryBaseInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryBaseInterface)))
    (PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryBaseInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_create_5) (cl-defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_create_5 ((this PathFindingNodeCostInfoFactoryBaseInterface) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (JR.throw (JR.newException "AbstractMethodError" "create")))

    
(unless (fboundp 'jm_getTotalCost_3) (cl-defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(cl-defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactoryBaseInterface) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (JR.throw (JR.newException "AbstractMethodError" "getTotalCost")))


(JR.classPackage "PathFindingNodeCostInfoFactoryBaseInterface" "org.allbinary.media.graphics.geography.pathfinding")

