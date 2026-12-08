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
;;;; package org.allbinary.game.gd.resource

(defclass GDLazyResources (JObject)
  ((f_imageResourceWidthArray :initform nil)
   (f_imageResourceHeightArray :initform nil)
   (f_requiredResourcesBeforeLoadingArray :initform nil)))

(defvar GDLazyResources.jcell_instance :jnone)
(defun GDLazyResources.jstatic_instance ()
  (when (eq GDLazyResources.jcell_instance :jnone) (setq GDLazyResources.jcell_instance nil) (setq GDLazyResources.jcell_instance (GDLazyResources.jnew_0)))
  GDLazyResources.jcell_instance)
(defun GDLazyResources.jset_instance (value) (setq GDLazyResources.jcell_instance value))
(gv-define-simple-setter GDLazyResources.jstatic_instance GDLazyResources.jset_instance)

(defun GDLazyResources.jnew_0 ()
  (let ((this (make-instance 'GDLazyResources)))
    (GDLazyResources.jinit_0 this)
    this))

(defun GDLazyResources.jinit_0 (this)
    (setf (slot-value this 'f_imageResourceWidthArray) (vector))
    (setf (slot-value this 'f_imageResourceHeightArray) (vector))
    (setf (slot-value this 'f_requiredResourcesBeforeLoadingArray) (vector))
  this)

    
(defun GDLazyResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GDLazyResources.jstatic_instance)))))


(JR.classPackage "GDLazyResources" "org.allbinary.game.gd.resource")

