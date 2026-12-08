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

(defclass WaypointPathRunnableBase (JObject)
  ((f_layerDistanceUtil :initform nil)
   (f_pathFindingLayer :initform nil)
   (f_targetPathFindingLayer :initform nil)
   (f_priorityP :initform 0)
   (f_runningP :initform nil)))

(JR.registerInterfaces (quote WaypointPathRunnableBase) (quote (RunnableInterface PriorityRunnable )))

(defun WaypointPathRunnableBase.jnew_0 ()
  (let ((this (make-instance 'WaypointPathRunnableBase)))
    (WaypointPathRunnableBase.jinit_0 this)
    this))

(defun WaypointPathRunnableBase.jinit_0 (this)
    (setf (slot-value this 'f_layerDistanceUtil) (LayerDistanceUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathFindingLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_targetPathFindingLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER))
    (setf (slot-value this 'f_priorityP) (Integer.jstatic_MAX_VALUE))
    
  this)

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_runningP)))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this WaypointPathRunnableBase) l_isRunning)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runningP) l_isRunning))))

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this WaypointPathRunnableBase) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setTargetLayer_1) (cl-defgeneric jm_setTargetLayer_1 (this p1)))
(cl-defmethod jm_setTargetLayer_1 ((this WaypointPathRunnableBase) l_waypointLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_targetPathFindingLayer) l_waypointLayer)
        (jm_setPriority_0 this))))

    
(unless (fboundp 'jm_setPriority_0) (cl-defgeneric jm_setPriority_0 (this)))
(cl-defmethod jm_setPriority_0 ((this WaypointPathRunnableBase))
  (let (l_pathFindingLayer l_targetLayer l_distance l_distanceCategory)
    (cl-block jreturn
        (setf l_pathFindingLayer (JR.lexicalField this 'f_pathFindingLayer))
        (setf l_targetLayer (JR.lexicalField this 'f_targetPathFindingLayer))
        (if (not (null l_targetLayer))
            (progn
            (setf l_distance (jm_getDistance_2 (JR.lexicalField this 'f_layerDistanceUtil) l_targetLayer l_pathFindingLayer))
            (setf l_distanceCategory (JR.idiv l_distance 70))
            (setf (JR.lexicalField this 'f_priorityP) l_distanceCategory))))))

    
(unless (fboundp 'jm_getTargetLayer_0) (cl-defgeneric jm_getTargetLayer_0 (this)))
(cl-defmethod jm_getTargetLayer_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_targetPathFindingLayer)))))

    
(unless (fboundp 'jm_setUnitLayer_1) (cl-defgeneric jm_setUnitLayer_1 (this p1)))
(cl-defmethod jm_setUnitLayer_1 ((this WaypointPathRunnableBase) l_unitLayer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pathFindingLayer) l_unitLayer))))

    
(unless (fboundp 'jm_getPriority_0) (cl-defgeneric jm_getPriority_0 (this)))
(cl-defmethod jm_getPriority_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_priorityP)))))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this WaypointPathRunnableBase))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "WaypointPathRunnableBase" "RunnableInterface")
(JR.inheritStatics "WaypointPathRunnableBase" "PriorityRunnable")


(JR.classPackage "WaypointPathRunnableBase" "org.allbinary.game.layer")

