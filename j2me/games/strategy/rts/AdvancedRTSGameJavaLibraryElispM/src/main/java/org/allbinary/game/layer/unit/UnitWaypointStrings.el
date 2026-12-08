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
;;;; package org.allbinary.game.layer.unit

(defclass UnitWaypointStrings (JObject)
  ((f_PATHING :initform nil)
   (f_WANDERING :initform nil)
   (f_THINKING :initform nil)
   (f_THINKING_ABOUT_TARGET :initform nil)
   (f_TARGET :initform nil)
   (f_KILL :initform nil)
   (f_STOP :initform nil)
   (f_WAYPOINT_DESTROYED_SHORT :initform nil)
   (f_WAYPOINT_DESTROYED :initform nil)
   (f_ALL_VISITED_SHORT :initform nil)
   (f_ALL_VISITED :initform nil)
   (f_ALREADY_THERE_SHORT :initform nil)
   (f_ALREADY_THERE :initform nil)
   (f_NEXT_PATH_NODE :initform nil)
   (f__ALL_VISITED_SHORT :initform nil)
   (f__ALREADY_THERE_SHORT :initform nil)
   (f_VISITED_MOST_OF_THE_PATH :initform nil)
   (f_RETURNING_AS_WAYPOINT_PATH_LIST :initform nil)))

(defvar UnitWaypointStrings.jcell_instance :jnone)
(defun UnitWaypointStrings.jstatic_instance ()
  (when (eq UnitWaypointStrings.jcell_instance :jnone) (setq UnitWaypointStrings.jcell_instance nil) (setq UnitWaypointStrings.jcell_instance (UnitWaypointStrings.jnew_0)))
  UnitWaypointStrings.jcell_instance)
(defun UnitWaypointStrings.jset_instance (value) (setq UnitWaypointStrings.jcell_instance value))
(gv-define-simple-setter UnitWaypointStrings.jstatic_instance UnitWaypointStrings.jset_instance)

(defun UnitWaypointStrings.jnew_0 ()
  (let ((this (make-instance 'UnitWaypointStrings)))
    (UnitWaypointStrings.jinit_0 this)
    this))

(defun UnitWaypointStrings.jinit_0 (this)
    (setf (slot-value this 'f_PATHING) "Pathing")
    (setf (slot-value this 'f_WANDERING) "Order?")
    (setf (slot-value this 'f_THINKING) "Thinking")
    (setf (slot-value this 'f_THINKING_ABOUT_TARGET) "Hmmm")
    (setf (slot-value this 'f_TARGET) "Target")
    (setf (slot-value this 'f_KILL) "Kill!")
    (setf (slot-value this 'f_STOP) "Stop")
    (setf (slot-value this 'f_WAYPOINT_DESTROYED_SHORT) "Uh Oh")
    (setf (slot-value this 'f_WAYPOINT_DESTROYED) "Waypoint Destroyed")
    (setf (slot-value this 'f_ALL_VISITED_SHORT) "Arrived")
    (setf (slot-value this 'f_ALL_VISITED) "All Visited")
    (setf (slot-value this 'f_ALREADY_THERE_SHORT) "Again?")
    (setf (slot-value this 'f_ALREADY_THERE) "Already There")
    (setf (slot-value this 'f_NEXT_PATH_NODE) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT) " Path Node"))
    (setf (slot-value this 'f__ALL_VISITED_SHORT) " Arrived")
    (setf (slot-value this 'f__ALREADY_THERE_SHORT) " Again?")
    (setf (slot-value this 'f_VISITED_MOST_OF_THE_PATH) " visited most of the path")
    (setf (slot-value this 'f_RETURNING_AS_WAYPOINT_PATH_LIST) " returning as waypointPathsList was runningWaypointPathList")
  this)

    
(defun UnitWaypointStrings.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UnitWaypointStrings.jstatic_instance)))))


(JR.classPackage "UnitWaypointStrings" "org.allbinary.game.layer.unit")

