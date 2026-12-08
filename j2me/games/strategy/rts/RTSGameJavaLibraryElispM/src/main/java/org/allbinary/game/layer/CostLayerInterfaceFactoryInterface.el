;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass CostLayerInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote CostLayerInterfaceFactoryInterface) (quote (LayerInterfaceFactoryInterface )))

(defun CostLayerInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'CostLayerInterfaceFactoryInterface)))
    (CostLayerInterfaceFactoryInterface.jinit_0 this)
    this))

(defun CostLayerInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCost_0) (cl-defgeneric jm_getCost_0 (this)))
(cl-defmethod jm_getCost_0 ((this CostLayerInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCost")))
(JR.inheritStatics "CostLayerInterfaceFactoryInterface" "LayerInterfaceFactoryInterface")


(JR.classPackage "CostLayerInterfaceFactoryInterface" "org.allbinary.game.layer")

