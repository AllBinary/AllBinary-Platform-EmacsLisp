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
;;;; package org.allbinary.game.layer.pickup

(defclass CountedPickedUpLayerInterfaceFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote CountedPickedUpLayerInterfaceFactoryInterface) (quote (PickedUpLayerInterfaceFactoryInterface LayerInterfaceFactoryInterface )))

(defun CountedPickedUpLayerInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'CountedPickedUpLayerInterfaceFactoryInterface)))
    (CountedPickedUpLayerInterfaceFactoryInterface.jinit_0 this)
    this))

(defun CountedPickedUpLayerInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this CountedPickedUpLayerInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this CountedPickedUpLayerInterfaceFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTotal")))
(JR.inheritStatics "CountedPickedUpLayerInterfaceFactoryInterface" "PickedUpLayerInterfaceFactoryInterface")
(JR.inheritStatics "CountedPickedUpLayerInterfaceFactoryInterface" "LayerInterfaceFactoryInterface")


(JR.classPackage "CountedPickedUpLayerInterfaceFactoryInterface" "org.allbinary.game.layer.pickup")

