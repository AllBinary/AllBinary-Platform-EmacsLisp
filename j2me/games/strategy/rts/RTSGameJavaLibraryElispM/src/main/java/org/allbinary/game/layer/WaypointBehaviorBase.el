;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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

(defclass WaypointBehaviorBase (JObject)
  ((f_ownedWaypointList :initform nil)
   (f_waypointOverridesAttacking :initform nil)
   (f_waypoint :initform nil)
   (f_steeringVisitorList :initform nil)))

(JR.registerInterfaces (quote WaypointBehaviorBase) (quote (TickableInterface )))

    
(defun WaypointBehaviorBase.jnew_0 ()
  (let ((this (make-instance 'WaypointBehaviorBase)))
    (WaypointBehaviorBase.jinit_0 this)
    this))

(defun WaypointBehaviorBase.jinit_0 (this)
    
    (setf (slot-value this 'f_waypointOverridesAttacking) t)
    (setf (slot-value this 'f_waypoint) (WaypointBase.jstatic_NULL_WAYPOINT_BASE))
    (setf (slot-value this 'f_steeringVisitorList) (BasicArrayListD.jnew_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownedWaypointList) (BasicArrayListS.jnew_1 1))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this WaypointBehaviorBase) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getOwnedWaypointList_0) (cl-defgeneric jm_getOwnedWaypointList_0 (this)))
(cl-defmethod jm_getOwnedWaypointList_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ownedWaypointList)))))

    
(unless (fboundp 'jm_getWaypoint_0) (cl-defgeneric jm_getWaypoint_0 (this)))
(cl-defmethod jm_getWaypoint_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypoint)))))

    
(unless (fboundp 'jm_setWaypoint_1) (cl-defgeneric jm_setWaypoint_1 (this p1)))
(cl-defmethod jm_setWaypoint_1 ((this WaypointBehaviorBase) l_waypoint)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_waypoint) l_waypoint))))

    
(unless (fboundp 'jm_getSteeringVisitorList_0) (cl-defgeneric jm_getSteeringVisitorList_0 (this)))
(cl-defmethod jm_getSteeringVisitorList_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_steeringVisitorList)))))

    
(unless (fboundp 'jm_getMovementLogicAsString_0) (cl-defgeneric jm_getMovementLogicAsString_0 (this)))
(cl-defmethod jm_getMovementLogicAsString_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointListEmptyOrOnlyTargets_0) (cl-defgeneric jm_isWaypointListEmptyOrOnlyTargets_0 (this)))
(cl-defmethod jm_isWaypointListEmptyOrOnlyTargets_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isInSensorRange_2) (cl-defgeneric jm_isInSensorRange_2 (this p1 p2)))
(cl-defmethod jm_isInSensorRange_2 ((this WaypointBehaviorBase) l_layerInterface l_targetDistance)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentTargetLayerInterface_0) (cl-defgeneric jm_getCurrentTargetLayerInterface_0 (this)))
(cl-defmethod jm_getCurrentTargetLayerInterface_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentTargetingStateString_0) (cl-defgeneric jm_getCurrentTargetingStateString_0 (this)))
(cl-defmethod jm_getCurrentTargetingStateString_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isTrackingWaypoint_0) (cl-defgeneric jm_isTrackingWaypoint_0 (this)))
(cl-defmethod jm_isTrackingWaypoint_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentPathGeographicMapCellPosition_0) (cl-defgeneric jm_getCurrentPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getCurrentPathGeographicMapCellPosition_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCurrentGeographicMapCellHistory_0) (cl-defgeneric jm_getCurrentGeographicMapCellHistory_0 (this)))
(cl-defmethod jm_getCurrentGeographicMapCellHistory_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isWaypointOverridesAttacking_0) (cl-defgeneric jm_isWaypointOverridesAttacking_0 (this)))
(cl-defmethod jm_isWaypointOverridesAttacking_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_waypointOverridesAttacking)))))

    
(unless (fboundp 'jm_getNextUnvisitedPathGeographicMapCellPosition_0) (cl-defgeneric jm_getNextUnvisitedPathGeographicMapCellPosition_0 (this)))
(cl-defmethod jm_getNextUnvisitedPathGeographicMapCellPosition_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_needToMove_0) (cl-defgeneric jm_needToMove_0 (this)))
(cl-defmethod jm_needToMove_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setWaypointPathsList_1) (cl-defgeneric jm_setWaypointPathsList_1 (this p1)))
(cl-defmethod jm_setWaypointPathsList_1 ((this WaypointBehaviorBase) l_waypointPathsList)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWaypointPathsList_0) (cl-defgeneric jm_getWaypointPathsList_0 (this)))
(cl-defmethod jm_getWaypointPathsList_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTarget_1) (cl-defgeneric jm_setTarget_1 (this p1)))
(cl-defmethod jm_setTarget_1 ((this WaypointBehaviorBase) l_layerInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setTargetWithDistance_2) (cl-defgeneric jm_setTargetWithDistance_2 (this p1 p2)))
(cl-defmethod jm_setTargetWithDistance_2 ((this WaypointBehaviorBase) l_layerInterface l_anotherTargetDistance)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_clearTarget_0) (cl-defgeneric jm_clearTarget_0 (this)))
(cl-defmethod jm_clearTarget_0 ((this WaypointBehaviorBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_updatePathOnTargetMove_1) (cl-defgeneric jm_updatePathOnTargetMove_1 (this p1)))
(cl-defmethod jm_updatePathOnTargetMove_1 ((this WaypointBehaviorBase) l_reason)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "WaypointBehaviorBase" "TickableInterface")


(JR.classPackage "WaypointBehaviorBase" "org.allbinary.game.layer")

