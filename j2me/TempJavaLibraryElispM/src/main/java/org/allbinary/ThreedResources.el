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
;;;; package org.allbinary

(defclass ThreedResources (JObject)
  ())

(defvar ThreedResources.jcell_threedResources :jnone)
(defun ThreedResources.jstatic_threedResources ()
  (when (eq ThreedResources.jcell_threedResources :jnone) (setq ThreedResources.jcell_threedResources nil) (setq ThreedResources.jcell_threedResources (ThreedResources.jnew_0)))
  ThreedResources.jcell_threedResources)
(defun ThreedResources.jset_threedResources (value) (setq ThreedResources.jcell_threedResources value))
(gv-define-simple-setter ThreedResources.jstatic_threedResources ThreedResources.jset_threedResources)

(defun ThreedResources.jnew_0 ()
  (let ((this (make-instance 'ThreedResources)))
    (ThreedResources.jinit_0 this)
    this))

(defun ThreedResources.jinit_0 (this)
  this)

    
(defun ThreedResources.jm_getThreedResources_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreedResources.jstatic_threedResources)))))

    
(unless (fboundp 'jm_add_0) (cl-defgeneric jm_add_0 (this)))
(cl-defmethod jm_add_0 ((this ThreedResources))
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ThreedResources" "org.allbinary")

