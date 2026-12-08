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

(defclass CollidableNeverCollideBehaviorFactory (CollidableBaseBehaviorFactory)
  ((f_instance :initform nil)))

(defvar CollidableNeverCollideBehaviorFactory.jcell_instanceC :jnone)
(defun CollidableNeverCollideBehaviorFactory.jstatic_instanceC ()
  (when (eq CollidableNeverCollideBehaviorFactory.jcell_instanceC :jnone) (setq CollidableNeverCollideBehaviorFactory.jcell_instanceC nil) (setq CollidableNeverCollideBehaviorFactory.jcell_instanceC (CollidableNeverCollideBehaviorFactory.jnew_0)))
  CollidableNeverCollideBehaviorFactory.jcell_instanceC)
(defun CollidableNeverCollideBehaviorFactory.jset_instanceC (value) (setq CollidableNeverCollideBehaviorFactory.jcell_instanceC value))
(gv-define-simple-setter CollidableNeverCollideBehaviorFactory.jstatic_instanceC CollidableNeverCollideBehaviorFactory.jset_instanceC)

(defun CollidableNeverCollideBehaviorFactory.jnew_0 ()
  (let ((this (make-instance 'CollidableNeverCollideBehaviorFactory)))
    (CollidableNeverCollideBehaviorFactory.jinit_0 this)
    this))

(defun CollidableNeverCollideBehaviorFactory.jinit_0 (this)
  (JR.superInit "CollidableBaseBehaviorFactory" 0 this)
    (setf (slot-value this 'f_instance) (CollidableNeverCollideBehavior.jnew_1 nil))
  this)

    
(defun CollidableNeverCollideBehaviorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CollidableNeverCollideBehaviorFactory.jstatic_instanceC)))))

    
(unless (fboundp 'jm_createBehavior_0) (cl-defgeneric jm_createBehavior_0 (this)))
(cl-defmethod jm_createBehavior_0 ((this CollidableNeverCollideBehaviorFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_instance)))))
(JR.inheritStatics "CollidableNeverCollideBehaviorFactory" "CollidableBaseBehaviorFactory")


(JR.classPackage "CollidableNeverCollideBehaviorFactory" "org.allbinary.game.collision")

