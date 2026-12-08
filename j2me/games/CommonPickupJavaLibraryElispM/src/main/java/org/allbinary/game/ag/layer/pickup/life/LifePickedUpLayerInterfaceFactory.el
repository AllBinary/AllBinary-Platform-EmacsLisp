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
;;;; package org.allbinary.game.ag.layer.pickup.life

(defclass LifePickedUpLayerInterfaceFactory (PickedUpLayerInterfaceFactory)
  ((f_pool :initform nil)))

(JR.registerInterfaces (quote LifePickedUpLayerInterfaceFactory) (quote (PickupProcessorInterface )))

(defvar LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone)
(defun LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface ()
  (when (eq LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone) (setq LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface nil) (setq LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(defun LifePickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface (value) (setq LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))
(gv-define-simple-setter LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface LifePickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface)

    
(defun LifePickedUpLayerInterfaceFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface) (LifePickedUpLayerInterfaceFactory.jnew_0)))))

    
(defun LifePickedUpLayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'LifePickedUpLayerInterfaceFactory)))
    (LifePickedUpLayerInterfaceFactory.jinit_0 this)
    this))

(defun LifePickedUpLayerInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PickedUpLayerInterfaceFactory" 3 this (slot-value (PickedUpLayerTypeFactory.jm_getInstance_0) 'f_LIFE) (IconLayerFactory.jm_getInstance_3 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (LifeResources.jm_getInstance_0) 'f_RESOURCE)) 0) 10 10) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (LifeResources.jm_getInstance_0) 'f_RESOURCE)) 0))
    (setf (slot-value this 'f_pool) (LifeLayerCircularStaticPool.jnew_2 (LifeLayerFactory.jnew_0) 1)) nil)))
  this)

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this LifePickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(defun LifePickedUpLayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this LifePickedUpLayerInterfaceFactory) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_visit_1 (JR.lexicalField this 'f_pool) l_sourceLayerInterface))))
(JR.inheritStatics "LifePickedUpLayerInterfaceFactory" "PickedUpLayerInterfaceFactory")
(JR.inheritStatics "LifePickedUpLayerInterfaceFactory" "PickupProcessorInterface")


(JR.classPackage "LifePickedUpLayerInterfaceFactory" "org.allbinary.game.ag.layer.pickup.life")

