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
;;;; package org.allbinary.layer.event

(defclass ScrollMapEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote ScrollMapEventListenerInterface) (quote (EventListenerInterface )))

(defun ScrollMapEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'ScrollMapEventListenerInterface)))
    (ScrollMapEventListenerInterface.jinit_0 this)
    this))

(defun ScrollMapEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onMoveEvent_1) (cl-defgeneric jm_onMoveEvent_1 (this p1)))
(cl-defmethod jm_onMoveEvent_1 ((this ScrollMapEventListenerInterface) l_layerManagerEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onMoveEvent")))
(JR.inheritStatics "ScrollMapEventListenerInterface" "EventListenerInterface")


(JR.classPackage "ScrollMapEventListenerInterface" "org.allbinary.layer.event")

