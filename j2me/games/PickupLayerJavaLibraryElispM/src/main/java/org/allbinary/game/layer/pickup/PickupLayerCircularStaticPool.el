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

(defclass PickupLayerCircularStaticPool (AllBinaryLayerCircularPool)
  ())

(defvar PickupLayerCircularStaticPool.jcell_SINGLETON :jnone)
(defun PickupLayerCircularStaticPool.jstatic_SINGLETON ()
  (when (eq PickupLayerCircularStaticPool.jcell_SINGLETON :jnone) (setq PickupLayerCircularStaticPool.jcell_SINGLETON nil) (setq PickupLayerCircularStaticPool.jcell_SINGLETON (PickupLayerCircularStaticPool.jnew_0)))
  PickupLayerCircularStaticPool.jcell_SINGLETON)
(defun PickupLayerCircularStaticPool.jset_SINGLETON (value) (setq PickupLayerCircularStaticPool.jcell_SINGLETON value))
(gv-define-simple-setter PickupLayerCircularStaticPool.jstatic_SINGLETON PickupLayerCircularStaticPool.jset_SINGLETON)

    
(defun PickupLayerCircularStaticPool.jnew_0 ()
  (let ((this (make-instance 'PickupLayerCircularStaticPool)))
    (PickupLayerCircularStaticPool.jinit_0 this)
    this))

(defun PickupLayerCircularStaticPool.jinit_0 (this)
  (JR.superInit "AllBinaryLayerCircularPool" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun PickupLayerCircularStaticPool.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PickupLayerCircularStaticPool.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_getInstanceXYZ_4) (cl-defgeneric jm_getInstanceXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstanceXYZ_4 ((this PickupLayerCircularStaticPool) l_pickedUpLayerInterfaceFactoryInterface l_x l_y l_z)
  (let (l_pickupLayer)
    (cl-block jreturn
        (setf l_pickupLayer (jm_getNextInstance_0 this))
        (jm_initXYZ_3 l_pickupLayer l_x l_y l_z)
        (jm_init_2 l_pickupLayer l_pickedUpLayerInterfaceFactoryInterface (jm_getAnimationInterface_0 l_pickedUpLayerInterfaceFactoryInterface))
        (cl-return-from jreturn l_pickupLayer))))
(JR.inheritStatics "PickupLayerCircularStaticPool" "AllBinaryLayerCircularPool")


(JR.classPackage "PickupLayerCircularStaticPool" "org.allbinary.game.layer.pickup")

