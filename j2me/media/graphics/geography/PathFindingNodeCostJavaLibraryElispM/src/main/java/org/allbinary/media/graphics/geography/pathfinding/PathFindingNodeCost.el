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

(defclass PathFindingNodeCost (PathFindingNode)
  ((f_commonSeps :initform nil)
   (f_pathFindingNodeCostInfoP :initform nil)))

(JR.registerInterfaces (quote PathFindingNodeCost) (quote (Comparable )))

(defvar PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone)
(defun PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY ()
  (when (eq PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY :jnone) (setq PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY nil) (setq PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (JR.newArray nil 0 0)))
  PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)
(defun PathFindingNodeCost.jset_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (value) (setq PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY value))
(gv-define-simple-setter PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY PathFindingNodeCost.jset_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)

    
(defun PathFindingNodeCost.jnew_3 (l_parent l_geographicMapCellPosition l_pathFindingNodeCostInfo)
  (let ((this (make-instance 'PathFindingNodeCost)))
    (PathFindingNodeCost.jinit_3 this l_parent l_geographicMapCellPosition l_pathFindingNodeCostInfo)
    this))

(defun PathFindingNodeCost.jinit_3 (this l_parent l_geographicMapCellPosition l_pathFindingNodeCostInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PathFindingNode" 2 this l_parent l_geographicMapCellPosition)
    (setf (slot-value this 'f_commonSeps) (CommonSeps.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_pathFindingNodeCostInfoP) l_pathFindingNodeCostInfo)
        (if (null (JR.lexicalField this 'f_geographicMapCellPosition))
            (progn
            (JR.throw (JR.newException "Exception" "No GeographicMapCellPosition"))))
        (if (null (jm_getPathFindingNodeCostInfo_0 this))
            (progn
            (JR.throw (JR.newException "Exception" "No PathFindingNodeCostInfo"))))))
  this)

    
(unless (fboundp 'jm_getPathFindingNodeCostInfo_0) (cl-defgeneric jm_getPathFindingNodeCostInfo_0 (this)))
(cl-defmethod jm_getPathFindingNodeCostInfo_0 ((this PathFindingNodeCost))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pathFindingNodeCostInfoP)))))

    
(unless (fboundp 'jm_setPathFindingNodeCostInfo_1) (cl-defgeneric jm_setPathFindingNodeCostInfo_1 (this p1)))
(cl-defmethod jm_setPathFindingNodeCostInfo_1 ((this PathFindingNodeCost) l_pathFindingNodeCostInfo)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingNodeCostInfoP) l_pathFindingNodeCostInfo))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this PathFindingNodeCost) l_pathFindingNodeCost)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_compareTo_1 (JR.lexicalField this 'f_pathFindingNodeCostInfoP) (slot-value l_pathFindingNodeCost 'f_pathFindingNodeCostInfoP))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PathFindingNodeCost))
  (let (l_stringBuffer l_pathFindingNode)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getPathFindingNodeCostInfo_0 this)))
        (jm_append_1 l_stringBuffer " Path: ")
        (jm_append_1 l_stringBuffer (JR.toString (JR.lexicalField this 'f_geographicMapCellPosition)))
        (setf l_pathFindingNode (JR.lexicalField this 'f_parent))
        (cl-block jbreak (while (not (null l_pathFindingNode))
                (cl-block jcontinue
            (jm_append_1 l_stringBuffer (JR.toString (slot-value l_pathFindingNode 'f_geographicMapCellPosition)))
            (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonSeps) 'f_SPACE))
            (setf l_pathFindingNode (slot-value l_pathFindingNode 'f_parent)))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "PathFindingNodeCost" "PathFindingNode")
(JR.inheritStatics "PathFindingNodeCost" "Comparable")


(JR.classPackage "PathFindingNodeCost" "org.allbinary.media.graphics.geography.pathfinding")

