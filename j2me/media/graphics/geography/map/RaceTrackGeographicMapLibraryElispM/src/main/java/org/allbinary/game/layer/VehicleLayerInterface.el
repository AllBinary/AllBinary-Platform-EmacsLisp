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
;;;; package org.allbinary.game.layer

(defclass VehicleLayerInterface (JObject)
  ())

(JR.registerInterfaces (quote VehicleLayerInterface) (quote (LayerInterface VehiclePropertiesCompositeInterface )))

(defun VehicleLayerInterface.jnew_0 ()
  (let ((this (make-instance 'VehicleLayerInterface)))
    (VehicleLayerInterface.jinit_0 this)
    this))

(defun VehicleLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getGameKeyEventList_0) (cl-defgeneric jm_getGameKeyEventList_0 (this)))
(cl-defmethod jm_getGameKeyEventList_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGameKeyEventList")))

    
(unless (fboundp 'jm_getSpeedBasicDecimal_0) (cl-defgeneric jm_getSpeedBasicDecimal_0 (this)))
(cl-defmethod jm_getSpeedBasicDecimal_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpeedBasicDecimal")))

    
(unless (fboundp 'jm_isReadyForExplosion_0) (cl-defgeneric jm_isReadyForExplosion_0 (this)))
(cl-defmethod jm_isReadyForExplosion_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isReadyForExplosion")))

    
(unless (fboundp 'jm_getRotationAnimationInterface_0) (cl-defgeneric jm_getRotationAnimationInterface_0 (this)))
(cl-defmethod jm_getRotationAnimationInterface_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRotationAnimationInterface")))

    
(unless (fboundp 'jm_setRotationAnimationInterface_1) (cl-defgeneric jm_setRotationAnimationInterface_1 (this p1)))
(cl-defmethod jm_setRotationAnimationInterface_1 ((this VehicleLayerInterface) l_animationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setRotationAnimationInterface")))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDestroyed")))

    
(unless (fboundp 'jm_isFinish_0) (cl-defgeneric jm_isFinish_0 (this)))
(cl-defmethod jm_isFinish_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isFinish")))

    
(unless (fboundp 'jm_getFinalPosition_0) (cl-defgeneric jm_getFinalPosition_0 (this)))
(cl-defmethod jm_getFinalPosition_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFinalPosition")))

    
(unless (fboundp 'jm_handleFinish_0) (cl-defgeneric jm_handleFinish_0 (this)))
(cl-defmethod jm_handleFinish_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "handleFinish")))

    
(unless (fboundp 'jm_getGeographicMapCellPositionTracking_0) (cl-defgeneric jm_getGeographicMapCellPositionTracking_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionTracking_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellPositionTracking")))

    
(unless (fboundp 'jm_getGeographicMapCellHistoryArray_0) (cl-defgeneric jm_getGeographicMapCellHistoryArray_0 (this)))
(cl-defmethod jm_getGeographicMapCellHistoryArray_0 ((this VehicleLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellHistoryArray")))

    
(unless (fboundp 'jm_setGeographicMapCellHistoryArray_1) (cl-defgeneric jm_setGeographicMapCellHistoryArray_1 (this p1)))
(cl-defmethod jm_setGeographicMapCellHistoryArray_1 ((this VehicleLayerInterface) l_geographicMapCellHistory)
  (JR.throw (JR.newException "AbstractMethodError" "setGeographicMapCellHistoryArray")))
(JR.inheritStatics "VehicleLayerInterface" "LayerInterface")
(JR.inheritStatics "VehicleLayerInterface" "VehiclePropertiesCompositeInterface")


(JR.classPackage "VehicleLayerInterface" "org.allbinary.game.layer")

