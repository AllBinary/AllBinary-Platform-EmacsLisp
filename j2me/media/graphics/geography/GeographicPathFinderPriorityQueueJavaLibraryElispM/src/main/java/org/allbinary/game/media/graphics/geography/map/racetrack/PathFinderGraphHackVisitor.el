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

;1.4.2
(defclass PathFinderGraphHackVisitor (BasePathFinderGraphVisitor)
  ())

    
(defun PathFinderGraphHackVisitor.jnew_4 (l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ((this (make-instance 'PathFinderGraphHackVisitor)))
    (PathFinderGraphHackVisitor.jinit_4 this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
    this))

(defun PathFinderGraphHackVisitor.jinit_4 (this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasePathFinderGraphVisitor" 4 this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight) nil)))
  this)

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this PathFinderGraphHackVisitor) l_graph l_startPathFindingNodeList l_endPathFindingNodeList)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_fixStart_2 this l_graph l_startPathFindingNodeList)
        (jm_fixEnd_2 this l_graph l_endPathFindingNodeList)
        (jm_fixOverPassEdges_1 this l_graph)))))

    
(unless (fboundp 'jm_fixStart_2) (cl-defgeneric jm_fixStart_2 (this p1 p2)))
(cl-defmethod jm_fixStart_2 ((this PathFinderGraphHackVisitor) l_graph l_startPathFindingNodeList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fixEnd_2) (cl-defgeneric jm_fixEnd_2 (this p1 p2)))
(cl-defmethod jm_fixEnd_2 ((this PathFinderGraphHackVisitor) l_graph l_endPathFindingNodeList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fixOverPassEdges_1) (cl-defgeneric jm_fixOverPassEdges_1 (this p1)))
(cl-defmethod jm_fixOverPassEdges_1 ((this PathFinderGraphHackVisitor) l_graph)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fixPath_3) (cl-defgeneric jm_fixPath_3 (this p1 p2 p3)))
(cl-defmethod jm_fixPath_3 ((this PathFinderGraphHackVisitor) l_startPathFindingNodeList l_endPathFindingNodeList l_pathList)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList))) (and l_pathList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathList 'BasicArrayList)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_removeOverPassEdges_1) (cl-defgeneric jm_removeOverPassEdges_1 (this p1)))
(cl-defmethod jm_removeOverPassEdges_1 ((this PathFinderGraphHackVisitor) l_pathList)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this PathFinderGraphHackVisitor) l_graphPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "PathFinderGraphHackVisitor" "BasePathFinderGraphVisitor")


(JR.classPackage "PathFinderGraphHackVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

