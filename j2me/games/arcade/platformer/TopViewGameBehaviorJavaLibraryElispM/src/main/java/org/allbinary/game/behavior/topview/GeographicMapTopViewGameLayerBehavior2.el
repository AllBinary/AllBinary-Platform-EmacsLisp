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

(defclass GeographicMapTopViewGameLayerBehavior2 (GeographicMapTopViewLayerBehavior)
  ((f_gravityUtil :initform nil)
   (f_geographicMapBehavior :initform nil)
   (f_autoStepBlocks :initform nil)
   (f_offsetY :initform 0)
   (f_previousGeographicMapCellPosition :initform nil)))

    
(defun GeographicMapTopViewGameLayerBehavior2.jnew_3 (l_maxGravityActionIndex l_autoStepBlocks l_offsetY)
  (let ((this (make-instance 'GeographicMapTopViewGameLayerBehavior2)))
    (GeographicMapTopViewGameLayerBehavior2.jinit_3 this l_maxGravityActionIndex l_autoStepBlocks l_offsetY)
    this))

(defun GeographicMapTopViewGameLayerBehavior2.jinit_3 (this l_maxGravityActionIndex l_autoStepBlocks l_offsetY)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GeographicMapTopViewLayerBehavior" 1 this l_maxGravityActionIndex)
    (setf (slot-value this 'f_gravityUtil) (GravityUtil.jm_getInstance_0))
    (setf (slot-value this 'f_geographicMapBehavior) (MultiGeographicMapBehavior.jnew_0))
    
    
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)) nil)
        (setf (JR.lexicalField this 'f_autoStepBlocks) l_autoStepBlocks)
        (setf (JR.lexicalField this 'f_offsetY) l_offsetY)))
  this)

    
(unless (fboundp 'jm_gravity_4) (cl-defgeneric jm_gravity_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_gravity_4 ((this GeographicMapTopViewGameLayerBehavior2) l_velocityProperties l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition)))) (cl-call-next-method)
  (let (l_hasSolidBlock)
    (cl-block jreturn
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition)
            (setf l_hasSolidBlock (jm_hasSolidBlock_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (if (not l_hasSolidBlock)
                (progn
                (jm_process_2 (JR.lexicalField this 'f_gravityUtil) l_velocityProperties (slot-value (JR.lexicalField this 'f_gravityUtil) 'f_GAME_GRAVITY_VELOCITY))
                (jm_limitXYToForwardAndReverseMaxVelocity_0 l_velocityProperties)
                (jm_gravity_0 this))
                (progn
                nil))))))))

    
(unless (fboundp 'jm_getPositionTopLeft_4) (cl-defgeneric jm_getPositionTopLeft_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getPositionTopLeft_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer l_x l_y)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (JR.i32 (+ (jm_getXP_0 l_layer) (JR.i32 (- l_x)))))
        (setf l_yCellPosition (JR.i32 (+ (jm_getYP_0 l_layer) (JR.i32 (- l_y)))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getPositionTopRight_4) (cl-defgeneric jm_getPositionTopRight_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getPositionTopRight_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer l_x l_y)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 l_layer) (JR.i32 (- l_x)))) (jm_getWidth_0 l_layer))))
        (setf l_yCellPosition (JR.i32 (+ (jm_getYP_0 l_layer) (JR.i32 (- l_y)))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getPositionBottomLeft_4) (cl-defgeneric jm_getPositionBottomLeft_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getPositionBottomLeft_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer l_x l_y)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (JR.i32 (+ (jm_getXP_0 l_layer) (JR.i32 (- l_x)))))
        (setf l_yCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 l_layer) (JR.i32 (- l_y)))) (jm_getHeight_0 l_layer))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getPositionBottomRight_4) (cl-defgeneric jm_getPositionBottomRight_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getPositionBottomRight_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer l_x l_y)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getXP_0 l_layer) (JR.i32 (- l_x)))) (jm_getWidth_0 l_layer))))
        (setf l_yCellPosition (JR.i32 (+ (JR.i32 (+ (jm_getYP_0 l_layer) (JR.i32 (- l_y)))) (jm_getHeight_0 l_layer))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getLeftPosition_2) (cl-defgeneric jm_getLeftPosition_2 (this p1 p2)))
