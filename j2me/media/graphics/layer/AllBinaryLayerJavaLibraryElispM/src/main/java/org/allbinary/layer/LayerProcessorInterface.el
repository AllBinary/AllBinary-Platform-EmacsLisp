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
;;;; package org.allbinary.layer

(defclass LayerProcessorInterface (JObject)
  ())

(JR.registerInterfaces (quote LayerProcessorInterface) (quote (BasicLayerProcessorInterface )))

(defun LayerProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'LayerProcessorInterface)))
    (LayerProcessorInterface.jinit_0 this)
    this))

(defun LayerProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLayerManager_0) (cl-defgeneric jm_getLayerManager_0 (this)))
(cl-defmethod jm_getLayerManager_0 ((this LayerProcessorInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLayerManager")))

    
(unless (fboundp 'jm_processAt_3) (cl-defgeneric jm_processAt_3 (this p1 p2 p3)))
(cl-defmethod jm_processAt_3 ((this LayerProcessorInterface) l_allBinaryLayerManager l_layerInterface l_index)
  (JR.throw (JR.newException "AbstractMethodError" "processAt")))

    
(unless (fboundp 'jm_isProcessorLayer_1) (cl-defgeneric jm_isProcessorLayer_1 (this p1)))
(cl-defmethod jm_isProcessorLayer_1 ((this LayerProcessorInterface) l_layerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "isProcessorLayer")))
(JR.inheritStatics "LayerProcessorInterface" "BasicLayerProcessorInterface")


(JR.classPackage "LayerProcessorInterface" "org.allbinary.layer")

