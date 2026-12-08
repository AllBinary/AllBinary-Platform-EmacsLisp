;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.behavior.topview

(defclass NonPlayerTopViewCharacterBehavior (TopViewCharacterBehavior)
  ((f_geographicMapBehavior :initform nil)
   (f_CLIFF :initform nil)))

(defun NonPlayerTopViewCharacterBehavior.jnew_0 ()
  (let ((this (make-instance 'NonPlayerTopViewCharacterBehavior)))
    (NonPlayerTopViewCharacterBehavior.jinit_0 this)
    this))

(defun NonPlayerTopViewCharacterBehavior.jinit_0 (this)
  (JR.superInit "TopViewCharacterBehavior" 0 this)
    (setf (slot-value this 'f_geographicMapBehavior) (MultiGeographicMapBehavior.jnew_0))
    (setf (slot-value this 'f_CLIFF) (BasicTerrainInfo.jnew_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_DOWN)))
  this)

    
(unless (fboundp 'jm_terrainEvent_7) (cl-defgeneric jm_terrainEvent_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_terrainEvent_7 ((this NonPlayerTopViewCharacterBehavior) l_layer l_direction l_x l_y l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
  (let (l_maxColumns l_nextTerrainGeographicMapCellPosition l_geographicMapCellPositionFactory l_hasSolidBlock l_terrainEvent)
    (cl-block jreturn
        (setf l_maxColumns (jm_getColumns_0 (jm_getAllBinaryTiledLayer_0 (aref l_geographicMapInterfaceArray 0))))
        (if (and (> (jm_getColumn_0 l_geographicMapCellPosition) 0) (< (jm_getColumn_0 l_geographicMapCellPosition) l_maxColumns))
            (progn
            (setf l_nextTerrainGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (setf l_geographicMapCellPositionFactory (jm_getGeographicMapCellPositionFactory_0 (aref l_geographicMapInterfaceArray 0)))
            (if (eq l_direction (slot-value (DirectionFactory.jm_getInstance_0) 'f_LEFT))
                (progn
                (setf l_nextTerrainGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (- (jm_getColumn_0 l_geographicMapCellPosition) 1)) (jm_getRow_0 l_geographicMapCellPosition))))
                (if (eq l_direction (slot-value (DirectionFactory.jm_getInstance_0) 'f_RIGHT))
                (progn
                (setf l_nextTerrainGeographicMapCellPosition (jm_getAt_2 l_geographicMapCellPositionFactory (JR.i32 (+ (jm_getColumn_0 l_geographicMapCellPosition) 1)) (jm_getRow_0 l_geographicMapCellPosition))))))
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_nextTerrainGeographicMapCellPosition)
            (setf l_hasSolidBlock (jm_hasSolidBlock_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (if (not l_hasSolidBlock)
                (progn
                (setf l_terrainEvent (jm_getNext_1 (TerrainEventCircularStaticPool.jm_getInstance_0) (JR.lexicalField this 'f_CLIFF)))
                (jm_fireEvent_1 (TerrainEventHandler.jm_getInstance_1 l_layer) l_terrainEvent))))))))

    
(unless (fboundp 'jm_terrainMove_4) (cl-defgeneric jm_terrainMove_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_terrainMove_4 ((this NonPlayerTopViewCharacterBehavior) l_layer l_geographicMapInterfaceArray l_x l_y)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_moveDXY_2 l_layer l_x l_y)))))
(JR.inheritStatics "NonPlayerTopViewCharacterBehavior" "TopViewCharacterBehavior")


(JR.classPackage "NonPlayerTopViewCharacterBehavior" "org.allbinary.game.behavior.topview")

