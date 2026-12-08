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
;;;; package org.allbinary.logic.visual.transform.info

(defclass GeneratorTransformInfoData (JObject)
  ())

(defvar GeneratorTransformInfoData.jcell_NAME :jnone)
(defun GeneratorTransformInfoData.jstatic_NAME ()
  (when (eq GeneratorTransformInfoData.jcell_NAME :jnone) (setq GeneratorTransformInfoData.jcell_NAME nil) (setq GeneratorTransformInfoData.jcell_NAME "GENERATOR_TRANSFORM_INFO_NAME"))
  GeneratorTransformInfoData.jcell_NAME)
(defun GeneratorTransformInfoData.jset_NAME (value) (setq GeneratorTransformInfoData.jcell_NAME value))
(gv-define-simple-setter GeneratorTransformInfoData.jstatic_NAME GeneratorTransformInfoData.jset_NAME)

    
(defun GeneratorTransformInfoData.jnew_0 ()
  (let ((this (make-instance 'GeneratorTransformInfoData)))
    (GeneratorTransformInfoData.jinit_0 this)
    this))

(defun GeneratorTransformInfoData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "GeneratorTransformInfoData" "org.allbinary.logic.visual.transform.info")

