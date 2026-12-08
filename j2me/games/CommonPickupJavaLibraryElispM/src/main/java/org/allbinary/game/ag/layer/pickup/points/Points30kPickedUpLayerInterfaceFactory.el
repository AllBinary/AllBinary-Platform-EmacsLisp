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
;;;; package org.allbinary.game.ag.layer.pickup.points

(defclass Points30kPickedUpLayerInterfaceFactory (PickedUpLayerInterfaceFactory)
  ((f_pool :initform nil)))

(JR.registerInterfaces (quote Points30kPickedUpLayerInterfaceFactory) (quote (PickupProcessorInterface )))

(defvar Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone)
(defun Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface ()
  (when (eq Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface :jnone) (setq Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface nil) (setq Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY)))
  Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface)
(defun Points30kPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface (value) (setq Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface value))
(gv-define-simple-setter Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface Points30kPickedUpLayerInterfaceFactory.jset_pickedUpLayerInterfaceFactoryInterface)

    
(defun Points30kPickedUpLayerInterfaceFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface) (Points30kPickedUpLayerInterfaceFactory.jnew_0)))))

    
(defun Points30kPickedUpLayerInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'Points30kPickedUpLayerInterfaceFactory)))
    (Points30kPickedUpLayerInterfaceFactory.jinit_0 this)
    this))

(defun Points30kPickedUpLayerInterfaceFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PickedUpLayerInterfaceFactory" 3 this (slot-value (PickedUpLayerTypeFactory.jm_getInstance_0) 'f_POINTS) (IconLayerFactory.jm_getInstance_3 (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (PointsResources.jm_getInstance_0) 'f_RESOURCE_3)) 0) 10 10) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (PointsResources.jm_getInstance_0) 'f_RESOURCE_3)) 0))
    (setf (slot-value this 'f_pool) (PointsLayerCircularStaticPool.jnew_2 (PointsLayerFactory.jnew_1 (JR.i32 (* (jm_getCompetitionValue_0 (GameConfigurationUtil.jm_getInstance_0)) 30000))) 1)) nil)))
  this)

    
(unless (fboundp 'jm_getTotal_0) (cl-defgeneric jm_getTotal_0 (this)))
(cl-defmethod jm_getTotal_0 ((this Points30kPickedUpLayerInterfaceFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(defun Points30kPickedUpLayerInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this Points30kPickedUpLayerInterfaceFactory) l_sourceLayerInterface)
  (let ()
    (cl-block jreturn
        (jm_visit_1 (JR.lexicalField this 'f_pool) l_sourceLayerInterface))))
(JR.inheritStatics "Points30kPickedUpLayerInterfaceFactory" "PickedUpLayerInterfaceFactory")
(JR.inheritStatics "Points30kPickedUpLayerInterfaceFactory" "PickupProcessorInterface")


(JR.classPackage "Points30kPickedUpLayerInterfaceFactory" "org.allbinary.game.ag.layer.pickup.points")

