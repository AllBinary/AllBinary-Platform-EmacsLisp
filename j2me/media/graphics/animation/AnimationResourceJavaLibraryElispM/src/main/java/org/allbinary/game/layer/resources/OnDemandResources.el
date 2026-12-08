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
;;;; package org.allbinary.game.layer.resources

(defclass OnDemandResources (JObject)
  ((f_logUtil :initform nil)))

(defvar OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES :jnone)
(defun OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES ()
  (when (eq OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES :jnone) (setq OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES nil) (setq OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES (OnDemandResources.jnew_0)))
  OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES)
(defun OnDemandResources.jset_NULL_ON_DEMAND_RESOURCES (value) (setq OnDemandResources.jcell_NULL_ON_DEMAND_RESOURCES value))
(gv-define-simple-setter OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES OnDemandResources.jset_NULL_ON_DEMAND_RESOURCES)

    
(defun OnDemandResources.jnew_0 ()
  (let ((this (make-instance 'OnDemandResources)))
    (OnDemandResources.jinit_0 this)
    this))

(defun OnDemandResources.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_waitFor_0) (cl-defgeneric jm_waitFor_0 (this)))
(cl-defmethod jm_waitFor_0 ((this OnDemandResources))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this OnDemandResources))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initAt_5) (cl-defgeneric jm_initAt_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_initAt_5 ((this OnDemandResources) l_imageCache l_resourceAnimationInterfaceFactoryInterfaceFactory l_portion l_loadingString l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "OnDemandResources" "org.allbinary.game.layer.resources")

