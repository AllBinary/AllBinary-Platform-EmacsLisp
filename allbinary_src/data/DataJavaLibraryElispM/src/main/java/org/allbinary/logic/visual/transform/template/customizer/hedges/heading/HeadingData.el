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
;;;; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

(defclass HeadingData (JObject)
  ())

(defvar HeadingData.jcell_NAME :jnone)
(defun HeadingData.jstatic_NAME ()
  (when (eq HeadingData.jcell_NAME :jnone) (setq HeadingData.jcell_NAME nil) (setq HeadingData.jcell_NAME "HEADER_NAME"))
  HeadingData.jcell_NAME)
(defun HeadingData.jset_NAME (value) (setq HeadingData.jcell_NAME value))
(gv-define-simple-setter HeadingData.jstatic_NAME HeadingData.jset_NAME)

    
(defun HeadingData.jnew_0 ()
  (let ((this (make-instance 'HeadingData)))
    (HeadingData.jinit_0 this)
    this))

(defun HeadingData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "HeadingData" "org.allbinary.logic.visual.transform.template.customizer.hedges.heading")

