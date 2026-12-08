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

(defclass LayerManagerEventListener (JObject)
  ())

(JR.registerInterfaces (quote LayerManagerEventListener) (quote (LayerManagerEventListenerInterface )))

(defun LayerManagerEventListener.jnew_0 ()
  (let ((this (make-instance 'LayerManagerEventListener)))
    (LayerManagerEventListener.jinit_0 this)
    this))

(defun LayerManagerEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this LayerManagerEventListener) l_eventObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onCreateLayerManagerEvent_1) (cl-defgeneric jm_onCreateLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onCreateLayerManagerEvent_1 ((this LayerManagerEventListener) l_layerManagerEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onDeleteLayerManagerEvent_1) (cl-defgeneric jm_onDeleteLayerManagerEvent_1 (this p1)))
(cl-defmethod jm_onDeleteLayerManagerEvent_1 ((this LayerManagerEventListener) l_layerManagerEvent)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "LayerManagerEventListener" "LayerManagerEventListenerInterface")


(JR.classPackage "LayerManagerEventListener" "org.allbinary.layer.event")

