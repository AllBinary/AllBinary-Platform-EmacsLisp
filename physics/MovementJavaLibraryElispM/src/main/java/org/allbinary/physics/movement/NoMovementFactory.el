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
;;;; package org.allbinary.physics.movement

(defclass NoMovementFactory (JObject)
  ((f_movement :initform nil)))

(defvar NoMovementFactory.jcell_instance :jnone)
(defun NoMovementFactory.jstatic_instance ()
  (when (eq NoMovementFactory.jcell_instance :jnone) (setq NoMovementFactory.jcell_instance nil) (setq NoMovementFactory.jcell_instance (NoMovementFactory.jnew_0)))
  NoMovementFactory.jcell_instance)
(defun NoMovementFactory.jset_instance (value) (setq NoMovementFactory.jcell_instance value))
(gv-define-simple-setter NoMovementFactory.jstatic_instance NoMovementFactory.jset_instance)

(defun NoMovementFactory.jnew_0 ()
  (let ((this (make-instance 'NoMovementFactory)))
    (NoMovementFactory.jinit_0 this)
    this))

(defun NoMovementFactory.jinit_0 (this)
    (setf (slot-value this 'f_movement) (Movement.jnew_0))
  this)

    
(defun NoMovementFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoMovementFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getMovmentInstance_0) (cl-defgeneric jm_getMovmentInstance_0 (this)))
(cl-defmethod jm_getMovmentInstance_0 ((this NoMovementFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_movement)))))


(JR.classPackage "NoMovementFactory" "org.allbinary.physics.movement")

