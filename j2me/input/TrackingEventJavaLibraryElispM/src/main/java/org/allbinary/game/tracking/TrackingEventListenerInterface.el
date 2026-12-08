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
;;;; package org.allbinary.game.tracking

(defclass TrackingEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote TrackingEventListenerInterface) (quote (EventListenerInterface )))

(defun TrackingEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'TrackingEventListenerInterface)))
    (TrackingEventListenerInterface.jinit_0 this)
    this))

(defun TrackingEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onMovement_1) (cl-defgeneric jm_onMovement_1 (this p1)))
(cl-defmethod jm_onMovement_1 ((this TrackingEventListenerInterface) l_trackingEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onMovement")))
(JR.inheritStatics "TrackingEventListenerInterface" "EventListenerInterface")


(JR.classPackage "TrackingEventListenerInterface" "org.allbinary.game.tracking")

