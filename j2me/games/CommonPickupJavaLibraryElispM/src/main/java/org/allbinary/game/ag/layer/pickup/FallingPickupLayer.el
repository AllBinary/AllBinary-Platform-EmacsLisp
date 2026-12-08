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
;;;; package org.allbinary.game.ag.layer.pickup

(defclass FallingPickupLayer (PickupLayer)
  ())

(JR.registerInterfaces (quote FallingPickupLayer) (quote (TickableInterface )))

(defvar FallingPickupLayer.jcell_NAME :jnone)
(defun FallingPickupLayer.jstatic_NAME ()
  (when (eq FallingPickupLayer.jcell_NAME :jnone) (setq FallingPickupLayer.jcell_NAME nil) (setq FallingPickupLayer.jcell_NAME "FallingPickupLayer"))
  FallingPickupLayer.jcell_NAME)
(defun FallingPickupLayer.jset_NAME (value) (setq FallingPickupLayer.jcell_NAME value))
(gv-define-simple-setter FallingPickupLayer.jstatic_NAME FallingPickupLayer.jset_NAME)

    
(defun FallingPickupLayer.jnew_1 (l_remoteInfo)
  (let ((this (make-instance 'FallingPickupLayer)))
    (FallingPickupLayer.jinit_1 this l_remoteInfo)
    this))

(defun FallingPickupLayer.jinit_1 (this l_remoteInfo)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PickupLayer" 7 this (FallingPickupLayer.jstatic_NAME) l_remoteInfo 0 (CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY) (jm_getInstance_1 (NullAnimationFactory.jm_getFactoryInstance_0) 0) (Rectangle.jnew_3 (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO) 0 0) (ViewPosition.jm_getInstanceD_0)) nil)))
  this)

    
(unless (fboundp 'jm_processTick_1) (cl-defgeneric jm_processTick_1 (this p1)))
(cl-defmethod jm_processTick_1 ((this FallingPickupLayer) l_allBinaryLayerManager)
  (let ()
    (cl-block jreturn
        (jm_setPosition_3 this (JR.lexicalField this 'f_x) (JR.i32 (+ (JR.lexicalField this 'f_y) 1)) (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_implmentsTickableInterface_0) (cl-defgeneric jm_implmentsTickableInterface_0 (this)))
(cl-defmethod jm_implmentsTickableInterface_0 ((this FallingPickupLayer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "FallingPickupLayer" "PickupLayer")
(JR.inheritStatics "FallingPickupLayer" "TickableInterface")


(JR.classPackage "FallingPickupLayer" "org.allbinary.game.ag.layer.pickup")

