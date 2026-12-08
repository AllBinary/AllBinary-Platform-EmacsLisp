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

(defclass MultipassWaypointPathRunnable (WaypointPathRunnableBase)
  ((f_logUtil :initform nil)
   (f_basicArrayListUtil :initform nil)
   (f_multipassState :initform nil)
   (f_done :initform nil)
   (f_list :initform nil)
   (f_pathFindingInfo :initform nil)
   (f_FIRST_RUNNABLE :initform nil)
   (f_SECOND_RUNNABLE :initform nil)
   (f_END_RUNNABLE :initform nil)
   (f_ALREADY_ENDED_RUNNABLE :initform nil)
   (f_currentPassRunnable :initform nil)))

(defclass MultipassWaypointPathRunnable_FirstRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_FirstRunnable.jnew_1 (l_multipassWaypointPathRunnable)
  (let ((this (make-instance 'MultipassWaypointPathRunnable_FirstRunnable)))
    (JR.rememberOuter this)
    (MultipassWaypointPathRunnable_FirstRunnable.jinit_1 this l_multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_FirstRunnable.jinit_1 (this l_multipassWaypointPathRunnable)
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_multipassWaypointPathRunnable) l_multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this MultipassWaypointPathRunnable_FirstRunnable))
  (let ()
    (cl-block jreturn
            (jm_processFirstRunnable_0 (JR.lexicalField this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_FirstRunnable" "ARunnable")


;    private boolean first = true;
(defclass MultipassWaypointPathRunnable_SecondRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_SecondRunnable.jnew_1 (l_multipassWaypointPathRunnable)
  (let ((this (make-instance 'MultipassWaypointPathRunnable_SecondRunnable)))
    (JR.rememberOuter this)
    (MultipassWaypointPathRunnable_SecondRunnable.jinit_1 this l_multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_SecondRunnable.jinit_1 (this l_multipassWaypointPathRunnable)
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_multipassWaypointPathRunnable) l_multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this MultipassWaypointPathRunnable_SecondRunnable))
  (let ()
    (cl-block jreturn
            (jm_processSecondRunnable_0 (JR.lexicalField this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_SecondRunnable" "ARunnable")


(defclass MultipassWaypointPathRunnable_EndRunnable (ARunnable)
  ((f_multipassWaypointPathRunnable :initform nil)))

        
(defun MultipassWaypointPathRunnable_EndRunnable.jnew_1 (l_multipassWaypointPathRunnable)
  (let ((this (make-instance 'MultipassWaypointPathRunnable_EndRunnable)))
    (JR.rememberOuter this)
    (MultipassWaypointPathRunnable_EndRunnable.jinit_1 this l_multipassWaypointPathRunnable)
    this))

(defun MultipassWaypointPathRunnable_EndRunnable.jinit_1 (this l_multipassWaypointPathRunnable)
  (JR.superInit "ARunnable" 0 this)
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_multipassWaypointPathRunnable) l_multipassWaypointPathRunnable)))
  this)

        
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this MultipassWaypointPathRunnable_EndRunnable))
  (let ()
    (cl-block jreturn
            (jm_processEndRunnable_0 (JR.lexicalField this 'f_multipassWaypointPathRunnable)))))
(JR.inheritStatics "MultipassWaypointPathRunnable_EndRunnable" "ARunnable")


    
(defun MultipassWaypointPathRunnable.jnew_0 ()
  (let ((this (make-instance 'MultipassWaypointPathRunnable)))
    (MultipassWaypointPathRunnable.jinit_0 this)
    this))

(defun MultipassWaypointPathRunnable.jinit_0 (this)
  (JR.superInit "WaypointPathRunnableBase" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_multipassState) (MultipassState.jnew_0))
    (setf (slot-value this 'f_done) nil)
    (setf (slot-value this 'f_list) (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))
    (setf (slot-value this 'f_pathFindingInfo) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_FIRST_RUNNABLE) (let ((*JR.enclosingInstance* this)) (MultipassWaypointPathRunnable_FirstRunnable.jnew_1 this)))
    (setf (slot-value this 'f_SECOND_RUNNABLE) (let ((*JR.enclosingInstance* this)) (MultipassWaypointPathRunnable_SecondRunnable.jnew_1 this)))
    (setf (slot-value this 'f_END_RUNNABLE) (let ((*JR.enclosingInstance* this)) (MultipassWaypointPathRunnable_EndRunnable.jnew_1 this)))
    (setf (slot-value this 'f_ALREADY_ENDED_RUNNABLE) (let ((janon (make-instance 'JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) 
  (let ()
    (cl-block jreturn
            (JR.throw (JR.newException "RuntimeException"))))))) (JR.superInit "ARunnable" 0 janon ) janon))
    (setf (slot-value this 'f_currentPassRunnable) (JR.lexicalField this 'f_FIRST_RUNNABLE))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this MultipassWaypointPathRunnable) l_isRunning)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runningP) l_isRunning)
        (if (JR.lexicalField this 'f_runningP)
            (progn
            (jm_reset_0 this)
            (setf (JR.lexicalField this 'f_done) nil))))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this MultipassWaypointPathRunnable))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (jm_run_0 (JR.lexicalField this 'f_currentPassRunnable))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e)
            (jm_setRunning_1 this nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_reset2_0) (cl-defgeneric jm_reset2_0 (this)))
(cl-defmethod jm_reset2_0 ((this MultipassWaypointPathRunnable))
  (let ()
    (cl-block jreturn
        (setf (slot-value (JR.lexicalField this 'f_multipassState) 'f_step) 0)
        (setf (slot-value (JR.lexicalField this 'f_multipassState) 'f_iteration) 0)
        (setf (slot-value (JR.lexicalField this 'f_multipassState) 'f_iteration2) 0)
        (setf (JR.lexicalField this 'f_pathFindingInfo) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))))

    
(unless (fboundp 'jm_finish_0) (cl-defgeneric jm_finish_0 (this)))
(cl-defmethod jm_finish_0 ((this MultipassWaypointPathRunnable))
  (let ()
    (cl-block jreturn
        (jm_reset2_0 this)
        (setf (JR.lexicalField this 'f_currentPassRunnable) (JR.lexicalField this 'f_ALREADY_ENDED_RUNNABLE))
        (setf (JR.lexicalField this 'f_done) t))))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this MultipassWaypointPathRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_done)))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this MultipassWaypointPathRunnable))
  (let ()
    (cl-block jreturn
        (jm_reset2_0 this)
        (setf (JR.lexicalField this 'f_currentPassRunnable) (JR.lexicalField this 'f_FIRST_RUNNABLE))
        (setf (JR.lexicalField this 'f_done) nil))))

    
(unless (fboundp 'jm_processFirstRunnable_0) (cl-defgeneric jm_processFirstRunnable_0 (this)))
(cl-defmethod jm_processFirstRunnable_0 ((this MultipassWaypointPathRunnable))
  (let (l_geographicMapCellPosition l_localPathFindingInfo l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_start_1 (jm_getWaypointRunnableLogHelper_0 (JR.lexicalField this 'f_pathFindingLayer)) (JR.lexicalField this 'f_pathFindingLayer))
            (jm_reset2_0 this)
            (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (if (null l_geographicMapCellPosition)
                (progn
                (JR.throw (JR.newException "Exception" "Should never be running here"))))
            (setf (JR.lexicalField this 'f_pathFindingInfo) (jm_getPathFindingInfo_1 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_targetPathFindingLayer))) l_geographicMapCellPosition))
            (setf l_localPathFindingInfo (JR.lexicalField this 'f_pathFindingInfo))
            (setf (JR.lexicalField this 'f_list) (jm_getPathsList_3 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_targetPathFindingLayer))) l_geographicMapCellPosition l_localPathFindingInfo (JR.lexicalField this 'f_multipassState)))
            (if (not (eq (JR.lexicalField this 'f_list) (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))
                (progn
                (jm_run_0 (JR.lexicalField this 'f_END_RUNNABLE)))
                (progn
                (setf (JR.lexicalField this 'f_currentPassRunnable) (JR.lexicalField this 'f_SECOND_RUNNABLE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e)
            (jm_setRunning_1 this nil)
            (jm_finish_0 this))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processSecondRunnable_0) (cl-defgeneric jm_processSecondRunnable_0 (this)))
(cl-defmethod jm_processSecondRunnable_0 ((this MultipassWaypointPathRunnable))
  (let (l_geographicMapCellPosition l_localPathFindingInfo l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_geographicMapCellPosition (jm_getCurrentGeographicMapCellPosition_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (setf l_localPathFindingInfo (JR.lexicalField this 'f_pathFindingInfo))
            (setf (JR.lexicalField this 'f_list) (jm_getPathsList_3 (jm_getWaypoint_0 (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_targetPathFindingLayer))) l_geographicMapCellPosition l_localPathFindingInfo (JR.lexicalField this 'f_multipassState)))
            (if (not (eq (JR.lexicalField this 'f_list) (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil))))
                (progn
                (jm_run_0 (JR.lexicalField this 'f_END_RUNNABLE))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e)
            (jm_setRunning_1 this nil)
            (jm_finish_0 this))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processEndRunnable_0) (cl-defgeneric jm_processEndRunnable_0 (this)))
(cl-defmethod jm_processEndRunnable_0 ((this MultipassWaypointPathRunnable))
  (let (l_waypointBehavior l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_waypointBehavior (jm_getWaypointBehavior_0 (JR.lexicalField this 'f_pathFindingLayer)))
            (jm_setWaypointPathsList_1 l_waypointBehavior (JR.lexicalField this 'f_list))
            (jm_end_1 (jm_getWaypointRunnableLogHelper_0 (JR.lexicalField this 'f_pathFindingLayer)) (JR.lexicalField this 'f_pathFindingLayer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e)
            (jm_setRunning_1 this nil))) (t (signal (car jcaught) (cdr jcaught))))))
        (jm_finish_0 this))))
(JR.inheritStatics "MultipassWaypointPathRunnable" "WaypointPathRunnableBase")


(JR.classPackage "MultipassWaypointPathRunnable" "org.allbinary.game.layer")

(defclass JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_game_layer_MultipassWaypointPathRunnable_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

