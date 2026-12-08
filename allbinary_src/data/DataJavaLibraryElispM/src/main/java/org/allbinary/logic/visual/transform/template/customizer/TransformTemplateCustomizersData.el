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

(defclass TransformTemplateCustomizersData (JObject)
  ())

(defvar TransformTemplateCustomizersData.jcell_NAME :jnone)
(defun TransformTemplateCustomizersData.jstatic_NAME ()
  (when (eq TransformTemplateCustomizersData.jcell_NAME :jnone) (setq TransformTemplateCustomizersData.jcell_NAME nil) (setq TransformTemplateCustomizersData.jcell_NAME "TEMPLATE_CUSTOMIZERS_NAME"))
  TransformTemplateCustomizersData.jcell_NAME)
(defun TransformTemplateCustomizersData.jset_NAME (value) (setq TransformTemplateCustomizersData.jcell_NAME value))
(gv-define-simple-setter TransformTemplateCustomizersData.jstatic_NAME TransformTemplateCustomizersData.jset_NAME)

    
(defun TransformTemplateCustomizersData.jnew_0 ()
  (let ((this (make-instance 'TransformTemplateCustomizersData)))
    (TransformTemplateCustomizersData.jinit_0 this)
    this))

(defun TransformTemplateCustomizersData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformTemplateCustomizersData" "org.allbinary.logic.visual.transform.template.customizer")