(cl-defmethod jm_getLeftPosition_2 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (jm_getXP_0 l_layer))
        (setf l_yCellPosition (JR.i32 (+ (jm_getYP_0 l_layer) (jm_getHeight_0 l_layer))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getRightPosition_2) (cl-defgeneric jm_getRightPosition_2 (this p1 p2)))
(cl-defmethod jm_getRightPosition_2 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_layer)
  (let (l_xCellPosition l_yCellPosition)
    (cl-block jreturn
        (setf l_xCellPosition (JR.i32 (+ (jm_getXP_0 l_layer) (jm_getWidth_0 l_layer))))
        (setf l_yCellPosition (JR.i32 (+ (jm_getYP_0 l_layer) (jm_getHeight_0 l_layer))))
        (cl-return-from jreturn (jm_getCellPositionAtXYNoThrow_2 (aref l_geographicMapInterfaceArray 0) l_xCellPosition l_yCellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6) (cl-defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_topLeftGeographicMapCellPosition l_topRightGeographicMapCellPosition l_bottomLeftGeographicMapCellPosition l_bottomRightGeographicMapCellPosition)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (setf l_topLeftGeographicMapCellPosition (jm_getPositionTopLeft_4 this l_geographicMapInterfaceArray l_layer l_x l_y))
        (setf l_geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_topLeftGeographicMapCellPosition l_velocityProperties l_layer))
        (if (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf l_topRightGeographicMapCellPosition (jm_getPositionTopRight_4 this l_geographicMapInterfaceArray l_layer l_x l_y))
        (setf l_geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_topRightGeographicMapCellPosition l_velocityProperties l_layer))
        (if (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf l_bottomLeftGeographicMapCellPosition (jm_getPositionBottomLeft_4 this l_geographicMapInterfaceArray l_layer l_x l_y))
        (setf l_geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_bottomLeftGeographicMapCellPosition l_velocityProperties l_layer))
        (if (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (setf l_bottomRightGeographicMapCellPosition (jm_getPositionBottomRight_4 this l_geographicMapInterfaceArray l_layer l_x l_y))
        (setf l_geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_bottomRightGeographicMapCellPosition l_velocityProperties l_layer))
        (if (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            nil)
            (progn
            nil))
        (cl-return-from jreturn l_geographicMapCellPosition)))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5) (cl-defgeneric jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition l_velocityProperties l_layer)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition))) (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_possibleStepGeographicMapCellPosition l_tiledLayer l_hasSolidBlock l_hasOffMap)
    (cl-block jreturn
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_possibleStepGeographicMapCellPosition l_geographicMapCellPosition)
            (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 (aref l_geographicMapInterfaceArray 0)))
            (if (and (and (and (> (jm_getColumn_0 l_possibleStepGeographicMapCellPosition) 0) (> (jm_getRow_0 l_possibleStepGeographicMapCellPosition) 0)) (< (jm_getColumn_0 l_possibleStepGeographicMapCellPosition) (jm_getColumns_0 l_tiledLayer))) (< (jm_getRow_0 l_possibleStepGeographicMapCellPosition) (jm_getRows_0 l_tiledLayer)))
                (progn
                (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_possibleStepGeographicMapCellPosition)
                (setf l_hasSolidBlock (jm_hasSolidBlock_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
                (setf l_hasOffMap (jm_isOffMap_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
                (if (or l_hasSolidBlock l_hasOffMap)
                    (progn
                    (setf (JR.lexicalField this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                    (progn
                    (setf (JR.lexicalField this 'f_previousGeographicMapCellPosition) l_possibleStepGeographicMapCellPosition)
                    (cl-return-from jreturn l_possibleStepGeographicMapCellPosition))))))
            (progn
            nil))
        (setf (JR.lexicalField this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (cl-return-from jreturn (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))))

    
(unless (fboundp 'jm_moveAndLand_7) (cl-defgeneric jm_moveAndLand_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_moveAndLand_7 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition l_velocityProperties l_layer l_x l_y)
  (if (or (and l_geographicMapCellPosition (with-no-warnings (cl-next-method-p)) (cl-find-class 'GeographicMapCellPosition) (not (JR.instanceOf l_geographicMapCellPosition 'GeographicMapCellPosition))) (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_topViewCharacterInterface)
    (cl-block jreturn
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_topViewCharacterInterface l_layer)
            (jm_terrainMove_4 l_topViewCharacterInterface l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_x l_y))
            (progn
            nil))))))

    
(unless (fboundp 'jm_move_6) (cl-defgeneric jm_move_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_move_6 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer l_x l_y))
        (jm_moveAndLand_7 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_geographicMapCellPosition l_velocityProperties l_layer l_x l_y)
        (if (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t)))))))

    
(unless (fboundp 'jm_left_4) (cl-defgeneric jm_left_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_left_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_possibleStepGeographicMapCellPosition l_hasSolidBlock l_topViewCharacterInterface)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getLeftPosition_2 this l_geographicMapInterfaceArray l_layer))
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref l_geographicMapInterfaceArray 0)) (jm_getColumn_0 l_geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 l_geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_possibleStepGeographicMapCellPosition)
            (setf l_hasSolidBlock (jm_hasSolidBlock_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (if l_hasSolidBlock
                (progn
                (if (JR.lexicalField this 'f_autoStepBlocks)
                    (progn
                    (setf l_topViewCharacterInterface l_layer)
                    (jm_leftp_0 l_topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties) 0))))
                (progn
                (setf l_topViewCharacterInterface l_layer)
                (jm_leftp_0 l_topViewCharacterInterface)))))))))

    
