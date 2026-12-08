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

(defclass LayerManagerEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote LayerManagerEventListenerInterface) (quote (EventListenerInterface )))

(defun LayerManagerEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'LayerManagerEventListenerInterface)))
    (LayerManagerEventListenerInterface.jinit_0 this)
    this))

(defun LayerManagerEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onCreateLayerManagerEvent_1) (cl-defgeneric jm_onCreateLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onCreateLayerManagerEvent_1 ((this LayerManagerEventListenerInterface) l_layerManagerEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onCreateLayerManagerEvent")))

    
(unless (fboundp 'jm_onDeleteLayerManagerEvent_1) (cl-defgeneric jm_onDeleteLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onDeleteLayerManagerEvent_1 ((this LayerManagerEventListenerInterface) l_layerManagerEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onDeleteLayerManagerEvent")))
(JR.inheritStatics "LayerManagerEventListenerInterface" "EventListenerInterface")


(JR.classPackage "LayerManagerEventListenerInterface" "org.allbinary.layer.event")

