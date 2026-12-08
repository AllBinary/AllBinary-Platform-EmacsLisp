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
;;;; package org.allbinary.game.ag.layer.pickup.health

(defclass HealthResources (JObject)
  ((f_RESOURCE :initform nil)))

(defvar HealthResources.jcell_SINGLETON :jnone)
(defun HealthResources.jstatic_SINGLETON ()
  (when (eq HealthResources.jcell_SINGLETON :jnone) (setq HealthResources.jcell_SINGLETON nil) (setq HealthResources.jcell_SINGLETON (HealthResources.jnew_0)))
  HealthResources.jcell_SINGLETON)
(defun HealthResources.jset_SINGLETON (value) (setq HealthResources.jcell_SINGLETON value))
(gv-define-simple-setter HealthResources.jstatic_SINGLETON HealthResources.jset_SINGLETON)

    
(defun HealthResources.jnew_0 ()
  (let ((this (make-instance 'HealthResources)))
    (HealthResources.jinit_0 this)
    this))

(defun HealthResources.jinit_0 (this)
    (setf (slot-value this 'f_RESOURCE) "health_drop_20_by_20.png")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun HealthResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HealthResources.jstatic_SINGLETON)))))


(JR.classPackage "HealthResources" "org.allbinary.game.ag.layer.pickup.health")

