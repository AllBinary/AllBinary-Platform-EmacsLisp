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

(defclass WaypointEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote WaypointEventListenerInterface) (quote (EventListenerInterface )))

(defun WaypointEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'WaypointEventListenerInterface)))
    (WaypointEventListenerInterface.jinit_0 this)
    this))

(defun WaypointEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onWaypointEvent_1) (cl-defgeneric jm_onWaypointEvent_1 (this p1)))
(cl-defmethod jm_onWaypointEvent_1 ((this WaypointEventListenerInterface) l_event)
  (JR.throw (JR.newException "AbstractMethodError" "onWaypointEvent")))
(JR.inheritStatics "WaypointEventListenerInterface" "EventListenerInterface")


(JR.classPackage "WaypointEventListenerInterface" "org.allbinary.game.layer.waypoint.event")

