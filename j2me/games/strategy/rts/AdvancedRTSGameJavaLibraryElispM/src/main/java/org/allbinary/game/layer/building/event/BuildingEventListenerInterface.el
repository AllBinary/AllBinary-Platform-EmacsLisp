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
;;;; package org.allbinary.game.layer.building.event

(defclass BuildingEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote BuildingEventListenerInterface) (quote (EventListenerInterface )))

(defun BuildingEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'BuildingEventListenerInterface)))
    (BuildingEventListenerInterface.jinit_0 this)
    this))

(defun BuildingEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onBuildingEvent_1) (cl-defgeneric jm_onBuildingEvent_1 (this p1)))
(cl-defmethod jm_onBuildingEvent_1 ((this BuildingEventListenerInterface) l_event)
  (JR.throw (JR.newException "AbstractMethodError" "onBuildingEvent")))
(JR.inheritStatics "BuildingEventListenerInterface" "EventListenerInterface")


(JR.classPackage "BuildingEventListenerInterface" "org.allbinary.game.layer.building.event")

