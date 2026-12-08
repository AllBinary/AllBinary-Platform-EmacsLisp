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

(defclass PathFindingInfo (JObject)
  ((f_pathFinder :initform nil)
   (f_startPathFindingNodeList :initform nil)
   (f_endPathFindingNodeList :initform nil)
   (f_pathFindingNodeCostInfoFactoryInterface :initform nil)))

(JR.registerInterfaces (quote PathFindingInfo) (quote (PathFindingInfoInterface )))

(defvar PathFindingInfo.jcell_NULL_PATH_FINDING_INFO :jnone)
(defun PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO ()
  (when (eq PathFindingInfo.jcell_NULL_PATH_FINDING_INFO :jnone) (setq PathFindingInfo.jcell_NULL_PATH_FINDING_INFO nil) (setq PathFindingInfo.jcell_NULL_PATH_FINDING_INFO (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)) (jm_getImmutableInstance_0 (BasicArrayListUtil.jm_getInstance_0)))))
  PathFindingInfo.jcell_NULL_PATH_FINDING_INFO)
(defun PathFindingInfo.jset_NULL_PATH_FINDING_INFO (value) (setq PathFindingInfo.jcell_NULL_PATH_FINDING_INFO value))
(gv-define-simple-setter PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO PathFindingInfo.jset_NULL_PATH_FINDING_INFO)

    
(defun PathFindingInfo.jnew_3 (l_pathFindingNodeCostInfoFactoryInterface l_startPathFindingNodeList l_endPathFindingNodeList)
  (let ((this (make-instance 'PathFindingInfo)))
    (PathFindingInfo.jinit_3 this l_pathFindingNodeCostInfoFactoryInterface l_startPathFindingNodeList l_endPathFindingNodeList)
    this))

(defun PathFindingInfo.jinit_3 (this l_pathFindingNodeCostInfoFactoryInterface l_startPathFindingNodeList l_endPathFindingNodeList)
    (setf (slot-value this 'f_pathFinder) (GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingNodeCostInfoFactoryInterface) l_pathFindingNodeCostInfoFactoryInterface)
        (setf (JR.lexicalField this 'f_startPathFindingNodeList) l_startPathFindingNodeList)
        (setf (JR.lexicalField this 'f_endPathFindingNodeList) l_endPathFindingNodeList)))
  this)

    
(unless (fboundp 'jm_getStartPathFindingNodeList_0) (cl-defgeneric jm_getStartPathFindingNodeList_0 (this)))
(cl-defmethod jm_getStartPathFindingNodeList_0 ((this PathFindingInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startPathFindingNodeList)))))

    
(unless (fboundp 'jm_getEndPathFindingNodeList_0) (cl-defgeneric jm_getEndPathFindingNodeList_0 (this)))
(cl-defmethod jm_getEndPathFindingNodeList_0 ((this PathFindingInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_endPathFindingNodeList)))))

    
(unless (fboundp 'jm_getPathFinder_0) (cl-defgeneric jm_getPathFinder_0 (this)))
(cl-defmethod jm_getPathFinder_0 ((this PathFindingInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pathFinder)))))

    
(unless (fboundp 'jm_addStartPathFindingNode_1) (cl-defgeneric jm_addStartPathFindingNode_1 (this p1)))
(cl-defmethod jm_addStartPathFindingNode_1 ((this PathFindingInfo) l_startPathFindingNode)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_startPathFindingNodeList) l_startPathFindingNode))))

    
(unless (fboundp 'jm_addEndPathFindingNode_1) (cl-defgeneric jm_addEndPathFindingNode_1 (this p1)))
(cl-defmethod jm_addEndPathFindingNode_1 ((this PathFindingInfo) l_endPathFindingNode)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_endPathFindingNodeList) l_endPathFindingNode))))

    
(unless (fboundp 'jm_setPathFinder_1) (cl-defgeneric jm_setPathFinder_1 (this p1)))
(cl-defmethod jm_setPathFinder_1 ((this PathFindingInfo) l_pathFinder)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFinder) l_pathFinder))))

    
(unless (fboundp 'jm_getPathFindingNodeCostInfoFactoryInterface_0) (cl-defgeneric jm_getPathFindingNodeCostInfoFactoryInterface_0 (this)))
(cl-defmethod jm_getPathFindingNodeCostInfoFactoryInterface_0 ((this PathFindingInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pathFindingNodeCostInfoFactoryInterface)))))
(JR.inheritStatics "PathFindingInfo" "PathFindingInfoInterface")


(JR.classPackage "PathFindingInfo" "org.allbinary.media.graphics.geography.pathfinding")

