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
;;;; package org.allbinary.game.layer

(defclass PathFindingLayerInterface (JObject)
  ())

(JR.registerInterfaces (quote PathFindingLayerInterface) (quote (WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface )))

(defun PathFindingLayerInterface.jnew_0 ()
  (let ((this (make-instance 'PathFindingLayerInterface)))
    (PathFindingLayerInterface.jinit_0 this)
    this))

(defun PathFindingLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEndGeographicMapCellPositionList_0) (cl-defgeneric jm_getEndGeographicMapCellPositionList_0 (this)))
(cl-defmethod jm_getEndGeographicMapCellPositionList_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEndGeographicMapCellPositionList")))

    
(unless (fboundp 'jm_shouldHandleStartSameAsEnd_0) (cl-defgeneric jm_shouldHandleStartSameAsEnd_0 (this)))
(cl-defmethod jm_shouldHandleStartSameAsEnd_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "shouldHandleStartSameAsEnd")))

    
(unless (fboundp 'jm_getGeographicMapCellPositionArea_0) (cl-defgeneric jm_getGeographicMapCellPositionArea_0 (this)))
(cl-defmethod jm_getGeographicMapCellPositionArea_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGeographicMapCellPositionArea")))

    
(unless (fboundp 'jm_getHudPaintable_0) (cl-defgeneric jm_getHudPaintable_0 (this)))
(cl-defmethod jm_getHudPaintable_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHudPaintable")))

    
(unless (fboundp 'jm_handleCost_1) (cl-defgeneric jm_handleCost_1 (this p1)))
(cl-defmethod jm_handleCost_1 ((this PathFindingLayerInterface) l_ownerLayer)
  (JR.throw (JR.newException "AbstractMethodError" "handleCost")))

    
(unless (fboundp 'jm_getParentLayer_0) (cl-defgeneric jm_getParentLayer_0 (this)))
(cl-defmethod jm_getParentLayer_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getParentLayer")))

    
(unless (fboundp 'jm_getRTSLayer2LogHelper_0) (cl-defgeneric jm_getRTSLayer2LogHelper_0 (this)))
(cl-defmethod jm_getRTSLayer2LogHelper_0 ((this PathFindingLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRTSLayer2LogHelper")))

    
(unless (fboundp 'jm_setTarget_1) (cl-defgeneric jm_setTarget_1 (this p1)))
(cl-defmethod jm_setTarget_1 ((this PathFindingLayerInterface) l_targetGameLayer)
  (JR.throw (JR.newException "AbstractMethodError" "setTarget")))
(JR.inheritStatics "PathFindingLayerInterface" "WaypointLayerInterface")
(JR.inheritStatics "PathFindingLayerInterface" "GameKeyEventSourceInterface")
(JR.inheritStatics "PathFindingLayerInterface" "GroupInterfaceCompositeInterface")
(JR.inheritStatics "PathFindingLayerInterface" "DestroyableInterface")


(JR.classPackage "PathFindingLayerInterface" "org.allbinary.game.layer")

