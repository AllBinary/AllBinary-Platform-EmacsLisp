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

(defclass GDResources (JObject)
  ((f_resourceStringArray :initform nil)
   (f_currentLayoutRequiredTotal :initform 0)))

(defvar GDResources.jcell_instance :jnone)
(defun GDResources.jstatic_instance ()
  (when (eq GDResources.jcell_instance :jnone) (setq GDResources.jcell_instance nil) (setq GDResources.jcell_instance (GDResources.jnew_0)))
  GDResources.jcell_instance)
(defun GDResources.jset_instance (value) (setq GDResources.jcell_instance value))
(gv-define-simple-setter GDResources.jstatic_instance GDResources.jset_instance)

(defun GDResources.jnew_0 ()
  (let ((this (make-instance 'GDResources)))
    (GDResources.jinit_0 this)
    this))

(defun GDResources.jinit_0 (this)
    (setf (slot-value this 'f_resourceStringArray) (vector))
    
  this)

    
(defun GDResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GDResources.jstatic_instance)))))


(JR.classPackage "GDResources" "org.allbinary.game.gd.resource")

