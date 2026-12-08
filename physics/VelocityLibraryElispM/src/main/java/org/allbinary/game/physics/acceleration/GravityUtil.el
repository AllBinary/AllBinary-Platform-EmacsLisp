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
;;;; package org.allbinary.game.physics.acceleration

(defclass GravityUtil (JObject)
  ((f_GAME_GRAVITY_VELOCITY :initform 0)
   (f_MAX_GAME_VELOCITY :initform 0)))

(defvar GravityUtil.jcell_instance :jnone)
(defun GravityUtil.jstatic_instance ()
  (when (eq GravityUtil.jcell_instance :jnone) (setq GravityUtil.jcell_instance nil) (setq GravityUtil.jcell_instance (GravityUtil.jnew_0)))
  GravityUtil.jcell_instance)
(defun GravityUtil.jset_instance (value) (setq GravityUtil.jcell_instance value))
(gv-define-simple-setter GravityUtil.jstatic_instance GravityUtil.jset_instance)

(defun GravityUtil.jnew_0 ()
  (let ((this (make-instance 'GravityUtil)))
    (GravityUtil.jinit_0 this)
    this))

(defun GravityUtil.jinit_0 (this)
    (setf (slot-value this 'f_GAME_GRAVITY_VELOCITY) 1800)
    (setf (slot-value this 'f_MAX_GAME_VELOCITY) 18000)
  this)

    
(defun GravityUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GravityUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this GravityUtil) l_velocityProperties l_customGravity)
  (let ()
    (cl-block jreturn
        (jm_addint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) l_customGravity))))


(JR.classPackage "GravityUtil" "org.allbinary.game.physics.acceleration")

