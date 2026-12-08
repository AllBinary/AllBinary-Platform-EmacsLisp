;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.game.physics.velocity

(defclass NoDragVelocityBehavior (VelocityBehaviorBase)
  ())

(defvar NoDragVelocityBehavior.jcell_instance :jnone)
(defun NoDragVelocityBehavior.jstatic_instance ()
  (when (eq NoDragVelocityBehavior.jcell_instance :jnone) (setq NoDragVelocityBehavior.jcell_instance nil) (setq NoDragVelocityBehavior.jcell_instance (NoDragVelocityBehavior.jnew_0)))
  NoDragVelocityBehavior.jcell_instance)
(defun NoDragVelocityBehavior.jset_instance (value) (setq NoDragVelocityBehavior.jcell_instance value))
(gv-define-simple-setter NoDragVelocityBehavior.jstatic_instance NoDragVelocityBehavior.jset_instance)

(defun NoDragVelocityBehavior.jnew_0 ()
  (let ((this (make-instance 'NoDragVelocityBehavior)))
    (NoDragVelocityBehavior.jinit_0 this)
    this))

(defun NoDragVelocityBehavior.jinit_0 (this)
  (JR.superInit "VelocityBehaviorBase" 0 this)
  this)
(JR.inheritStatics "NoDragVelocityBehavior" "VelocityBehaviorBase")


(JR.classPackage "NoDragVelocityBehavior" "org.allbinary.game.physics.velocity")

