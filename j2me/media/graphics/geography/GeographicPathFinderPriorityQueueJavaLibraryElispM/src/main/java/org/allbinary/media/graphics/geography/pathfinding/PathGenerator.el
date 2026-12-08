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

(defclass PathGenerator (JObject)
  ())

(JR.registerInterfaces (quote PathGenerator) (quote (PathGeneratorInterface )))

(defvar PathGenerator.jcell_SINGLETON :jnone)
(defun PathGenerator.jstatic_SINGLETON ()
  (when (eq PathGenerator.jcell_SINGLETON :jnone) (setq PathGenerator.jcell_SINGLETON nil) (setq PathGenerator.jcell_SINGLETON (PathGenerator.jnew_0)))
  PathGenerator.jcell_SINGLETON)
(defun PathGenerator.jset_SINGLETON (value) (setq PathGenerator.jcell_SINGLETON value))
(gv-define-simple-setter PathGenerator.jstatic_SINGLETON PathGenerator.jset_SINGLETON)

    
(defun PathGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathGenerator.jstatic_SINGLETON)))))

    
(defun PathGenerator.jnew_0 ()
  (let ((this (make-instance 'PathGenerator)))
    (PathGenerator.jinit_0 this)
    this))

(defun PathGenerator.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this PathGenerator) l_geographicMapInterface l_totalPaths)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getInstanceNoCache_3) (cl-defgeneric jm_getInstanceNoCache_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstanceNoCache_3 ((this PathGenerator) l_geographicMapInterface l_pathFindingInfo l_totalPaths)
  (let (l_geographicMapCellPositionBasicArrayList)
    (cl-block jreturn
        (setf l_geographicMapCellPositionBasicArrayList (jm_create_3 this l_geographicMapInterface l_pathFindingInfo l_totalPaths))
        (cl-return-from jreturn l_geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_createList_4) (cl-defgeneric jm_createList_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createList_4 ((this PathGenerator) l_geographicMapInterface l_geographicMapCellHistory l_pathFindingInfo l_totalPaths)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_create_3) (cl-defgeneric jm_create_3 (this p1 p2 p3)))
(cl-defmethod jm_create_3 ((this PathGenerator) l_geographicMapInterface l_pathFindingInfo l_totalPaths)
  (let (l_startPathFindingNodeList l_endPathFindingNodeList l_geographicPathFinderInterface l_geographicMapCellPositionBasicArrayList)
    (cl-block jreturn
        (setf l_startPathFindingNodeList (jm_getStartPathFindingNodeList_0 l_pathFindingInfo))
        (setf l_endPathFindingNodeList (jm_getEndPathFindingNodeList_0 l_pathFindingInfo))
        (setf l_geographicPathFinderInterface (jm_getPathFinder_0 l_pathFindingInfo))
        (setf l_geographicMapCellPositionBasicArrayList (jm_searchTotalPath_3 l_geographicPathFinderInterface l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths))
        (cl-return-from jreturn l_geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_createN_4) (cl-defgeneric jm_createN_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createN_4 ((this PathGenerator) l_geographicMapInterface l_pathFindingInfo l_totalPaths l_multipassState)
  (let (l_startPathFindingNodeList l_endPathFindingNodeList l_geographicPathFinderInterface l_geographicMapCellPositionBasicArrayList)
    (cl-block jreturn
        (setf l_startPathFindingNodeList (jm_getStartPathFindingNodeList_0 l_pathFindingInfo))
        (setf l_endPathFindingNodeList (jm_getEndPathFindingNodeList_0 l_pathFindingInfo))
        (setf l_geographicPathFinderInterface (jm_getPathFinder_0 l_pathFindingInfo))
        (setf l_geographicMapCellPositionBasicArrayList (jm_searchTotalPathN_4 l_geographicPathFinderInterface l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths l_multipassState))
        (cl-return-from jreturn l_geographicMapCellPositionBasicArrayList))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this PathGenerator) l_pathList l_geographicMapCellHistory)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "PathGenerator" "PathGeneratorInterface")


(JR.classPackage "PathGenerator" "org.allbinary.media.graphics.geography.pathfinding")

