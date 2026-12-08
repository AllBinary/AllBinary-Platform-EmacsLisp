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
;;;; package org.allbinary.view.event

(defclass ViewPositionEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote ViewPositionEventListenerInterface) (quote (EventListenerInterface )))

(defun ViewPositionEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'ViewPositionEventListenerInterface)))
    (ViewPositionEventListenerInterface.jinit_0 this)
    this))

(defun ViewPositionEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onChangeEvent_1) (cl-defgeneric jm_onChangeEvent_1 (this p1)))
(cl-defmethod jm_onChangeEvent_1 ((this ViewPositionEventListenerInterface) l_layerManagerEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onChangeEvent")))
(JR.inheritStatics "ViewPositionEventListenerInterface" "EventListenerInterface")


(JR.classPackage "ViewPositionEventListenerInterface" "org.allbinary.view.event")

