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
;;;; package org.allbinary.logic.util.event

(defclass EventListenerInterface (JObject)
  ())

(defun EventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'EventListenerInterface)))
    (EventListenerInterface.jinit_0 this)
    this))

(defun EventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this EventListenerInterface) l_eventObject)
  (JR.throw (JR.newException "AbstractMethodError" "onEvent")))


(JR.classPackage "EventListenerInterface" "org.allbinary.logic.util.event")

