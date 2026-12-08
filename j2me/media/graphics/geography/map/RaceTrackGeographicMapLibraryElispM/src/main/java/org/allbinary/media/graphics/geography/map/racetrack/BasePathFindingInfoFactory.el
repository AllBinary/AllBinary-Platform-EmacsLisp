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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass BasePathFindingInfoFactory (JObject)
  ((f_logUtil :initform nil)))

(defclass BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor (JObject)
  ((f_startLineId :initform 0)
   (f_finishLineId :initform 0)
   (f_pathFindingInfoFactory :initform nil)
   (f_geographicMapInterface :initform nil)
   (f_pathFindingInfo :initform nil)
   (f_mapArray :initform nil)))

(JR.registerInterfaces (quote BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor) (quote (GeographicMapCellPositionFactoryInitVisitorInterface )))

            
(defun BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 (l_pathFindingInfoFactory l_geographicMapInterface l_pathFindingInfo l_mapArray)
  (let ((this (make-instance 'BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor)))
    (JR.rememberOuter this)
    (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 this l_pathFindingInfoFactory l_geographicMapInterface l_pathFindingInfo l_mapArray)
    this))

(defun BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 (this l_pathFindingInfoFactory l_geographicMapInterface l_pathFindingInfo l_mapArray)
            
            
            
            
            
            
  (let (l_raceTrackGeographicMapCellTypeFactory)
    (cl-block jreturn
                (setf (JR.lexicalField this 'f_pathFindingInfoFactory) l_pathFindingInfoFactory)
                (setf (JR.lexicalField this 'f_geographicMapInterface) l_geographicMapInterface)
                (setf (JR.lexicalField this 'f_pathFindingInfo) l_pathFindingInfo)
                (setf (JR.lexicalField this 'f_mapArray) l_mapArray)
                (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 l_geographicMapInterface))
                (setf (JR.lexicalField this 'f_startLineId) (jm_getStartType_0 l_raceTrackGeographicMapCellTypeFactory))
                (setf (JR.lexicalField this 'f_finishLineId) (jm_getEndType_0 l_raceTrackGeographicMapCellTypeFactory))))
  this)

            
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor) l_tiledLayer l_cellPosition)
  (let (l_row l_column l_cellTypeId l_geographicCellType l_raceTrackGeographicMapCellTypeFactory l_geographicMapCellTypeFactory l_commonSeps)
    (cl-block jreturn
                (setf l_row (jm_getRow_0 l_cellPosition))
                (setf l_column (jm_getColumn_0 l_cellPosition))
                (condition-case jcaught (progn
                    (setf l_cellTypeId (aref (aref (JR.lexicalField this 'f_mapArray) l_row) l_column))
                    (setf l_geographicCellType (jm_getCellTypeFromMapCellTypeInt_1 (JR.lexicalField this 'f_geographicMapInterface) l_cellTypeId))
                    (if (= l_geographicCellType (JR.lexicalField this 'f_startLineId))
                        (progn
                        (jm_addStartPathFindingNode_2 (JR.lexicalField this 'f_pathFindingInfoFactory) (JR.lexicalField this 'f_pathFindingInfo) l_cellPosition)))
                    (if (= l_geographicCellType (JR.lexicalField this 'f_finishLineId))
                        (progn
                        (if (= l_geographicCellType (JR.lexicalField this 'f_startLineId))
                            (progn
                            (jm_addEndPathFindingNode_2 (JR.lexicalField this 'f_pathFindingInfoFactory) (JR.lexicalField this 'f_pathFindingInfo) (jm_getInstance_7 (jm_getGeographicMapCellPositionFactoryInterface_0 (JR.lexicalField this 'f_geographicMapInterface)) (JR.lexicalField this 'f_geographicMapInterface) (jm_getColumn_0 l_cellPosition) (jm_getRow_0 l_cellPosition) (jm_getColumns_0 l_tiledLayer) (jm_getRows_0 l_tiledLayer) (jm_getCellWidth_0 l_tiledLayer) (jm_getCellHeight_0 l_tiledLayer))))
                            (progn
                            (jm_addEndPathFindingNode_2 (JR.lexicalField this 'f_pathFindingInfoFactory) (JR.lexicalField this 'f_pathFindingInfo) l_cellPosition)))))
                    (setf l_raceTrackGeographicMapCellTypeFactory (jm_getGeographicMapCellTypeFactory_0 (JR.lexicalField this 'f_geographicMapInterface)))
                    (setf l_geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
                    (if (jm_isPath_1 l_raceTrackGeographicMapCellTypeFactory (jm_get_1 l_geographicMapCellTypeFactory l_geographicCellType))
                        (progn
                        (jm_track_1 (RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0) l_cellPosition))
                        (progn
                        nil))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (setf l_commonSeps (CommonSeps.jm_getInstance_0))
                    (jm_put_4 (slot-value (JR.lexicalField this 'f_pathFindingInfoFactory) 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value l_commonSeps 'f_BRACKET_OPEN)) l_row) (slot-value l_commonSeps 'f_BRACKET_CLOSE)) (slot-value l_commonSeps 'f_BRACKET_OPEN)) l_column) "] in [") (length (JR.lexicalField this 'f_mapArray))) (slot-value l_commonSeps 'f_BRACKET_CLOSE)) (slot-value l_commonSeps 'f_BRACKET_OPEN)) (length (aref (JR.lexicalField this 'f_mapArray) 0))) (slot-value l_commonSeps 'f_BRACKET_CLOSE))) this "visit" l_e)
                    (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor" "GeographicMapCellPositionFactoryInitVisitorInterface")


(defun BasePathFindingInfoFactory.jnew_0 ()
  (let ((this (make-instance 'BasePathFindingInfoFactory)))
    (BasePathFindingInfoFactory.jinit_0 this)
    this))

(defun BasePathFindingInfoFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this BasePathFindingInfoFactory) l_geographicMapInterface l_pathFindingInfo l_mapArray)
  (let (l_raceTrackGeographicMapCellTypeFactory l_row l_column l_cellTypeId l_geographicCellType l_geographicMapCellTypeFactory l_commonSeps)
    (cl-block jreturn
        nil
        (jm_visit_1 (jm_getGeographicMapCellPositionFactory_0 l_geographicMapInterface) (let ((*JR.enclosingInstance* this)) (BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 this l_geographicMapInterface l_pathFindingInfo l_mapArray))))))

    
(unless (fboundp 'jm_addStartPathFindingNode_2) (cl-defgeneric jm_addStartPathFindingNode_2 (this p1 p2)))
(cl-defmethod jm_addStartPathFindingNode_2 ((this BasePathFindingInfoFactory) l_pathFindingInfo l_startGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (jm_addStartPathFindingNode_1 l_pathFindingInfo (PathFindingNode.jnew_2 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) l_startGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_addEndPathFindingNode_2) (cl-defgeneric jm_addEndPathFindingNode_2 (this p1 p2)))
(cl-defmethod jm_addEndPathFindingNode_2 ((this BasePathFindingInfoFactory) l_pathFindingInfo l_endGeographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (jm_addEndPathFindingNode_1 l_pathFindingInfo (PathFindingNode.jnew_2 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) l_endGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_getInstancePathFindingInfo_2) (cl-defgeneric jm_getInstancePathFindingInfo_2 (this p1 p2)))
(cl-defmethod jm_getInstancePathFindingInfo_2 ((this BasePathFindingInfoFactory) l_geographicMapInterface l_graphArray)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "BasePathFindingInfoFactory" "org.allbinary.media.graphics.geography.map.racetrack")

