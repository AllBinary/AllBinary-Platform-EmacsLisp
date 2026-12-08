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
;;;; package org.allbinary.game.collision

(defclass CollidableAlwaysPickupNeverCollideBehavior (CollidableNeverCollideBehavior)
  ())

    
(defun CollidableAlwaysPickupNeverCollideBehavior.jnew_0 ()
  (let ((this (make-instance 'CollidableAlwaysPickupNeverCollideBehavior)))
    (CollidableAlwaysPickupNeverCollideBehavior.jinit_0 this)
    this))

(defun CollidableAlwaysPickupNeverCollideBehavior.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CollidableNeverCollideBehavior" 1 this t) nil)))
  this)

    
(unless (fboundp 'jm_getCollisionTypeWith_1) (cl-defgeneric jm_getCollisionTypeWith_1 (this p1)))
(cl-defmethod jm_getCollisionTypeWith_1 ((this CollidableAlwaysPickupNeverCollideBehavior) l_layerInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (CollisionTypeFactory.jm_getInstance_0) 'f_PICKUP)))))
(JR.inheritStatics "CollidableAlwaysPickupNeverCollideBehavior" "CollidableNeverCollideBehavior")


(JR.classPackage "CollidableAlwaysPickupNeverCollideBehavior" "org.allbinary.game.collision")

