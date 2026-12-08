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

(defclass CollidableAlwaysPickupNeverCollideBehaviorFactory (CollidableBaseBehaviorFactory)
  ((f_instance :initform nil)))

(defvar CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC :jnone)
(defun CollidableAlwaysPickupNeverCollideBehaviorFactory.jstatic_instanceC ()
  (when (eq CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC :jnone) (setq CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC nil) (setq CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC (CollidableAlwaysPickupNeverCollideBehaviorFactory.jnew_0)))
  CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC)
(defun CollidableAlwaysPickupNeverCollideBehaviorFactory.jset_instanceC (value) (setq CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC value))
(gv-define-simple-setter CollidableAlwaysPickupNeverCollideBehaviorFactory.jstatic_instanceC CollidableAlwaysPickupNeverCollideBehaviorFactory.jset_instanceC)

(defun CollidableAlwaysPickupNeverCollideBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'CollidableAlwaysPickupNeverCollideBehaviorFactory)))
    (CollidableAlwaysPickupNeverCollideBehaviorFactory.jinit_0 this)
    this))

(defun CollidableAlwaysPickupNeverCollideBehaviorFactory.jinit_0 (this)
  (JR.superInit "CollidableBaseBehaviorFactory" 0 this)
    (setf (slot-value this 'f_instance) (CollidableAlwaysPickupNeverCollideBehavior.jnew_0))
  this)

    
(defun CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CollidableAlwaysPickupNeverCollideBehaviorFactory.jstatic_instanceC)))))

    
(unless (fboundp 'jm_createBehavior_0) (cl-defgeneric jm_createBehavior_0 (this)))
(cl-defmethod jm_createBehavior_0 ((this CollidableAlwaysPickupNeverCollideBehaviorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_instance)))))
(JR.inheritStatics "CollidableAlwaysPickupNeverCollideBehaviorFactory" "CollidableBaseBehaviorFactory")


(JR.classPackage "CollidableAlwaysPickupNeverCollideBehaviorFactory" "org.allbinary.game.collision")

