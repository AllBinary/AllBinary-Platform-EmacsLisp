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
;;;; package org.allbinary.bounds.event

(defclass BoundsChangeEventListener (JObject)
  ())

(JR.registerInterfaces (quote BoundsChangeEventListener) (quote (EventListenerInterface )))

(defun BoundsChangeEventListener.jnew_0 ()
  (let ((this (make-instance 'BoundsChangeEventListener)))
    (BoundsChangeEventListener.jinit_0 this)
    this))

(defun BoundsChangeEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onBoundsChangeEvent_1) (cl-defgeneric jm_onBoundsChangeEvent_1 (this p1)))
(cl-defmethod jm_onBoundsChangeEvent_1 ((this BoundsChangeEventListener) l_boundsChangeEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onBoundsChangeEvent")))
(JR.inheritStatics "BoundsChangeEventListener" "EventListenerInterface")


(JR.classPackage "BoundsChangeEventListener" "org.allbinary.bounds.event")

