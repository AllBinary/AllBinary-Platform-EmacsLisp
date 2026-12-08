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
;;;; package org.allbinary.logic.visual.transform.template.customizer.includes.globals

(defclass GlobalsData (JObject)
  ())

(defvar GlobalsData.jcell_NAME :jnone)
(defun GlobalsData.jstatic_NAME ()
  (when (eq GlobalsData.jcell_NAME :jnone) (setq GlobalsData.jcell_NAME nil) (setq GlobalsData.jcell_NAME "GLOBALS_NAME"))
  GlobalsData.jcell_NAME)
(defun GlobalsData.jset_NAME (value) (setq GlobalsData.jcell_NAME value))
(gv-define-simple-setter GlobalsData.jstatic_NAME GlobalsData.jset_NAME)

    
(defun GlobalsData.jnew_0 ()
  (let ((this (make-instance 'GlobalsData)))
    (GlobalsData.jinit_0 this)
    this))

(defun GlobalsData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GlobalsData" "org.allbinary.logic.visual.transform.template.customizer.includes.globals")

