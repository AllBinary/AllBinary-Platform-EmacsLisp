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

(defclass PathFindingInfoFactory (BasePathFindingInfoFactory)
  ((f_MAX_DIRECTIONS :initform 0)
   (f_pathFindingInfo :initform nil)
   (f_basicGeographicMapGraph :initform nil)
   (f_basicGeographicMapPathFinder :initform nil)
   (f_pathFinderGraphVisitorFactoryInterface :initform nil)))

(defvar PathFindingInfoFactory.jcell_instance :jnone)
(defun PathFindingInfoFactory.jstatic_instance ()
  (when (eq PathFindingInfoFactory.jcell_instance :jnone) (setq PathFindingInfoFactory.jcell_instance nil) (setq PathFindingInfoFactory.jcell_instance nil))
  PathFindingInfoFactory.jcell_instance)
(defun PathFindingInfoFactory.jset_instance (value) (setq PathFindingInfoFactory.jcell_instance value))
(gv-define-simple-setter PathFindingInfoFactory.jstatic_instance PathFindingInfoFactory.jset_instance)

    
(defun PathFindingInfoFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathFindingInfoFactory.jstatic_instance)))))

    
(defun PathFindingInfoFactory.jm_initMax_1 (l_max)
  (let ()
    (cl-block jreturn
        (setf (PathFindingInfoFactory.jstatic_instance) (PathFindingInfoFactory.jnew_2 (SimplePathFinderGraphVisitorFactory.jnew_3 1 1 (Integer.jstatic_MAX_VALUE)) l_max)))))

    
(defun PathFindingInfoFactory.jnew_2 (l_pathFinderGraphVisitorFactoryInterface l_max)
  (let ((this (make-instance 'PathFindingInfoFactory)))
    (PathFindingInfoFactory.jinit_2 this l_pathFinderGraphVisitorFactoryInterface l_max)
    this))

(defun PathFindingInfoFactory.jinit_2 (this l_pathFinderGraphVisitorFactoryInterface l_max)
  (JR.superInit "BasePathFindingInfoFactory" 0 this)
    (setf (slot-value this 'f_MAX_DIRECTIONS) 4)
    
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (PreLogUtil.jm_put_3 "Using Dynamic Path Finding" this (slot-value l_commonStrings 'f_GET_INSTANCE))
        (setf (JR.lexicalField this 'f_basicGeographicMapPathFinder) (BasicGeographicMapPathFinder.jnew_1 l_max))
        (setf (JR.lexicalField this 'f_pathFindingInfo) (PathFindingInfo.jnew_3 (PathFindingNodeCostInfoFactory.jnew_1 l_max) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (setf (JR.lexicalField this 'f_basicGeographicMapGraph) (BasicGeographicMapGraph.jnew_1 (jm_getPathFindingNodeCostInfoFactoryInterface_0 (JR.lexicalField this 'f_pathFindingInfo))))
        (setf (JR.lexicalField this 'f_pathFinderGraphVisitorFactoryInterface) l_pathFinderGraphVisitorFactoryInterface)))
  this)

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (cl-defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(cl-defmethod jm_getInstancePathFindingInfo_2 ((this PathFindingInfoFactory) l_geographicMapInterface l_mapArray)
  (if (or (and l_geographicMapInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicGeographicMap) (not (JR.instanceOf l_geographicMapInterface 'BasicGeographicMap)))) (cl-call-next-method)
  (let (l_pathFindingInfo)
    (cl-block jreturn
        (setf l_pathFindingInfo (PathFindingInfo.jnew_3 (jm_getPathFindingNodeCostInfoFactoryInterface_0 (JR.lexicalField this 'f_pathFindingInfo)) (BasicArrayListS.jnew_1 1) (BasicArrayListS.jnew_1 1)))
        (jm_init_0 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0))
        (jm_init_3 this l_geographicMapInterface l_pathFindingInfo l_mapArray)
        (jm_init_3 (JR.lexicalField this 'f_basicGeographicMapPathFinder) l_geographicMapInterface (JR.lexicalField this 'f_basicGeographicMapGraph) (jm_getInstance_1 (JR.lexicalField this 'f_pathFinderGraphVisitorFactoryInterface) l_geographicMapInterface))
        (jm_setPathFinder_1 l_pathFindingInfo (JR.lexicalField this 'f_basicGeographicMapPathFinder))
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
  (let (l_geographicMapCellPositionFactory l_cellTypeId l_geographicMapCellType l_raceTrackGeographicMapCellType l_allBinaryTiledLayer l_pathFindingNodeCostInfoFactoryInterface l_basicGeographicMapUtil l_row l_column l_goingToGeographicMapCellPosition l_costFromStart l_costToEnd l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_cellTypeId (aref (aref l_mapArray (jm_getRow_0 l_cellPosition)) (jm_getColumn_0 l_cellPosition)))
        (setf l_geographicMapCellType (jm_get_1 (GeographicMapCellTypeFactory.jm_getInstance_0) (jm_getCellTypeFromMapCellTypeInt_1 l_geographicMapInterface l_cellTypeId)))
        (setf l_raceTrackGeographicMapCellType l_geographicMapCellType)
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_pathFindingNodeCostInfoFactoryInterface (jm_getPathFindingNodeCostInfoFactoryInterface_0 l_pathFindingInfo))
        (setf l_basicGeographicMapUtil (BasicGeographicMapUtil.jm_getInstance_0))
        (setf l_row 0)
        (setf l_column 0)
        (setf l_goingToGeographicMapCellPosition nil)
        (setf l_costFromStart 0)
        (setf l_costToEnd 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_MAX_DIRECTIONS))
                (cl-block jcontinue
            (setf l_row (jm_getBorderingRow_2 l_basicGeographicMapUtil l_index l_cellPosition))
            (setf l_column (jm_getBorderingColumn_2 l_basicGeographicMapUtil l_index l_cellPosition))
            (if (and (and (and (< l_row (jm_getRows_0 l_allBinaryTiledLayer)) (< l_column (jm_getColumns_0 l_allBinaryTiledLayer))) (>= l_row 0)) (>= l_column 0))
                (progn
                (setf l_goingToGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_row))
                (setf l_costFromStart (jm_getTravelCost_0 l_raceTrackGeographicMapCellType))
                (setf l_costToEnd l_costFromStart)
                (jm_create_5 l_pathFindingNodeCostInfoFactoryInterface l_geographicMapInterface l_goingToGeographicMapCellPosition l_cellPosition l_costFromStart l_costToEnd))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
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

