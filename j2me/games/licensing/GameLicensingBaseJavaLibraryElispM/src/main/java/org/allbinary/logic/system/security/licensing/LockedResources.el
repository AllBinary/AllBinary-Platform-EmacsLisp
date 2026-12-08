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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LockedResources (JObject)
  ((f_LOCKED_DEMO_GAME_FEATURE_RESOURCE :initform nil)))

(defvar LockedResources.jcell_instance :jnone)
(defun LockedResources.jstatic_instance ()
  (when (eq LockedResources.jcell_instance :jnone) (setq LockedResources.jcell_instance nil) (setq LockedResources.jcell_instance (LockedResources.jnew_0)))
  LockedResources.jcell_instance)
(defun LockedResources.jset_instance (value) (setq LockedResources.jcell_instance value))
(gv-define-simple-setter LockedResources.jstatic_instance LockedResources.jset_instance)

(defun LockedResources.jnew_0 ()
  (let ((this (make-instance 'LockedResources)))
    (LockedResources.jinit_0 this)
    this))

(defun LockedResources.jinit_0 (this)
    (setf (slot-value this 'f_LOCKED_DEMO_GAME_FEATURE_RESOURCE) "/locked_demo_game_feature_64_by_64.png")
  this)

    
(defun LockedResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LockedResources.jstatic_instance)))))


(JR.classPackage "LockedResources" "org.allbinary.logic.system.security.licensing")

