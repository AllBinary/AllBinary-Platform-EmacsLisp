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
;;;; package org.allbinary.midlet

(defclass MidletIcon (JObject)
  ())

(defvar MidletIcon.jcell_RESOURCE :jnone)
(defun MidletIcon.jstatic_RESOURCE ()
  (when (eq MidletIcon.jcell_RESOURCE :jnone) (setq MidletIcon.jcell_RESOURCE nil) (setq MidletIcon.jcell_RESOURCE "icon"))
  MidletIcon.jcell_RESOURCE)
(defun MidletIcon.jset_RESOURCE (value) (setq MidletIcon.jcell_RESOURCE value))
(gv-define-simple-setter MidletIcon.jstatic_RESOURCE MidletIcon.jset_RESOURCE)

(defun MidletIcon.jnew_0 ()
  (let ((this (make-instance 'MidletIcon)))
    (MidletIcon.jinit_0 this)
    this))

(defun MidletIcon.jinit_0 (this)
  this)


(JR.classPackage "MidletIcon" "org.allbinary.midlet")

