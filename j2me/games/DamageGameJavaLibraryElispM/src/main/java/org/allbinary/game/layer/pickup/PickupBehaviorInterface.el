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

(defclass PickupBehaviorInterface (JObject)
  ())

(defun PickupBehaviorInterface.jnew_0 ()
  (let ((this (make-instance 'PickupBehaviorInterface)))
    (PickupBehaviorInterface.jinit_0 this)
    this))

(defun PickupBehaviorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_doPickup_1) (cl-defgeneric jm_doPickup_1 (this p1)))
(cl-defmethod jm_doPickup_1 ((this PickupBehaviorInterface) l_pickupProcessorInterface)
  (JR.throw (JR.newException "AbstractMethodError" "doPickup")))

    
(unless (fboundp 'jm_doPickupLayer_1) (cl-defgeneric jm_doPickupLayer_1 (this p1)))
(cl-defmethod jm_doPickupLayer_1 ((this PickupBehaviorInterface) l_pickupLayerInterface)
  (JR.throw (JR.newException "AbstractMethodError" "doPickupLayer")))


(JR.classPackage "PickupBehaviorInterface" "org.allbinary.game.layer.pickup")

