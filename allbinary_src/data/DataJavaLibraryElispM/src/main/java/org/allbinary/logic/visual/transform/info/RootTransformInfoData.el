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

(defclass RootTransformInfoData (JObject)
  ())

(defvar RootTransformInfoData.jcell_NAME :jnone)
(defun RootTransformInfoData.jstatic_NAME ()
  (when (eq RootTransformInfoData.jcell_NAME :jnone) (setq RootTransformInfoData.jcell_NAME nil) (setq RootTransformInfoData.jcell_NAME "ROOT_TRANSFORM_INFO_NAME"))
  RootTransformInfoData.jcell_NAME)
(defun RootTransformInfoData.jset_NAME (value) (setq RootTransformInfoData.jcell_NAME value))
(gv-define-simple-setter RootTransformInfoData.jstatic_NAME RootTransformInfoData.jset_NAME)

    
(defun RootTransformInfoData.jnew_0 ()
  (let ((this (make-instance 'RootTransformInfoData)))
    (RootTransformInfoData.jinit_0 this)
    this))

(defun RootTransformInfoData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "RootTransformInfoData" "org.allbinary.logic.visual.transform.info")

