;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer.waypoint.event

(defclass WaypointEventHandler (BasicEventHandler)
  ())

    
(defun WaypointEventHandler.jnew_0 ()
  (let ((this (make-instance 'WaypointEventHandler)))
    (WaypointEventHandler.jinit_0 this)
    this))

(defun WaypointEventHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this WaypointEventHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_waypointEventListenerInterface)
    (cl-block jreturn
        (setf l_waypointEventListenerInterface l_eventListenerInterface)
        (jm_onWaypointEvent_1 l_waypointEventListenerInterface l_eventObject)))))
(JR.inheritStatics "WaypointEventHandler" "BasicEventHandler")


(JR.classPackage "WaypointEventHandler" "org.allbinary.game.layer.waypoint.event")

