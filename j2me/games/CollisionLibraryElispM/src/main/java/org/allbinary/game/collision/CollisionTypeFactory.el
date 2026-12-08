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

(defclass CollisionTypeFactory (JObject)
  ((f_NONE :initform nil)
   (f_DAMAGE :initform nil)
   (f_PICKUP :initform nil)
   (f_COLLISION :initform nil)))

(defvar CollisionTypeFactory.jcell_SINGLETON :jnone)
(defun CollisionTypeFactory.jstatic_SINGLETON ()
  (when (eq CollisionTypeFactory.jcell_SINGLETON :jnone) (setq CollisionTypeFactory.jcell_SINGLETON nil) (setq CollisionTypeFactory.jcell_SINGLETON (CollisionTypeFactory.jnew_0)))
  CollisionTypeFactory.jcell_SINGLETON)
(defun CollisionTypeFactory.jset_SINGLETON (value) (setq CollisionTypeFactory.jcell_SINGLETON value))
(gv-define-simple-setter CollisionTypeFactory.jstatic_SINGLETON CollisionTypeFactory.jset_SINGLETON)

(defun CollisionTypeFactory.jnew_0 ()
  (let ((this (make-instance 'CollisionTypeFactory)))
    (CollisionTypeFactory.jinit_0 this)
    this))

(defun CollisionTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_NONE) (CollisionType.jnew_1 "None"))
    (setf (slot-value this 'f_DAMAGE) (CollisionType.jnew_1 "Damage"))
    (setf (slot-value this 'f_PICKUP) (CollisionType.jnew_1 "Pickup"))
    (setf (slot-value this 'f_COLLISION) (CollisionType.jnew_1 "Collision"))
  this)

    
(defun CollisionTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CollisionTypeFactory.jstatic_SINGLETON)))))


(JR.classPackage "CollisionTypeFactory" "org.allbinary.game.collision")