(unless (fboundp 'jm_right_4) (cl-defgeneric jm_right_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_right_4 ((this GeographicMapTopViewGameLayerBehavior2) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_velocityProperties l_layer)
  (if (or (and l_velocityProperties (with-no-warnings (cl-next-method-p)) (cl-find-class 'VelocityProperties) (not (JR.instanceOf l_velocityProperties 'VelocityProperties))) (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayer) (not (JR.instanceOf l_layer 'AllBinaryLayer)))) (cl-call-next-method)
  (let (l_geographicMapCellPosition l_possibleStepGeographicMapCellPosition l_hasSolidBlock l_topViewCharacterInterface)
    (cl-block jreturn
        (setf l_geographicMapCellPosition (jm_getRightPosition_2 this l_geographicMapInterfaceArray l_layer))
        (if (not (eq l_geographicMapCellPosition (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            (progn
            (setf l_possibleStepGeographicMapCellPosition (jm_getAt_2 (jm_getGeographicMapCellPositionFactory_0 (aref l_geographicMapInterfaceArray 0)) (jm_getColumn_0 l_geographicMapCellPosition) (JR.i32 (- (jm_getRow_0 l_geographicMapCellPosition) 1))))
            (jm_getCellTypeAt_3 (JR.lexicalField this 'f_geographicMapBehavior) l_geographicMapInterfaceArray l_geographicMapCellTypeArray l_possibleStepGeographicMapCellPosition)
            (setf l_hasSolidBlock (jm_hasSolidBlock_2 this l_geographicMapInterfaceArray l_geographicMapCellTypeArray))
            (if l_hasSolidBlock
                (progn
                (if (JR.lexicalField this 'f_autoStepBlocks)
                    (progn
                    (setf l_topViewCharacterInterface l_layer)
                    (jm_rightp_0 l_topViewCharacterInterface))
                    (progn
                    (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties) 0))))
                (progn
                (setf l_topViewCharacterInterface l_layer)
                (jm_rightp_0 l_topViewCharacterInterface)))))))))
(JR.inheritStatics "GeographicMapTopViewGameLayerBehavior2" "GeographicMapTopViewLayerBehavior")


(JR.classPackage "GeographicMapTopViewGameLayerBehavior2" "org.allbinary.game.behavior.topview")

