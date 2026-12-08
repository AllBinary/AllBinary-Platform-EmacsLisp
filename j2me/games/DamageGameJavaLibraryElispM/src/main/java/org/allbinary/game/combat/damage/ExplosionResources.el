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
;;;; package org.allbinary.game.combat.damage

(defclass ExplosionResources (JObject)
  ((f_EXPLOSION_90_RESOURCE :initform nil)
   (f_EXPLOSION_60_RESOURCE :initform nil)
   (f_HALF_EXPLOSION_RESOURCE :initform nil)
   (f_THIRD_EXPLOSION_RESOURCE :initform nil)))

(defvar ExplosionResources.jcell_instance :jnone)
(defun ExplosionResources.jstatic_instance ()
  (when (eq ExplosionResources.jcell_instance :jnone) (setq ExplosionResources.jcell_instance nil) (setq ExplosionResources.jcell_instance (ExplosionResources.jnew_0)))
  ExplosionResources.jcell_instance)
(defun ExplosionResources.jset_instance (value) (setq ExplosionResources.jcell_instance value))
(gv-define-simple-setter ExplosionResources.jstatic_instance ExplosionResources.jset_instance)

    
(defun ExplosionResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ExplosionResources.jstatic_instance)))))

    
(defun ExplosionResources.jnew_0 ()
  (let ((this (make-instance 'ExplosionResources)))
    (ExplosionResources.jinit_0 this)
    this))

(defun ExplosionResources.jinit_0 (this)
    (setf (slot-value this 'f_EXPLOSION_90_RESOURCE) "/explosion_sprite_90_by_90.png")
    (setf (slot-value this 'f_EXPLOSION_60_RESOURCE) "/explosion_sprite_60_by_60.png")
    (setf (slot-value this 'f_HALF_EXPLOSION_RESOURCE) "/explosion_sprite_30_by_30.png")
    (setf (slot-value this 'f_THIRD_EXPLOSION_RESOURCE) "/explosion_sprite_15_by_15.png")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ExplosionResources" "org.allbinary.game.combat.damage")

