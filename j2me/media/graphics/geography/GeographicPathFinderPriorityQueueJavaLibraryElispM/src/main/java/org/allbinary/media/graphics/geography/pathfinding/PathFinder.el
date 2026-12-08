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

(defclass PathFinder (GeographicPathFinderBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_mathUtil :initform nil)
   (f_openPriorityQueue :initform nil)
   (f_closedSet :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_costArray :initform nil)))

(defun PathFinder.jnew_0 ()
  (let ((this (make-instance 'PathFinder)))
    (PathFinder.jinit_0 this)
    this))

(defun PathFinder.jinit_0 (this)
  (JR.superInit "GeographicPathFinderBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_openPriorityQueue) (ABPriorityQueue.jnew_0))
    (setf (slot-value this 'f_closedSet) (ABHashSet.jnew_0))
    (setf (slot-value this 'f_geographicMapInterface) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_costArray) (PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this PathFinder) l_geographicMapInterface)
  (let (l_tiledLayer l_basicGeographicMapCellPositionFactory l_node l_sizeX l_sizeY l_geographicMapCellType l_raceTrackGeographicMapCellType l_row l_column)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf (JR.lexicalField this 'f_costArray) (JR.newArray nil (jm_getColumns_0 l_tiledLayer) (jm_getRows_0 l_tiledLayer)))
        (setf l_basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_node nil)
        (setf l_sizeX (length (JR.lexicalField this 'f_costArray)))
        (setf l_sizeY (length (aref (JR.lexicalField this 'f_costArray) 0)))
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_sizeX)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_sizeY)
                    (cl-block jcontinue
                (setf l_geographicMapCellType (jm_getCellTypeAt_1 l_geographicMapInterface (jm_getAt_2 l_basicGeographicMapCellPositionFactory l_column l_row)))
                (setf l_raceTrackGeographicMapCellType l_geographicMapCellType)
                (setf l_node (PathFindingNodeCost.jnew_3 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (jm_getAt_2 l_basicGeographicMapCellPositionFactory l_column l_row) (PathFindingNodeCostInfo.jnew_2 (JR.i64 (jm_getTravelCost_0 l_raceTrackGeographicMapCellType)) (JR.i64 (JR.i32 (- 1))))))
                (setf (aref (aref (JR.lexicalField this 'f_costArray) l_column) l_row) l_node))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1)))))))))

    
(unless (fboundp 'jm_searchTotalPath_3) (cl-defgeneric jm_searchTotalPath_3 (this p1 p2 p3)))
(cl-defmethod jm_searchTotalPath_3 ((this PathFinder) l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList)))) (cl-call-next-method)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (jm_search_2 this (jm_get_1 l_startPathFindingNodeList 0) (jm_get_1 l_endPathFindingNodeList 0)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "search" l_e)
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_searchTotalPathN_4) (cl-defgeneric jm_searchTotalPathN_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_searchTotalPathN_4 ((this PathFinder) l_startPathFindingNodeList l_endPathFindingNodeList l_totalPaths l_multipassState)
  (if (or (and l_startPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_startPathFindingNodeList 'BasicArrayList))) (and l_endPathFindingNodeList (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicArrayList) (not (JR.instanceOf l_endPathFindingNodeList 'BasicArrayList))) (and l_multipassState (with-no-warnings (cl-next-method-p)) (cl-find-class 'MultipassState) (not (JR.instanceOf l_multipassState 'MultipassState)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (= (slot-value l_multipassState 'f_step) 0)
            (progn
            (setf (slot-value l_multipassState 'f_step) (JR.i32 (+ (slot-value l_multipassState 'f_step) 1))))
            (if (= (slot-value l_multipassState 'f_step) 1)
            (progn
            (jm_searchStart_3 this (jm_get_1 l_startPathFindingNodeList 0) (jm_get_1 l_endPathFindingNodeList 0) l_multipassState))
            (if (= (slot-value l_multipassState 'f_step) 2)
            (progn
            (cl-return-from jreturn (jm_searchN_3 this (jm_get_1 l_startPathFindingNodeList 0) (jm_get_1 l_endPathFindingNodeList 0) l_multipassState))))))
        (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))))

    
(unless (fboundp 'jm_search_2) (cl-defgeneric jm_search_2 (this p1 p2)))
(cl-defmethod jm_search_2 ((this PathFinder) l_startPathFindingNode l_endPathFindingNode)
  (let (l_list l_pathList)
    (cl-block jreturn
        (setf l_list (jm_findPath_2 this (slot-value l_startPathFindingNode 'f_geographicMapCellPosition) (slot-value l_endPathFindingNode 'f_geographicMapCellPosition)))
        (setf l_pathList (BasicArrayListD.jnew_0))
        (jm_add_1 l_pathList l_list)
        (cl-return-from jreturn l_pathList))))

    
(unless (fboundp 'jm_searchStart_3) (cl-defgeneric jm_searchStart_3 (this p1 p2 p3)))
(cl-defmethod jm_searchStart_3 ((this PathFinder) l_startPathFindingNode l_endPathFindingNode l_multipassState)
  (let ()
    (cl-block jreturn
        (jm_findPathStart_3 this (slot-value l_startPathFindingNode 'f_geographicMapCellPosition) (slot-value l_endPathFindingNode 'f_geographicMapCellPosition) l_multipassState))))

    
(unless (fboundp 'jm_searchN_3) (cl-defgeneric jm_searchN_3 (this p1 p2 p3)))
(cl-defmethod jm_searchN_3 ((this PathFinder) l_startPathFindingNode l_endPathFindingNode l_multipassState)
  (let (l_list l_pathList)
    (cl-block jreturn
        (setf l_list (jm_findPathEnd_3 this (slot-value l_startPathFindingNode 'f_geographicMapCellPosition) (slot-value l_endPathFindingNode 'f_geographicMapCellPosition) l_multipassState))
        (if (null l_list)
            (progn
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))
        (setf l_pathList (BasicArrayListD.jnew_0))
        (jm_add_1 l_pathList l_list)
        (setf (slot-value l_multipassState 'f_iteration) 0)
        (setf (slot-value l_multipassState 'f_step) 0)
        (cl-return-from jreturn l_pathList))))

    
(unless (fboundp 'jm_findPath_2) (cl-defgeneric jm_findPath_2 (this p1 p2)))
(cl-defmethod jm_findPath_2 ((this PathFinder) l_start l_target)
  (let (l_discoveryCalculation l_node l_targetColumn l_targetRow l_sizeX l_sizeY l_row l_column l_startNode l_geographicMapInterface l_basicGeographicMapCellPositionFactory l_allBinaryTiledLayer l_targetNode l_current l_neighbor l_neighborInfo l_calculatedCost)
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_openPriorityQueue))
        (jm_clear_0 (JR.lexicalField this 'f_closedSet))
        (setf l_discoveryCalculation 0)
        (setf l_node nil)
        (setf l_targetColumn (jm_getColumn_0 l_target))
        (setf l_targetRow (jm_getRow_0 l_target))
        (setf l_sizeX (length (JR.lexicalField this 'f_costArray)))
        (setf l_sizeY (length (aref (JR.lexicalField this 'f_costArray) 0)))
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_sizeX)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_sizeY)
                    (cl-block jcontinue
                (setf l_discoveryCalculation (JR.i64 (+ (JR.i64 (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (- l_column l_targetColumn)))) (JR.i64 (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (- l_row l_targetRow)))))))
                (setf l_node (aref (aref (JR.lexicalField this 'f_costArray) l_column) l_row))
                (setf (slot-value (slot-value l_node 'f_pathFindingNodeCostInfoP) 'f_totalCostP) 0)
                (setf (slot-value (slot-value l_node 'f_pathFindingNodeCostInfoP) 'f_costToEndP) l_discoveryCalculation))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1))))))
        (setf l_startNode (aref (aref (JR.lexicalField this 'f_costArray) (jm_getColumn_0 l_start)) (jm_getRow_0 l_start)))
        (jm_add_1 (JR.lexicalField this 'f_openPriorityQueue) l_startNode)
        (setf l_geographicMapInterface (JR.lexicalField this 'f_geographicMapInterface))
        (setf l_basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_targetNode (aref (aref (JR.lexicalField this 'f_costArray) (jm_getColumn_0 l_target)) (jm_getRow_0 l_target)))
        (setf l_current nil)
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_current (jm_poll_0 (JR.lexicalField this 'f_openPriorityQueue)))
            (jm_add_1 (JR.lexicalField this 'f_closedSet) l_current)
            (if (jm_equals_1 l_current l_targetNode)
                (progn
                (cl-return-from jreturn (jm_extractPath_2 this l_start l_current))))
            (setf l_neighbor nil)
            (setf l_neighborInfo nil)
            (setf l_calculatedCost 0)
            (progn
                (setf l_column (JR.i32 (- (jm_getColumn_0 (slot-value l_current 'f_geographicMapCellPosition)) 1)))
                (cl-block jbreak (while (< l_column (JR.i32 (+ (jm_getColumn_0 (slot-value l_current 'f_geographicMapCellPosition)) 2)))
                    (cl-block jcontinue
                (progn
                    (setf l_row (JR.i32 (- (jm_getRow_0 (slot-value l_current 'f_geographicMapCellPosition)) 1)))
                    (cl-block jbreak (while (< l_row (JR.i32 (+ (jm_getRow_0 (slot-value l_current 'f_geographicMapCellPosition)) 2)))
                        (cl-block jcontinue
                    (if (and (and (and (and (> l_column 0) (> l_row 0)) (< l_column (jm_getColumns_0 l_allBinaryTiledLayer))) (< l_row (jm_getRows_0 l_allBinaryTiledLayer))) (jm_isOnMap_1 l_geographicMapInterface (jm_getAt_2 l_basicGeographicMapCellPositionFactory l_column l_row)))
                        (progn
                        (setf l_neighbor (aref (aref (JR.lexicalField this 'f_costArray) l_column) l_row))
                        (if (jm_contains_1 (JR.lexicalField this 'f_closedSet) l_neighbor)
                            (progn
                            (cl-return-from jcontinue)))
                        (setf l_neighborInfo (slot-value l_neighbor 'f_pathFindingNodeCostInfoP))
                        (setf l_calculatedCost (JR.i64 (+ (JR.i64 (+ (slot-value l_neighborInfo 'f_costToEndP) (slot-value l_neighborInfo 'f_costFromStartP))) (slot-value (slot-value l_current 'f_pathFindingNodeCostInfoP) 'f_totalCostP))))
                        (if (or (< l_calculatedCost (slot-value l_neighborInfo 'f_totalCostP)) (not (jm_contains_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor)))
                            (progn
                            (setf (slot-value l_neighborInfo 'f_totalCostP) l_calculatedCost)
                            (setf (slot-value l_neighbor 'f_parent) l_current)
                            (if (not (jm_contains_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor))
                                (progn
                                (if (jm_isOfFourDirections_2 l_geographicMapInterface (slot-value l_current 'f_geographicMapCellPosition) (slot-value l_neighbor 'f_geographicMapCellPosition))
                                    (progn
                                    (jm_add_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor))))))))))
                        (setf l_row (JR.i32 (+ l_row 1)))))))
                    (setf l_column (JR.i32 (+ l_column 1)))))))
                (unless (not (jm_isEmpty_0 (JR.lexicalField this 'f_openPriorityQueue))) (cl-return-from jbreak))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_findPathStart_3) (cl-defgeneric jm_findPathStart_3 (this p1 p2 p3)))
(cl-defmethod jm_findPathStart_3 ((this PathFinder) l_start l_target l_multipassState)
  (let (l_discoveryCalculation l_node l_targetColumn l_targetRow l_sizeX l_sizeY l_row l_column l_startNode)
    (cl-block jreturn
        (jm_clear_0 (JR.lexicalField this 'f_openPriorityQueue))
        (jm_clear_0 (JR.lexicalField this 'f_closedSet))
        (setf l_discoveryCalculation 0)
        (setf l_node nil)
        (setf l_targetColumn (jm_getColumn_0 l_target))
        (setf l_targetRow (jm_getRow_0 l_target))
        (setf l_sizeX (length (JR.lexicalField this 'f_costArray)))
        (setf l_sizeY (length (aref (JR.lexicalField this 'f_costArray) 0)))
        (progn
            (setf l_column 0)
            (cl-block jbreak (while (< l_column l_sizeX)
                (cl-block jcontinue
            (progn
                (setf l_row 0)
                (cl-block jbreak (while (< l_row l_sizeY)
                    (cl-block jcontinue
                (setf l_discoveryCalculation (JR.i64 (+ (JR.i64 (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (- l_column l_targetColumn)))) (JR.i64 (jm_abs_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (- l_row l_targetRow)))))))
                (setf l_node (aref (aref (JR.lexicalField this 'f_costArray) l_column) l_row))
                (setf (slot-value (slot-value l_node 'f_pathFindingNodeCostInfoP) 'f_totalCostP) 0)
                (setf (slot-value (slot-value l_node 'f_pathFindingNodeCostInfoP) 'f_costToEndP) l_discoveryCalculation))
                    (setf l_row (JR.i32 (+ l_row 1)))))))
                (setf l_column (JR.i32 (+ l_column 1))))))
        (setf l_startNode (aref (aref (JR.lexicalField this 'f_costArray) (jm_getColumn_0 l_start)) (jm_getRow_0 l_start)))
        (jm_add_1 (JR.lexicalField this 'f_openPriorityQueue) l_startNode)
        (setf (slot-value l_multipassState 'f_step) (JR.i32 (+ (slot-value l_multipassState 'f_step) 1))))))

    
(unless (fboundp 'jm_findPathEnd_3) (cl-defgeneric jm_findPathEnd_3 (this p1 p2 p3)))
(cl-defmethod jm_findPathEnd_3 ((this PathFinder) l_start l_target l_multipassState)
  (let (l_geographicMapInterface l_basicGeographicMapCellPositionFactory l_allBinaryTiledLayer l_targetNode l_current l_total l_neighbor l_neighborInfo l_calculatedCost l_row l_column)
    (cl-block jreturn
        (setf l_geographicMapInterface (JR.lexicalField this 'f_geographicMapInterface))
        (setf l_basicGeographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface))
        (setf l_allBinaryTiledLayer (jm_getAllBinaryTiledLayer_0 l_geographicMapInterface))
        (setf l_targetNode (aref (aref (JR.lexicalField this 'f_costArray) (jm_getColumn_0 l_target)) (jm_getRow_0 l_target)))
        (setf l_current nil)
        (setf l_total 0)
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_current (jm_poll_0 (JR.lexicalField this 'f_openPriorityQueue)))
            (jm_add_1 (JR.lexicalField this 'f_closedSet) l_current)
            (if (jm_equals_1 l_current l_targetNode)
                (progn
                (cl-return-from jreturn (jm_extractPath_2 this l_start l_current))))
            (setf l_neighbor nil)
            (setf l_neighborInfo nil)
            (setf l_calculatedCost 0)
            (progn
                (setf l_column (JR.i32 (- (jm_getColumn_0 (slot-value l_current 'f_geographicMapCellPosition)) 1)))
                (cl-block jbreak (while (< l_column (JR.i32 (+ (jm_getColumn_0 (slot-value l_current 'f_geographicMapCellPosition)) 2)))
                    (cl-block jcontinue
                (progn
                    (setf l_row (JR.i32 (- (jm_getRow_0 (slot-value l_current 'f_geographicMapCellPosition)) 1)))
                    (cl-block jbreak (while (< l_row (JR.i32 (+ (jm_getRow_0 (slot-value l_current 'f_geographicMapCellPosition)) 2)))
                        (cl-block jcontinue
                    (if (and (and (and (and (> l_column 0) (> l_row 0)) (< l_column (jm_getColumns_0 l_allBinaryTiledLayer))) (< l_row (jm_getRows_0 l_allBinaryTiledLayer))) (jm_isOnMap_1 l_geographicMapInterface (jm_getAt_2 l_basicGeographicMapCellPositionFactory l_column l_row)))
                        (progn
                        (setf l_neighbor (aref (aref (JR.lexicalField this 'f_costArray) l_column) l_row))
                        (if (jm_contains_1 (JR.lexicalField this 'f_closedSet) l_neighbor)
                            (progn
                            (cl-return-from jcontinue)))
                        (setf l_neighborInfo (slot-value l_neighbor 'f_pathFindingNodeCostInfoP))
                        (setf l_calculatedCost (JR.i64 (+ (JR.i64 (+ (slot-value l_neighborInfo 'f_costToEndP) (slot-value l_neighborInfo 'f_costFromStartP))) (slot-value (slot-value l_current 'f_pathFindingNodeCostInfoP) 'f_totalCostP))))
                        (if (or (< l_calculatedCost (slot-value l_neighborInfo 'f_totalCostP)) (not (jm_contains_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor)))
                            (progn
                            (setf (slot-value l_neighborInfo 'f_totalCostP) l_calculatedCost)
                            (setf (slot-value l_neighbor 'f_parent) l_current)
                            (if (not (jm_contains_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor))
                                (progn
                                (if (jm_isOfFourDirections_2 l_geographicMapInterface (slot-value l_current 'f_geographicMapCellPosition) (slot-value l_neighbor 'f_geographicMapCellPosition))
                                    (progn
                                    (jm_add_1 (JR.lexicalField this 'f_openPriorityQueue) l_neighbor))))))))))
                        (setf l_row (JR.i32 (+ l_row 1)))))))
                    (setf l_column (JR.i32 (+ l_column 1))))))
            (setf l_total (JR.i32 (+ l_total 1)))
            (if (> l_total 10)
                (progn
                (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))))
                (unless (not (jm_isEmpty_0 (JR.lexicalField this 'f_openPriorityQueue))) (cl-return-from jbreak))))
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_extractPath_2) (cl-defgeneric jm_extractPath_2 (this p1 p2)))
(cl-defmethod jm_extractPath_2 ((this PathFinder) l_start l_current)
  (let (l_path)
    (cl-block jreturn
        (setf l_path (BasicArrayListD.jnew_0))
        (cl-block jbreak (while (not (eq (slot-value l_current 'f_parent) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
                (cl-block jcontinue
            (jm_add_1 l_path (slot-value l_current 'f_geographicMapCellPosition))
            (setf l_current (slot-value l_current 'f_parent)))))
        (jm_add_1 l_path l_start)
        (jm_reverse_1 (JR.lexicalField this 'f_basicArrayListUtil) l_path)
        (cl-return-from jreturn l_path))))
(JR.inheritStatics "PathFinder" "GeographicPathFinderBase")


(JR.classPackage "PathFinder" "org.allbinary.media.graphics.geography.pathfinding")

