;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.unit

(defclass CollidableUnitBehavior (CollidableRTSBehavior)
  ((f_layerPartialCellPositionsUtil :initform nil)
   (f_simpleSteeringVisitor :initform nil)))

(defclass CollidableUnitBehavior_SimpleSteeringVisitor (SteeringVisitor)
  ())

(defun CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0 ()
  (let ((this (make-instance 'CollidableUnitBehavior_SimpleSteeringVisitor)))
    (JR.rememberOuter this)
    (CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 this)
    this))

(defun CollidableUnitBehavior_SimpleSteeringVisitor.jinit_0 (this)
  (JR.superInit "SteeringVisitor" 0 this)
  this)

        
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this CollidableUnitBehavior_SimpleSteeringVisitor) l_anyType)
  (let (l_logUtil l_ownerLayer l_allbinaryLayer l_clear l_commonStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (condition-case jcaught (progn
                (setf l_ownerLayer l_anyType)
                (if (> (jm_size_0 (jm_getList_0 this)) 0)
                    (progn
                    (setf l_allbinaryLayer (jm_get_1 (jm_getList_0 this) 0))
                    (setf l_clear (jm_steer_2 (JR.enclosing this 'CollidableUnitBehavior) l_ownerLayer l_allbinaryLayer))
                    (if l_clear
                        (progn
                        (jm_clear_0 (jm_getList_0 this))
                        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))))
                    (cl-return-from jreturn (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE))))
                (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this "visit" l_e)
                (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CollidableUnitBehavior_SimpleSteeringVisitor" "SteeringVisitor")


    
(defun CollidableUnitBehavior.jnew_1 (l_collidable)
  (let ((this (make-instance 'CollidableUnitBehavior)))
    (CollidableUnitBehavior.jinit_1 this l_collidable)
    this))

(defun CollidableUnitBehavior.jinit_1 (this l_collidable)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableRTSBehavior" 1 this l_collidable)
    (setf (slot-value this 'f_layerPartialCellPositionsUtil) (LayerPartialCellPositionsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_simpleSteeringVisitor) (let ((*JR.enclosingInstance* this)) (CollidableUnitBehavior_SimpleSteeringVisitor.jnew_0))) nil)))
  this)

    
(unless (fboundp 'jm_collideNone_2) (cl-defgeneric jm_collideNone_2 (this p1 p2)))
(cl-defmethod jm_collideNone_2 ((this CollidableUnitBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (if (or (and l_ownerLayer (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_ownerLayer 'CollidableCompositeLayer))) (and l_collidableInterfaceCompositeInterface (with-no-warnings (cl-next-method-p)) (cl-find-class 'CollidableCompositeLayer) (not (JR.instanceOf l_collidableInterfaceCompositeInterface 'CollidableCompositeLayer)))) (cl-call-next-method)
  (let (l_rtsLayer)
    (cl-block jreturn
        (jm_chase_2 this l_ownerLayer l_collidableInterfaceCompositeInterface)
        (setf l_rtsLayer l_collidableInterfaceCompositeInterface)
        (if (= (jm_getType_0 l_rtsLayer) (UnitLayer.jm_getStaticType_0))
            (progn
            (jm_collideUnit_2 this l_ownerLayer l_rtsLayer)))))))

    
(unless (fboundp 'jm_steer_2) (cl-defgeneric jm_steer_2 (this p1 p2)))
(cl-defmethod jm_steer_2 ((this CollidableUnitBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (let (l_ownerUnitLayer l_unitLayer l_angleInfo2 l_angleInfo l_angle)
    (cl-block jreturn
        (setf l_ownerUnitLayer l_ownerLayer)
        (setf l_unitLayer l_collidableInterfaceCompositeInterface)
        (setf l_angleInfo2 (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 l_unitLayer)))
        (setf l_angleInfo (jm_getAngleInfoP_0 (jm_getRotationAnimationInterface_0 l_ownerUnitLayer)))
        (setf l_angle (JR.i32 (- (jm_getAngle_0 l_angleInfo) (jm_getAngle_0 l_angleInfo2))))
        (if (or (< l_angle 90) (> l_angle 270))
            (progn
            (cl-return-from jreturn t))
            (if (or (>= l_angle 90) (<= l_angle 270))
            (progn
            (jm_add_1 (jm_getGameKeyEventList_0 l_ownerUnitLayer) (jm_getInstanceForKey_2 (GameKeyEventFactory.jm_getInstance_0) l_ownerUnitLayer (Canvas.jstatic_RIGHT)))
            (cl-return-from jreturn nil))))
        (JR.throw (JR.newException "Exception" "Error")))))

    
(unless (fboundp 'jm_chase_2) (cl-defgeneric jm_chase_2 (this p1 p2)))
(cl-defmethod jm_chase_2 ((this CollidableUnitBehavior) l_ownerLayer l_collidableInterfaceCompositeInterface)
  (let (l_rtsLayer l_ownerUnitLayer l_list)
    (cl-block jreturn
        (setf l_rtsLayer l_collidableInterfaceCompositeInterface)
        (if (= (jm_getType_0 l_rtsLayer) (UnitLayer.jm_getStaticType_0))
            (progn
            (if (not (jm_contains_1 (jm_getList_0 (JR.lexicalField this 'f_simpleSteeringVisitor)) l_collidableInterfaceCompositeInterface))
                (progn
                (jm_add_1 (jm_getList_0 (JR.lexicalField this 'f_simpleSteeringVisitor)) l_collidableInterfaceCompositeInterface)))
            (setf l_ownerUnitLayer l_ownerLayer)
            (setf l_list (jm_getSteeringVisitorList_0 (jm_getUnitWaypointBehavior_0 l_ownerUnitLayer)))
            (if (not (jm_contains_1 l_list (JR.lexicalField this 'f_simpleSteeringVisitor)))
                (progn
                (jm_add_1 l_list (JR.lexicalField this 'f_simpleSteeringVisitor)))))))))

    
(unless (fboundp 'jm_collideUnit_2) (cl-defgeneric jm_collideUnit_2 (this p1 p2)))
(cl-defmethod jm_collideUnit_2 ((this CollidableUnitBehavior) l_ownerLayer l_unitLayer)
  (let (l_ownerUnitLayer l_partialPositionList l_geographicMapCompositeInterface l_geographicMapInterface l_basicGeographicMap l_dropCellPositionHistory l_tiledLayerUtil l_tiledLayer l_diff l_x l_y)
    (cl-block jreturn
        (setf l_ownerUnitLayer l_ownerLayer)
        (setf l_partialPositionList (UnitLayer.jm_getPartialpositionlist_0))
        (setf l_geographicMapCompositeInterface (slot-value l_ownerUnitLayer 'f_allBinaryGameLayerManagerP))
        (setf l_geographicMapInterface (aref (jm_getGeographicMapInterface_0 l_geographicMapCompositeInterface) 0))
        (setf l_basicGeographicMap l_geographicMapInterface)
        (setf l_dropCellPositionHistory (DropCellPositionHistory.jm_getInstance_0))
        (setf l_tiledLayerUtil (TiledLayerUtil.jm_getInstance_0))
        (setf l_tiledLayer (jm_getAllBinaryTiledLayer_0 l_basicGeographicMap))
        (if (and (< (jm_getXP_0 l_ownerLayer) (jm_getXP_0 l_unitLayer)) (> (jm_getX2_0 l_ownerLayer) (jm_getXP_0 l_unitLayer)))
            (progn
            (setf l_diff (JR.i32 (+ (jm_getWidth_0 l_ownerLayer) 1)))
            (jm_getAllDXY_5 (JR.lexicalField this 'f_layerPartialCellPositionsUtil) l_basicGeographicMap l_ownerLayer (JR.i32 (- l_diff)) 0 l_partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 l_dropCellPositionHistory l_partialPositionList))
                (progn
                (setf l_x (JR.i32 (- (jm_getXP_0 l_unitLayer) l_diff)))
                (setf l_y (jm_getYP_0 l_ownerLayer))
                (setf l_x (jm_keepOnMapX_3 l_tiledLayerUtil l_tiledLayer l_x (jm_getWidth_0 l_ownerLayer)))
                (setf l_y (jm_keepOnMapY_3 l_tiledLayerUtil l_tiledLayer l_y (jm_getHeight_0 l_ownerLayer)))
                (jm_setPosition_3 l_ownerLayer l_x l_y (jm_getZP_0 l_ownerLayer))))
            (jm_getAllDXY_5 (JR.lexicalField this 'f_layerPartialCellPositionsUtil) l_basicGeographicMap l_unitLayer l_diff 0 l_partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 l_dropCellPositionHistory l_partialPositionList))
                (progn
                (setf l_x (JR.i32 (+ (jm_getXP_0 l_unitLayer) l_diff)))
                (setf l_y (jm_getYP_0 l_unitLayer))
                (setf l_x (jm_keepOnMapX_3 l_tiledLayerUtil l_tiledLayer l_x (jm_getWidth_0 l_unitLayer)))
                (setf l_y (jm_keepOnMapY_3 l_tiledLayerUtil l_tiledLayer l_y (jm_getHeight_0 l_unitLayer)))
                (jm_setPosition_3 l_unitLayer l_x l_y (jm_getZP_0 l_unitLayer))))))
        (if (and (< (jm_getYP_0 l_ownerLayer) (jm_getYP_0 l_unitLayer)) (> (jm_getY2_0 l_ownerLayer) (jm_getYP_0 l_unitLayer)))
            (progn
            (setf l_diff (JR.i32 (+ (jm_getHeight_0 l_ownerLayer) 1)))
            (jm_getAllDXY_5 (JR.lexicalField this 'f_layerPartialCellPositionsUtil) l_basicGeographicMap l_ownerLayer 0 (JR.i32 (- l_diff)) l_partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 l_dropCellPositionHistory l_partialPositionList))
                (progn
                (setf l_x (jm_getXP_0 l_ownerLayer))
                (setf l_y (JR.i32 (- (jm_getYP_0 l_unitLayer) l_diff)))
                (setf l_x (jm_keepOnMapX_3 l_tiledLayerUtil l_tiledLayer l_x (jm_getWidth_0 l_ownerLayer)))
                (setf l_y (jm_keepOnMapY_3 l_tiledLayerUtil l_tiledLayer l_y (jm_getHeight_0 l_ownerLayer)))
                (jm_setPosition_3 l_ownerLayer l_x l_y (jm_getZP_0 l_ownerLayer))))
            (jm_getAllDXY_5 (JR.lexicalField this 'f_layerPartialCellPositionsUtil) l_basicGeographicMap l_unitLayer 0 l_diff l_partialPositionList)
            (if (not (jm_anyCellPositionWithDrop_1 l_dropCellPositionHistory l_partialPositionList))
                (progn
                (setf l_x (jm_getXP_0 l_unitLayer))
                (setf l_y (JR.i32 (+ (jm_getYP_0 l_unitLayer) l_diff)))
                (setf l_x (jm_keepOnMapX_3 l_tiledLayerUtil l_tiledLayer l_x (jm_getWidth_0 l_unitLayer)))
                (setf l_y (jm_keepOnMapY_3 l_tiledLayerUtil l_tiledLayer l_y (jm_getHeight_0 l_unitLayer)))
                (jm_setPosition_3 l_unitLayer l_x l_y (jm_getZP_0 l_unitLayer)))))))))
(JR.inheritStatics "CollidableUnitBehavior" "CollidableRTSBehavior")


(JR.classPackage "CollidableUnitBehavior" "org.allbinary.game.layer.unit")

