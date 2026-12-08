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

(defclass PathFinderGraphHackVisitor (BasePathFinderGraphVisitor)
  ((f_logUtil :initform nil)))

    
(defun PathFinderGraphHackVisitor.jnew_4 (l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ((this (make-instance 'PathFinderGraphHackVisitor)))
    (PathFinderGraphHackVisitor.jinit_4 this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
    this))

(defun PathFinderGraphHackVisitor.jinit_4 (this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasePathFinderGraphVisitor" 4 this l_geographicMapInterface l_edgeMinimum l_minPathWeight l_maxPathWeight)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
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
  (let (l_geographicMapCellPositionFactory l_tiledLayer l_startPathFindingNode l_geographicMapCellPosition l_column l_row l_nextRow l_geographicMapCellPositionNeighbor l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_startPathFindingNodeList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_startPathFindingNode (jm_get_1 l_startPathFindingNodeList l_index))
            (setf l_geographicMapCellPosition (slot-value l_startPathFindingNode 'f_geographicMapCellPosition))
            (setf l_column (jm_getColumn_0 l_geographicMapCellPosition))
            (setf l_row (jm_getRow_0 l_geographicMapCellPosition))
            (setf l_nextRow (JR.i32 (+ l_row 1)))
            (if (jm_isOnTileLayer_2 l_tiledLayer l_column l_nextRow)
                (progn
                (setf l_geographicMapCellPositionNeighbor (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_nextRow))
                (jm_removeEdge_2 l_graph l_geographicMapCellPosition l_geographicMapCellPositionNeighbor))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_fixEnd_2) (cl-defgeneric jm_fixEnd_2 (this p1 p2)))
(cl-defmethod jm_fixEnd_2 ((this PathFinderGraphHackVisitor) l_graph l_endPathFindingNodeList)
  (let (l_geographicMapCellPositionFactory l_tiledLayer l_endPathFindingNode l_geographicMapCellPosition l_column l_row l_nextRow l_geographicMapCellPositionNeighbor l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_endPathFindingNodeList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_endPathFindingNode (jm_get_1 l_endPathFindingNodeList l_index))
            (setf l_geographicMapCellPosition (slot-value l_endPathFindingNode 'f_geographicMapCellPosition))
            (jm_addVertex_1 l_graph l_geographicMapCellPosition)
            (setf l_column (jm_getColumn_0 l_geographicMapCellPosition))
            (setf l_row (jm_getRow_0 l_geographicMapCellPosition))
            (setf l_nextRow (JR.i32 (+ l_row 1)))
            (if (jm_isOnTileLayer_2 l_tiledLayer l_column l_nextRow)
                (progn
                (setf l_geographicMapCellPositionNeighbor (jm_getAt_2 l_geographicMapCellPositionFactory l_column l_nextRow))
                (jm_addEdge_2 l_graph l_geographicMapCellPosition l_geographicMapCellPositionNeighbor))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_fixOverPassEdges_1) (cl-defgeneric jm_fixOverPassEdges_1 (this p1)))
(cl-defmethod jm_fixOverPassEdges_1 ((this PathFinderGraphHackVisitor) l_graph)
  (let (l_geographicMapCellPositionFactory l_raceTrackGeographicMap l_CellPositionArray l_overPassGeographicMapCellPosition l_underPassGeographicMapCellPosition l_rightUnderPassGeographicMapCellPosition l_leftUnderPassGeographicMapCellPosition l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_raceTrackGeographicMap (JR.lexicalField this 'f_geographicMapInterface))
        (setf l_CellPositionArray (jm_getOverPassGeographicMapCellPositionArray_0 (jm_getRaceTrackData_0 l_raceTrackGeographicMap)))
        (progn
            (setf l_index (JR.i32 (- (length l_CellPositionArray) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_overPassGeographicMapCellPosition (aref l_CellPositionArray l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Fixing Over Pass: " (JR.str (jm_getColumn_0 l_overPassGeographicMapCellPosition))) ", ") (JR.str (jm_getRow_0 l_overPassGeographicMapCellPosition))) this "fixOverPassEdges")
            (setf l_underPassGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (jm_getColumn_0 l_overPassGeographicMapCellPosition) (jm_getRow_0 l_overPassGeographicMapCellPosition)))
            (setf l_rightUnderPassGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 l_overPassGeographicMapCellPosition) 1)) (jm_getRow_0 l_overPassGeographicMapCellPosition)))
            (setf l_leftUnderPassGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (- (jm_getColumn_0 l_overPassGeographicMapCellPosition) 1)) (jm_getRow_0 l_overPassGeographicMapCellPosition)))
            (jm_removeEdge_2 l_graph l_underPassGeographicMapCellPosition l_rightUnderPassGeographicMapCellPosition)
            (jm_removeEdge_2 l_graph l_underPassGeographicMapCellPosition l_leftUnderPassGeographicMapCellPosition)
            (jm_addVertex_1 l_graph l_overPassGeographicMapCellPosition)
            (jm_addEdge_2 l_graph l_overPassGeographicMapCellPosition l_rightUnderPassGeographicMapCellPosition)
            (jm_addEdge_2 l_graph l_overPassGeographicMapCellPosition l_leftUnderPassGeographicMapCellPosition))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_fixPath_3) (cl-defgeneric jm_fixPath_3 (this p1 p2 p3)))
(cl-defmethod jm_fixPath_3 ((this PathFinderGraphHackVisitor) l_startPathFindingNodeList l_endPathFindingNodeList l_pathList)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList))) (and l_pathList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_pathList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_endPathFindingNode l_startPathFindingNode l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 l_startPathFindingNodeList) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_endPathFindingNode (jm_get_1 l_endPathFindingNodeList l_index))
            (setf l_startPathFindingNode (jm_get_1 l_startPathFindingNodeList l_index))
            (if (jm_isSameCellPosition_2 (BasicGeographicMapUtil.jm_getInstance_0) (slot-value l_startPathFindingNode 'f_geographicMapCellPosition) (slot-value l_endPathFindingNode 'f_geographicMapCellPosition))
                (progn
                (if (jm_remove_1 l_pathList (slot-value l_endPathFindingNode 'f_geographicMapCellPosition))
                    (progn
                    (jm_remove_1 l_pathList (slot-value l_startPathFindingNode 'f_geographicMapCellPosition))
                    (jm_addAt_2 l_pathList 0 (slot-value l_startPathFindingNode 'f_geographicMapCellPosition)))))))
                (setf l_index (JR.i32 (- l_index 1))))))
        (jm_removeOverPassEdges_1 this l_pathList)))))

    
(unless (fboundp 'jm_removeOverPassEdges_1) (cl-defgeneric jm_removeOverPassEdges_1 (this p1)))
(cl-defmethod jm_removeOverPassEdges_1 ((this PathFinderGraphHackVisitor) l_pathList)
  (let (l_geographicMapCellPositionFactory l_raceTrackGeographicMap l_CellPositionArray l_overPassGeographicMapCellPosition l_underPassGeographicMapCellPosition l_indexOf l_index)
    (cl-block jreturn
        (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (JR.lexicalField this 'f_geographicMapInterface)))
        (setf l_raceTrackGeographicMap (JR.lexicalField this 'f_geographicMapInterface))
        (setf l_CellPositionArray (jm_getOverPassGeographicMapCellPositionArray_0 (jm_getRaceTrackData_0 l_raceTrackGeographicMap)))
        (progn
            (setf l_index (JR.i32 (- (length l_CellPositionArray) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_overPassGeographicMapCellPosition (aref l_CellPositionArray l_index))
            (setf l_underPassGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (jm_getColumn_0 l_overPassGeographicMapCellPosition) (jm_getRow_0 l_overPassGeographicMapCellPosition)))
            (setf l_indexOf (jm_indexOf_1 l_pathList l_overPassGeographicMapCellPosition))
            (if (/= l_indexOf (JR.i32 (- 1)))
                (progn
                (jm_set_2 l_pathList l_indexOf l_underPassGeographicMapCellPosition))))
                (setf l_index (JR.i32 (- l_index 1)))))))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this PathFinderGraphHackVisitor) l_graphPath)
  (if (or (and l_graphPath (with-no-warnings (cl-next-method-p)) (cl-find-class 'GraphPath) (not (JR.instanceOf l_graphPath 'GraphPath)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (and (and (> (jm_size_0 (jm_getEdgeList_0 l_graphPath)) (JR.lexicalField this 'f_edgeMinimum)) (< (jm_getWeight_0 l_graphPath) (JR.lexicalField this 'f_maxPathWeight))) (> (jm_getWeight_0 l_graphPath) (JR.lexicalField this 'f_minPathWeight)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil)))))))
(JR.inheritStatics "PathFinderGraphHackVisitor" "BasePathFinderGraphVisitor")


(JR.classPackage "PathFinderGraphHackVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

