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

(defclass CustomizerTransformInfoData (JObject)
  ())

(defvar CustomizerTransformInfoData.jcell_NAME :jnone)
(defun CustomizerTransformInfoData.jstatic_NAME ()
  (when (eq CustomizerTransformInfoData.jcell_NAME :jnone) (setq CustomizerTransformInfoData.jcell_NAME nil) (setq CustomizerTransformInfoData.jcell_NAME "CUSTOMIZER_TRANSFORM_INFO_NAME"))
  CustomizerTransformInfoData.jcell_NAME)
(defun CustomizerTransformInfoData.jset_NAME (value) (setq CustomizerTransformInfoData.jcell_NAME value))
(gv-define-simple-setter CustomizerTransformInfoData.jstatic_NAME CustomizerTransformInfoData.jset_NAME)

    
(defun CustomizerTransformInfoData.jnew_0 ()
  (let ((this (make-instance 'CustomizerTransformInfoData)))
    (CustomizerTransformInfoData.jinit_0 this)
    this))

(defun CustomizerTransformInfoData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "CustomizerTransformInfoData" "org.allbinary.logic.visual.transform.info")

