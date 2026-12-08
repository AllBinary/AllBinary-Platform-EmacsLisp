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
;;;; package org.allbinary.logic.visual.transform.info.template

(defclass TransformInfoTemplateData (JObject)
  ((f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar TransformInfoTemplateData.jcell_instance :jnone)
(defun TransformInfoTemplateData.jstatic_instance ()
  (when (eq TransformInfoTemplateData.jcell_instance :jnone) (setq TransformInfoTemplateData.jcell_instance nil) (setq TransformInfoTemplateData.jcell_instance (TransformInfoTemplateData.jnew_0)))
  TransformInfoTemplateData.jcell_instance)
(defun TransformInfoTemplateData.jset_instance (value) (setq TransformInfoTemplateData.jcell_instance value))
(gv-define-simple-setter TransformInfoTemplateData.jstatic_instance TransformInfoTemplateData.jset_instance)

    
(defun TransformInfoTemplateData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoTemplateData.jstatic_instance)))))

    
(defun TransformInfoTemplateData.jnew_0 ()
  (let ((this (make-instance 'TransformInfoTemplateData)))
    (TransformInfoTemplateData.jinit_0 this)
    this))

(defun TransformInfoTemplateData.jinit_0 (this)
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) "xsl")
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) "abv")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformInfoTemplateData" "org.allbinary.logic.visual.transform.info.template")

