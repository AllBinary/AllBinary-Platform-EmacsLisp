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

;1.4.2
(defclass PathFinderGraphVisitorBase (JObject)
  ())

(defun PathFinderGraphVisitorBase.jnew_0 ()
  (let ((this (make-instance 'PathFinderGraphVisitorBase)))
    (PathFinderGraphVisitorBase.jinit_0 this)
    this))

(defun PathFinderGraphVisitorBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_3) (cl-defgeneric jm_visit_3 (this p1 p2 p3)))
(cl-defmethod jm_visit_3 ((this PathFinderGraphVisitorBase) l_graph l_startPathFindingNodeList l_endPathFindingNodeList)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_fixPath_3) (cl-defgeneric jm_fixPath_3 (this p1 p2 p3)))
(cl-defmethod jm_fixPath_3 ((this PathFinderGraphVisitorBase) l_startPathFindingNodeList l_endPathFindingNodeList l_pathList)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this PathFinderGraphVisitorBase) l_graphPath)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getInvalidReason_1) (cl-defgeneric jm_getInvalidReason_1 (this p1)))
(cl-defmethod jm_getInvalidReason_1 ((this PathFinderGraphVisitorBase) l_graphPath)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "PathFinderGraphVisitorBase" "org.allbinary.media.graphics.geography.pathfinding")

