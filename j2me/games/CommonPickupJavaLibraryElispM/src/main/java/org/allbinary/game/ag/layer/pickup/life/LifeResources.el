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
;;;; package org.allbinary.game.ag.layer.pickup.life

(defclass LifeResources (JObject)
  ((f_RESOURCE :initform nil)))

(defvar LifeResources.jcell_SINGLETON :jnone)
(defun LifeResources.jstatic_SINGLETON ()
  (when (eq LifeResources.jcell_SINGLETON :jnone) (setq LifeResources.jcell_SINGLETON nil) (setq LifeResources.jcell_SINGLETON (LifeResources.jnew_0)))
  LifeResources.jcell_SINGLETON)
(defun LifeResources.jset_SINGLETON (value) (setq LifeResources.jcell_SINGLETON value))
(gv-define-simple-setter LifeResources.jstatic_SINGLETON LifeResources.jset_SINGLETON)

    
(defun LifeResources.jnew_0 ()
  (let ((this (make-instance 'LifeResources)))
    (LifeResources.jinit_0 this)
    this))

(defun LifeResources.jinit_0 (this)
    (setf (slot-value this 'f_RESOURCE) "life_drop_20_by_20.png")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LifeResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LifeResources.jstatic_SINGLETON)))))


(JR.classPackage "LifeResources" "org.allbinary.game.ag.layer.pickup.life")

