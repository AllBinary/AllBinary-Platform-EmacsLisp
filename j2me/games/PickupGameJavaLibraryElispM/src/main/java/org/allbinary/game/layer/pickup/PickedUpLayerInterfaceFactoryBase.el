;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass PickedUpLayerInterfaceFactoryBase (JObject)
  ())

(JR.registerInterfaces (quote PickedUpLayerInterfaceFactoryBase) (quote (PickedUpLayerInterfaceFactoryInterface )))

(defvar PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE :jnone)
(defun PickedUpLayerInterfaceFactoryBase.jstatic_NULL_PICKED_UP_LAYER_FACTORY_BASE ()
  (when (eq PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE :jnone) (setq PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE nil) (setq PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE (PickedUpLayerInterfaceFactoryBase.jnew_0)))
  PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE)
(defun PickedUpLayerInterfaceFactoryBase.jset_NULL_PICKED_UP_LAYER_FACTORY_BASE (value) (setq PickedUpLayerInterfaceFactoryBase.jcell_NULL_PICKED_UP_LAYER_FACTORY_BASE value))
(gv-define-simple-setter PickedUpLayerInterfaceFactoryBase.jstatic_NULL_PICKED_UP_LAYER_FACTORY_BASE PickedUpLayerInterfaceFactoryBase.jset_NULL_PICKED_UP_LAYER_FACTORY_BASE)

(defun PickedUpLayerInterfaceFactoryBase.jnew_0 ()
  (let ((this (make-instance 'PickedUpLayerInterfaceFactoryBase)))
    (PickedUpLayerInterfaceFactoryBase.jinit_0 this)
    this))

(defun PickedUpLayerInterfaceFactoryBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getIconLayer_0) (cl-defgeneric jm_getIconLayer_0 (this)))
(cl-defmethod jm_getIconLayer_0 ((this PickedUpLayerInterfaceFactoryBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getAnimationInterface_0) (cl-defgeneric jm_getAnimationInterface_0 (this)))
(cl-defmethod jm_getAnimationInterface_0 ((this PickedUpLayerInterfaceFactoryBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPickedUpLayerType_0) (cl-defgeneric jm_getPickedUpLayerType_0 (this)))
(cl-defmethod jm_getPickedUpLayerType_0 ((this PickedUpLayerInterfaceFactoryBase))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "PickedUpLayerInterfaceFactoryBase" "PickedUpLayerInterfaceFactoryInterface")


(JR.classPackage "PickedUpLayerInterfaceFactoryBase" "org.allbinary.game.layer.pickup")

