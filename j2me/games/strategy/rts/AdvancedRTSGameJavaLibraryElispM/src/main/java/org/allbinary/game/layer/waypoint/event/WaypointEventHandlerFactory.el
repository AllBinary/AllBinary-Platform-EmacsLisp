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
;;;; package org.allbinary.game.layer.waypoint.event

(defclass WaypointEventHandlerFactory (JObject)
  ())

(defvar WaypointEventHandlerFactory.jcell_eventHandlerArray :jnone)
(defun WaypointEventHandlerFactory.jstatic_eventHandlerArray ()
  (when (eq WaypointEventHandlerFactory.jcell_eventHandlerArray :jnone) (setq WaypointEventHandlerFactory.jcell_eventHandlerArray nil) (setq WaypointEventHandlerFactory.jcell_eventHandlerArray (vector (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0) (WaypointEventHandler.jnew_0))))
  WaypointEventHandlerFactory.jcell_eventHandlerArray)
(defun WaypointEventHandlerFactory.jset_eventHandlerArray (value) (setq WaypointEventHandlerFactory.jcell_eventHandlerArray value))
(gv-define-simple-setter WaypointEventHandlerFactory.jstatic_eventHandlerArray WaypointEventHandlerFactory.jset_eventHandlerArray)

(defun WaypointEventHandlerFactory.jnew_0 ()
  (let ((this (make-instance 'WaypointEventHandlerFactory)))
    (WaypointEventHandlerFactory.jinit_0 this)
    this))

(defun WaypointEventHandlerFactory.jinit_0 (this)
  this)

    
(defun WaypointEventHandlerFactory.jm_getInstance_1 (l_groupInterface)
  (let (l_groupId)
    (cl-block jreturn
        (setf l_groupId (JR.i32 (jm_getGroupId_0 l_groupInterface)))
        (cl-return-from jreturn (aref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) l_groupId)))))

    
(defun WaypointEventHandlerFactory.jm_removeAll_0 ()
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (JR.i32 (- (length (WaypointEventHandlerFactory.jstatic_eventHandlerArray)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (jm_removeAllListeners_0 (aref (WaypointEventHandlerFactory.jstatic_eventHandlerArray) l_index)))
                (setf l_index (JR.i32 (- l_index 1)))))))))


(JR.classPackage "WaypointEventHandlerFactory" "org.allbinary.game.layer.waypoint.event")

