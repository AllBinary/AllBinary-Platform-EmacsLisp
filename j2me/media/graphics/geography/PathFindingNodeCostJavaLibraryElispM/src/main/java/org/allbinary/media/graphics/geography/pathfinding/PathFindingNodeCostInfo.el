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

(defclass PathFindingNodeCostInfo (JObject)
  ((f_pathFindingNodeCostInfoData :initform nil)
   (f_costFromStartP :initform 0)
   (f_costToEndP :initform 0)
   (f_totalCostP :initform 0)))

(JR.registerInterfaces (quote PathFindingNodeCostInfo) (quote (Comparable )))

    
(defun PathFindingNodeCostInfo.jnew_2 (l_costFromStart l_costToGoal)
  (let ((this (make-instance 'PathFindingNodeCostInfo)))
    (PathFindingNodeCostInfo.jinit_2 this l_costFromStart l_costToGoal)
    this))

(defun PathFindingNodeCostInfo.jinit_2 (this l_costFromStart l_costToGoal)
    (setf (slot-value this 'f_pathFindingNodeCostInfoData) (PathFindingNodeCostInfoData.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_costFromStartP) l_costFromStart)
        (setf (JR.lexicalField this 'f_costToEndP) l_costToGoal)
        (jm_setCalculatedTotalCost_0 this)))
  this)

    
(unless (fboundp 'jm_setCostToEnd_1) (cl-defgeneric jm_setCostToEnd_1 (this p1)))
(cl-defmethod jm_setCostToEnd_1 ((this PathFindingNodeCostInfo) l_costToEnd)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_costToEndP) l_costToEnd))))

    
(unless (fboundp 'jm_setTotalCost_1) (cl-defgeneric jm_setTotalCost_1 (this p1)))
(cl-defmethod jm_setTotalCost_1 ((this PathFindingNodeCostInfo) l_totalCost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalCostP) l_totalCost))))

    
(unless (fboundp 'jm_setCalculatedTotalCost_0) (cl-defgeneric jm_setCalculatedTotalCost_0 (this)))
(cl-defmethod jm_setCalculatedTotalCost_0 ((this PathFindingNodeCostInfo))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalCostP) (JR.i64 (+ (JR.lexicalField this 'f_costFromStartP) (JR.lexicalField this 'f_costToEndP))))
        (if (> (JR.lexicalField this 'f_totalCostP) (JR.i64 (slot-value (JR.lexicalField this 'f_pathFindingNodeCostInfoData) 'f_MAX_NODE_COST)))
            (progn
            (JR.throw (JR.newException "Exception" "Max Cost Exceeded")))))))

    
(unless (fboundp 'jm_setCostFromStart_1) (cl-defgeneric jm_setCostFromStart_1 (this p1)))
(cl-defmethod jm_setCostFromStart_1 ((this PathFindingNodeCostInfo) l_cost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_costFromStartP) l_cost))))

    
(unless (fboundp 'jm_addCostFromStart_1) (cl-defgeneric jm_addCostFromStart_1 (this p1)))
(cl-defmethod jm_addCostFromStart_1 ((this PathFindingNodeCostInfo) l_cost)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_costFromStartP) (JR.i64 (+ (JR.lexicalField this 'f_costFromStartP) l_cost))))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this PathFindingNodeCostInfo) l_pathFindingNodeCostInfo)
  (let ()
    (cl-block jreturn
        (if (< (JR.lexicalField this 'f_totalCostP) (slot-value l_pathFindingNodeCostInfo 'f_totalCostP))
            (progn
            (cl-return-from jreturn (JR.i32 (- 1))))
            (if (> (JR.lexicalField this 'f_totalCostP) (slot-value l_pathFindingNodeCostInfo 'f_totalCostP))
            (progn
            (cl-return-from jreturn 1))))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PathFindingNodeCostInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.className this))
        (jm_append_1 l_stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 l_stringBuffer "CostFromStart: ")
        (jm_appendlong_1 l_stringBuffer (JR.lexicalField this 'f_costFromStartP))
        (jm_append_1 l_stringBuffer " CostToEnd: ")
        (jm_appendlong_1 l_stringBuffer (JR.lexicalField this 'f_costToEndP))
        (jm_append_1 l_stringBuffer " TotalCost: ")
        (jm_appendlong_1 l_stringBuffer (JR.lexicalField this 'f_totalCostP))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "PathFindingNodeCostInfo" "Comparable")


(JR.classPackage "PathFindingNodeCostInfo" "org.allbinary.media.graphics.geography.pathfinding")

