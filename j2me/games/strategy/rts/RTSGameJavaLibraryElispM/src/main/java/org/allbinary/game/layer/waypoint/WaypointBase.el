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
;;;; package org.allbinary.game.layer.waypoint

(defclass WaypointBase (JObject)
  ((f_connectedWaypointList :initform nil)
   (f_sound :initform nil)
   (f_allBinaryGameLayerManagerP :initform nil)))

(JR.registerInterfaces (quote WaypointBase) (quote (EventListenerInterface )))

(defvar WaypointBase.jcell_NULL_WAYPOINT_BASE :jnone)
(defun WaypointBase.jstatic_NULL_WAYPOINT_BASE ()
  (when (eq WaypointBase.jcell_NULL_WAYPOINT_BASE :jnone) (setq WaypointBase.jcell_NULL_WAYPOINT_BASE nil) (setq WaypointBase.jcell_NULL_WAYPOINT_BASE (WaypointBase.jnew_1 (NoSound.jm_getInstance_0))))
  WaypointBase.jcell_NULL_WAYPOINT_BASE)
(defun WaypointBase.jset_NULL_WAYPOINT_BASE (value) (setq WaypointBase.jcell_NULL_WAYPOINT_BASE value))
(gv-define-simple-setter WaypointBase.jstatic_NULL_WAYPOINT_BASE WaypointBase.jset_NULL_WAYPOINT_BASE)

    
(defun WaypointBase.jnew_1 (l_sound)
  (let ((this (make-instance 'WaypointBase)))
    (WaypointBase.jinit_1 this l_sound)
    this))

(defun WaypointBase.jinit_1 (this l_sound)
    (setf (slot-value this 'f_connectedWaypointList) (BasicArrayListD.jnew_0))
    
    (setf (slot-value this 'f_allBinaryGameLayerManagerP) (AllBinaryGameLayerManager.jm_getNullInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sound) l_sound)))
  this)

    
(unless (fboundp 'jm_getSound_0) (cl-defgeneric jm_getSound_0 (this)))
(cl-defmethod jm_getSound_0 ((this WaypointBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sound)))))

    
(unless (fboundp 'jm_setAllBinaryGameLayerManager_1) (cl-defgeneric jm_setAllBinaryGameLayerManager_1 (this p1)))
(cl-defmethod jm_setAllBinaryGameLayerManager_1 ((this WaypointBase) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameLayerManagerP) l_allBinaryGameLayerManager))))

    
(unless (fboundp 'jm_getConnectedWaypointList_0) (cl-defgeneric jm_getConnectedWaypointList_0 (this)))
(cl-defmethod jm_getConnectedWaypointList_0 ((this WaypointBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_connectedWaypointList)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this WaypointBase) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_getPathFindingInfo_1) (cl-defgeneric jm_getPathFindingInfo_1 (this p1)))
(cl-defmethod jm_getPathFindingInfo_1 ((this WaypointBase) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsList_3) (cl-defgeneric jm_getPathsList_3 (this p1 p2 p3)))
(cl-defmethod jm_getPathsList_3 ((this WaypointBase) l_geographicMapCellPosition l_pathFindingInfo l_multipassState)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsListRunnable_1) (cl-defgeneric jm_getPathsListRunnable_1 (this p1)))
(cl-defmethod jm_getPathsListRunnable_1 ((this WaypointBase) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPathsListFromCacheOnly_1) (cl-defgeneric jm_getPathsListFromCacheOnly_1 (this p1)))
(cl-defmethod jm_getPathsListFromCacheOnly_1 ((this WaypointBase) l_geographicMapCellPosition)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this WaypointBase) l_unitLayer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this WaypointBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this WaypointBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "WaypointBase" "EventListenerInterface")


(JR.classPackage "WaypointBase" "org.allbinary.game.layer.waypoint")

