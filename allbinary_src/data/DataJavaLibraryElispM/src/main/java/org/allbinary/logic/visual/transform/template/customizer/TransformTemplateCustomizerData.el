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
;;;; package org.allbinary.logic.visual.transform.template.customizer

(defclass TransformTemplateCustomizerData (JObject)
  ())

(defvar TransformTemplateCustomizerData.jcell_NAME :jnone)
(defun TransformTemplateCustomizerData.jstatic_NAME ()
  (when (eq TransformTemplateCustomizerData.jcell_NAME :jnone) (setq TransformTemplateCustomizerData.jcell_NAME nil) (setq TransformTemplateCustomizerData.jcell_NAME "TEMPLATE_CUSTOMIZER_NAME"))
  TransformTemplateCustomizerData.jcell_NAME)
(defun TransformTemplateCustomizerData.jset_NAME (value) (setq TransformTemplateCustomizerData.jcell_NAME value))
(gv-define-simple-setter TransformTemplateCustomizerData.jstatic_NAME TransformTemplateCustomizerData.jset_NAME)

    
(defun TransformTemplateCustomizerData.jnew_0 ()
  (let ((this (make-instance 'TransformTemplateCustomizerData)))
    (TransformTemplateCustomizerData.jinit_0 this)
    this))

(defun TransformTemplateCustomizerData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformTemplateCustomizerData" "org.allbinary.logic.visual.transform.template.customizer")

