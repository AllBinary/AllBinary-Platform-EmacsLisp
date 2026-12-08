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
(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ((f_pathFindingInfo :initform nil)
   (f_pathFinder :initform nil)))

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setq PathFindingInfoFactory.jcell_instance nil) (setq PathFindingInfoFactory.jcell_instance (PathFindingInfoFactory.jnew_0)))
  PathFindingInfoFactory.jcell_instance)
(defun PathFindingInfoFactory.jset_instance (value) (setq PathFindingInfoFactory.jcell_instance value))
(gv-define-simple-setter PathFindingInfoFactory.jstatic_instance PathFindingInfoFactory.jset_instance)

(defvar PathFindingInfoFactory.jcell_MAX :jnone)
(defun PathFindingInfoFactory.jstatic_MAX ()
  (when (eq PathFindingInfoFactory.jcell_MAX :jnone) (setq PathFindingInfoFactory.jcell_MAX 0) (setq PathFindingInfoFactory.jcell_MAX 32768))
  PathFindingInfoFactory.jcell_MAX)
(defun PathFindingInfoFactory.jset_MAX (value) (setq PathFindingInfoFactory.jcell_MAX value))
(gv-define-simple-setter PathFindingInfoFactory.jstatic_MAX PathFindingInfoFactory.jset_MAX)

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jm_initMax_1 (l_max)
  (let ()
    (cl-block jreturn
        (setf (PathFindingInfoFactory.jstatic_MAX) l_max))))

    
(defun PathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_0 this)
    this))

(defun PathFindingInfoFactory.jinit_0 (this)
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingInfo) (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 (PathFindingInfoFactory.jstatic_MAX)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (setf (JR.lexicalField this 'f_pathFinder) (PathFinder.jnew_0))))
  this)

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (cl-defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(cl-defmethod jm_getInstancePathFindingInfo_2 ((this PathFindingInfoFactory) l_geographicMapInterface l_mapArray)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_pathFindingInfo)
    (cl-block jreturn
        (setf l_pathFindingInfo (PathFindingInfo.jnew_3 (jm_getPathFindingNodeCostInfoFactoryInterface_0 (JR.lexicalField this 'f_pathFindingInfo)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (jm_init_0 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (jm_init_3 this l_geographicMapInterface l_pathFindingInfo l_mapArray)
        (jm_init_1 (JR.lexicalField this 'f_pathFinder) l_geographicMapInterface)
        (jm_setPathFinder_1 l_pathFindingInfo (JR.lexicalField this 'f_pathFinder))
        (cl-return-from jreturn l_pathFindingInfo)))))

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this PathFindingInfoFactory) l_geographicMapInterface l_pathFindingInfo l_mapArray)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap))) (and l_pathFindingInfo (with-no-warnings (cl-next-method-p)) (cl-find-class 'PathFindingInfo) (not (JR.instanceOf l_pathFindingInfo 'PathFindingInfo)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasePathFindingInfoFactory) (function jm_init_3) this l_geographicMapInterface l_pathFindingInfo l_mapArray)
        (jm_buildPathFindingNodes_3 this l_geographicMapInterface l_pathFindingInfo l_mapArray)))))

    
(unless (fboundp 'jm_buildPathFindingNodesForCellPosition_4) (cl-defgeneric jm_buildPathFindingNodesForCellPosition_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_buildPathFindingNodesForCellPosition_4 ((this PathFindingInfoFactory) l_geographicMapInterface l_pathFindingInfo l_mapArray l_cellPosition)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_buildPathFindingNodes_3) (cl-defgeneric jm_buildPathFindingNodes_3 (this p1 p2 p3)))
(cl-defmethod jm_buildPathFindingNodes_3 ((this PathFindingInfoFactory) l_geographicMapInterface l_pathFindingInfo l_mapArray)
  (let (l_geographicMapCellPositionFactory l_allBinaryTiledLayer l_totalColumns l_totalRows l_row l_column)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_totalColumns (jm_getColumns_0 l_allBinaryTiledLayer))
        (setf l_totalRows (jm_getRows_0 l_allBinaryTiledLayer))
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_totalColumns)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_totalRows)
                    (cl-block jcontinue
                (jm_buildPathFindingNodesForCellPosition_4 this l_geographicMapInterface l_pathFindingInfo l_mapArray (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_row)))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1)))))))))
(JR.inheritStatics "PathFindingInfoFactory" "BasePathFindingInfoFactory")


(JR.classPackage "PathFindingInfoFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

