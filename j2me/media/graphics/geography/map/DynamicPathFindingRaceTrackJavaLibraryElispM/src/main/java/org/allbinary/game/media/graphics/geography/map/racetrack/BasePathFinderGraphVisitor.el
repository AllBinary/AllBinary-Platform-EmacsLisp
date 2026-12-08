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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(defclass BasePathFinderGraphVisitor (PathFinderGraphVisitorBase)
  ((f_geographicMapInterface :initform nil)
   (f_edgeMinimum :initform 0)
   (f_minPathWeight :initform 0)
   (f_maxPathWeight :initform 0)))

    
(defun BasePathFinderGraphVisitor.jnew_4 (l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ((this (make-instance 'BasePathFinderGraphVisitor)))
    (BasePathFinderGraphVisitor.jinit_4 this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
    this))

(defun BasePathFinderGraphVisitor.jinit_4 (this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (JR.superInit "PathFinderGraphVisitorBase" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
        (setf (JR.lexicalField this 'f_edgeMinimum) l_edgeMinimum)
        (setf (JR.lexicalField this 'f_minPathWeight) l_minPathWeight)
        (setf (JR.lexicalField this 'f_maxPathWeight) l_maxPathWeight)))
  this)

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this BasePathFinderGraphVisitor) l_graph l_startPathFindingNodeList l_endPathFindingNodeList)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_fixPath_3) (cl-defgeneric jm_fixPath_3 (this p1 p2 p3)))
(cl-defmethod jm_fixPath_3 ((this BasePathFinderGraphVisitor) l_startPathFindingNodeList l_endPathFindingNodeList l_pathList)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList))) (and l_pathList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_startPathFindingNode l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_startPathFindingNodeList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_startPathFindingNode (jm_get_1 l_startPathFindingNodeList l_index))
            (jm_remove_1 l_pathList (slot-value l_startPathFindingNode 'f_geographicMapCellPosition))
            (jm_addAt_2 l_pathList 0 (slot-value l_startPathFindingNode 'f_geographicMapCellPosition)))
                (setf l_index (JR.i32 (- l_index 1))))))))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this BasePathFinderGraphVisitor) l_graphPath)
  (if (or (and l_graphPath (with-no-warnings (cl-next-method-p)) (cl-find-class 'GraphPath) (not (JR.instanceOf l_graphPath 'GraphPath)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (and (and (> (jm_size_0 (jm_getEdgeList_0 l_graphPath)) (JR.lexicalField this 'f_edgeMinimum)) (< (jm_getWeight_0 l_graphPath) (JR.i64 (JR.lexicalField this 'f_maxPathWeight)))) (> (jm_getWeight_0 l_graphPath) (JR.i64 (JR.lexicalField this 'f_minPathWeight))))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))

    
(unless (fboundp 'jm_getInvalidReason_1) (cl-defgeneric jm_getInvalidReason_1 (this p1)))
(cl-defmethod jm_getInvalidReason_1 ((this BasePathFinderGraphVisitor) l_graphPath)
  (if (or (and l_graphPath (with-no-warnings (cl-next-method-p)) (cl-find-class 'GraphPath) (not (JR.instanceOf l_graphPath 'GraphPath)))) (cl-call-next-method)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (< (jm_size_0 (jm_getEdgeList_0 l_graphPath)) (JR.lexicalField this 'f_edgeMinimum))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat "Ignoring Small: " (JR.str (jm_size_0 (jm_getEdgeList_0 l_graphPath)))))))
        (if (<= (jm_getWeight_0 l_graphPath) (JR.i64 (JR.lexicalField this 'f_minPathWeight)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat " Low Weighted Path: " (JR.str (jm_getWeight_0 l_graphPath))))))
        (if (>= (jm_getWeight_0 l_graphPath) (JR.i64 (JR.lexicalField this 'f_maxPathWeight)))
            (progn
            (jm_append_1 l_stringBuffer (JR.concat " To High Weighted Path: " (JR.str (jm_getWeight_0 l_graphPath))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer))))))
(JR.inheritStatics "BasePathFinderGraphVisitor" "PathFinderGraphVisitorBase")


(JR.classPackage "BasePathFinderGraphVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

