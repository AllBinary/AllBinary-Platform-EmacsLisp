;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass PathFindingNodeCostInfoFactoryBase (JObject)
  ())

(JR.registerInterfaces (quote PathFindingNodeCostInfoFactoryBase) (quote (PathFindingNodeCostInfoFactoryBaseInterface )))

(defvar PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone)
(defun PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE ()
  (when (eq PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE :jnone) (setq PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE nil) (setq PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (PathFindingNodeCostInfoFactoryBase.jnew_0)))
  PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)
(defun PathFindingNodeCostInfoFactoryBase.jset_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (value) (setq PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE value))
(gv-define-simple-setter PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE PathFindingNodeCostInfoFactoryBase.jset_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)

(defun PathFindingNodeCostInfoFactoryBase.jnew_0 ()
  (let ((this (make-instance 'PathFindingNodeCostInfoFactoryBase)))
    (PathFindingNodeCostInfoFactoryBase.jinit_0 this)
    this))

(defun PathFindingNodeCostInfoFactoryBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_create_5) (cl-defgeneric jm_create_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_create_5 ((this PathFindingNodeCostInfoFactoryBase) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition l_costFromStart l_costToEnd)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getTotalCost_3) (cl-defgeneric jm_getTotalCost_3 (this p1 p2 p3)))
(cl-defmethod jm_getTotalCost_3 ((this PathFindingNodeCostInfoFactoryBase) l_geographicMapInterface l_comingFromGeographicMapCellPosition l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "PathFindingNodeCostInfoFactoryBase" "PathFindingNodeCostInfoFactoryBaseInterface")


(JR.classPackage "PathFindingNodeCostInfoFactoryBase" "org.allbinary.media.graphics.geography.pathfinding")

