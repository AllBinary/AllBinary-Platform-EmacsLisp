;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.game.terrain

(defclass TerrainEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote TerrainEventListenerInterface) (quote (EventListenerInterface )))

(defun TerrainEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'TerrainEventListenerInterface)))
    (TerrainEventListenerInterface.jinit_0 this)
    this))

(defun TerrainEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onTerrainEvent_1) (cl-defgeneric jm_onTerrainEvent_1 (this p1)))
(cl-defmethod jm_onTerrainEvent_1 ((this TerrainEventListenerInterface) l_trackingEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onTerrainEvent")))
(JR.inheritStatics "TerrainEventListenerInterface" "EventListenerInterface")


(JR.classPackage "TerrainEventListenerInterface" "org.allbinary.game.terrain")

