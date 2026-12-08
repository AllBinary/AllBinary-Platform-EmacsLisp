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
;;;; package org.allbinary.game.ag.layer.pickup.health

(defclass HealPickedUpLayerInterfaceFactory (PickedUpLayerInterfaceFactory)
  ((f_pool :initform nil)))

(JR.registerInterfaces (quote HealPickedUpLayerInterfaceFactory) (quote (PickupProcessorInterface )))

(defvar HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone)
(defun HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface ()
  (when (eq HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone) (setq HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface nil) (setq HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(defun HealPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface (value) (setq HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))
(gv-define-simple-setter HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface HealPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface)

    
(defun HealPickedUpLayerInterfaceFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface) (HealPickedUpLayerInterfaceFactory.jnew_0)))))

    
(defun HealPickedUpLayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'HealPickedUpLayerInterfaceFactory)))
    (HealPickedUpLayerInterfaceFactory.jinit_0 this)
    this))

(defun HealPickedUpLayerInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PickedUpLayerInterfaceFactory" 3 this (slot-value (PickedUpLayerTypeFactory.jm_getInstance_0) 'f_HEAL) (IconLayerFactory.jm_getInstance_3 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (HealthResources.jm_getInstance_0) 'f_RESOURCE)) 0) 10 10) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (HealthResources.jm_getInstance_0) 'f_RESOURCE)) 0))
    (setf (slot-value this 'f_pool) (HealLayerCircularStaticPool.jnew_2 (HealLayerFactory.jnew_0) 1)) nil)))
  this)

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this HealPickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(defun HealPickedUpLayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this HealPickedUpLayerInterfaceFactory) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_visit_1 (JR.lexicalField this 'f_pool) l_sourceLayerInterface))))
(JR.inheritStatics "HealPickedUpLayerInterfaceFactory" "PickedUpLayerInterfaceFactory")
(JR.inheritStatics "HealPickedUpLayerInterfaceFactory" "PickupProcessorInterface")


(JR.classPackage "HealPickedUpLayerInterfaceFactory" "org.allbinary.game.ag.layer.pickup.health")

