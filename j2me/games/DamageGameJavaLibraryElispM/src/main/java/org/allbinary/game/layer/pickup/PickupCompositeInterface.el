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

(defclass PickupCompositeInterface (JObject)
  ())

(defun PickupCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'PickupCompositeInterface)))
    (PickupCompositeInterface.jinit_0 this)
    this))

(defun PickupCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPickupBehavior_0) (cl-defgeneric jm_getPickupBehavior_0 (this)))
(cl-defmethod jm_getPickupBehavior_0 ((this PickupCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPickupBehavior")))

    
(unless (fboundp 'jm_setPickupBehavior_1) (cl-defgeneric jm_setPickupBehavior_1 (this p1)))
(cl-defmethod jm_setPickupBehavior_1 ((this PickupCompositeInterface) l_pickupBehavior)
  (JR.throw (JR.newException "AbstractMethodError" "setPickupBehavior")))


(JR.classPackage "PickupCompositeInterface" "org.allbinary.game.layer.pickup")

