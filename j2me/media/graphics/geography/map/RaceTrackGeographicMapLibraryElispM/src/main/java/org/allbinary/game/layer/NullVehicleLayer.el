;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass NullVehicleLayer (JObject)
  ())

(JR.registerInterfaces (quote NullVehicleLayer) (quote (VehicleLayerInterface )))

(defvar NullVehicleLayer.jcell_NULL_VEHICLE_LAYER :jnone)
(defun NullVehicleLayer.jstatic_NULL_VEHICLE_LAYER ()
  (when (eq NullVehicleLayer.jcell_NULL_VEHICLE_LAYER :jnone) (setq NullVehicleLayer.jcell_NULL_VEHICLE_LAYER nil) (setq NullVehicleLayer.jcell_NULL_VEHICLE_LAYER (NullVehicleLayer.jnew_0)))
  NullVehicleLayer.jcell_NULL_VEHICLE_LAYER)
(defun NullVehicleLayer.jset_NULL_VEHICLE_LAYER (value) (setq NullVehicleLayer.jcell_NULL_VEHICLE_LAYER value))
(gv-define-simple-setter NullVehicleLayer.jstatic_NULL_VEHICLE_LAYER NullVehicleLayer.jset_NULL_VEHICLE_LAYER)

(defun NullVehicleLayer.jnew_0 ()
  (let ((this (make-instance 'NullVehicleLayer)))
    (NullVehicleLayer.jinit_0 this)
    this))

(defun NullVehicleLayer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGroupInterface_0) (cl-defgeneric jm_getGroupInterface_0 (this)))
(cl-defmethod jm_getGroupInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this NullVehicleLayer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHalfHeight_0) (cl-defgeneric jm_getHalfHeight_0 (this)))
(cl-defmethod jm_getHalfHeight_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHalfWidth_0) (cl-defgeneric jm_getHalfWidth_0 (this)))
(cl-defmethod jm_getHalfWidth_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getXP_0) (cl-defgeneric jm_getXP_0 (this)))
(cl-defmethod jm_getXP_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getYP_0) (cl-defgeneric jm_getYP_0 (this)))
(cl-defmethod jm_getYP_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getZP_0) (cl-defgeneric jm_getZP_0 (this)))
(cl-defmethod jm_getZP_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getX2_0) (cl-defgeneric jm_getX2_0 (this)))
(cl-defmethod jm_getX2_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getY2_0) (cl-defgeneric jm_getY2_0 (this)))
(cl-defmethod jm_getY2_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getZ2_0) (cl-defgeneric jm_getZ2_0 (this)))
(cl-defmethod jm_getZ2_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isVisible_0) (cl-defgeneric jm_isVisible_0 (this)))
(cl-defmethod jm_isVisible_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_moveDXYZ_3) (cl-defgeneric jm_moveDXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_moveDXYZ_3 ((this NullVehicleLayer) l_dx l_dy l_dz)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setVisible_1) (cl-defgeneric jm_setVisible_1 (this p1)))
(cl-defmethod jm_setVisible_1 ((this NullVehicleLayer) l_visible)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsCollidableInterface_0) (cl-defgeneric jm_implmentsCollidableInterface_0 (this)))
(cl-defmethod jm_implmentsCollidableInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsGameInputInterface_0) (cl-defgeneric jm_implmentsGameInputInterface_0 (this)))
(cl-defmethod jm_implmentsGameInputInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_implmentsArtificialIntelligenceCompositeInterface_0) (cl-defgeneric jm_implmentsArtificialIntelligenceCompositeInterface_0 (this)))
(cl-defmethod jm_implmentsArtificialIntelligenceCompositeInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getVehicleProperties_0) (cl-defgeneric jm_getVehicleProperties_0 (this)))
(cl-defmethod jm_getVehicleProperties_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGameKeyEventList_0) (cl-defgeneric jm_getGameKeyEventList_0 (this)))
(cl-defmethod jm_getGameKeyEventList_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getSpeedBasicDecimal_0) (cl-defgeneric jm_getSpeedBasicDecimal_0 (this)))
(cl-defmethod jm_getSpeedBasicDecimal_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isReadyForExplosion_0) (cl-defgeneric jm_isReadyForExplosion_0 (this)))
(cl-defmethod jm_isReadyForExplosion_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (cl-defgeneric jm_getRotationAnimationInterface_0 (this)))
(cl-defmethod jm_getRotationAnimationInterface_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setRotationAnimationInterface_1) (cl-defgeneric jm_setRotationAnimationInterface_1 (this p1)))
(cl-defmethod jm_setRotationAnimationInterface_1 ((this NullVehicleLayer) l_animationInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isFinish_0) (cl-defgeneric jm_isFinish_0 (this)))
(cl-defmethod jm_isFinish_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getFinalPosition_0) (cl-defgeneric jm_getFinalPosition_0 (this)))
(cl-defmethod jm_getFinalPosition_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_handleFinish_0) (cl-defgeneric jm_handleFinish_0 (this)))
(cl-defmethod jm_handleFinish_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellPositionTracking_0) (cl-defgeneric jm_getGeographicMapCellPositionTracking_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionTracking_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getGeographicMapCellHistoryArray_0) (cl-defgeneric jm_getGeographicMapCellHistoryArray_0 (this)))
(cl-defmethod jm_getGeographicMapCellHistoryArray_0 ((this NullVehicleLayer))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryArray_1) (cl-defgeneric jm_setGeographicMapCellHistoryArray_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellHistoryArray_1 ((this NullVehicleLayer) l_geographicMapCellHistory)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NullVehicleLayer) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this NullVehicleLayer) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullVehicleLayer" "VehicleLayerInterface")


(JR.classPackage "NullVehicleLayer" "org.allbinary.game.layer")

