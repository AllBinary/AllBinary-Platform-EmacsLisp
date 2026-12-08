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

(defclass WaypointPathRunnable (WaypointPathRunnableBase)
  ((f_logUtil :initform nil)))

    
(defun WaypointPathRunnable.jnew_0 ()
  (let ((this (make-instance 'WaypointPathRunnable)))
    (WaypointPathRunnable.jinit_0 this)
    this))

(defun WaypointPathRunnable.jinit_0 (this)
  (JR.superInit "WaypointPathRunnableBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this WaypointPathRunnable))
  (let (l_waypointBehavior l_geographicMapCellPosition l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_start_1 (jm_getWaypointRunnableLogHelper_0 (JR.lexicalField this 'f_pathFindingLayer)) (JR.lexicalField this 'f_pathFindingLayer))
            (setf l_waypointBehavior (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (if (null l_geographicMapCellPosition)
                (progn
                (JR.throw (JR.newException "Exception" "Should never be running here"))))
            (jm_setWaypointPathsList_1 l_waypointBehavior (jm_getPathsListRunnable_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_targetPathFindingLayer))) l_geographicMapCellPosition))
            (jm_end_1 (jm_getWaypointRunnableLogHelper_0 (JR.lexicalField this 'f_pathFindingLayer)) (JR.lexicalField this 'f_pathFindingLayer))
            (Thread.jm_sleep_1 (JR.i64 (+ 15 (JR.i32 (* (JR.lexicalField this 'f_priorityP) 2)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e)
            (jm_setRunning_1 this nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this WaypointPathRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "WaypointPathRunnable" "WaypointPathRunnableBase")


(JR.classPackage "WaypointPathRunnable" "org.allbinary.game.layer")

