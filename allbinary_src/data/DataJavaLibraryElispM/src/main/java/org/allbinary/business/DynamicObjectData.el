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
;;;; package org.allbinary.business

(defclass DynamicObjectData (JObject)
  ())

(defvar DynamicObjectData.jcell_NAME :jnone)
(defun DynamicObjectData.jstatic_NAME ()
  (when (eq DynamicObjectData.jcell_NAME :jnone) (setq DynamicObjectData.jcell_NAME nil) (setq DynamicObjectData.jcell_NAME "DYNAMICCOMPONENT_NAME"))
  DynamicObjectData.jcell_NAME)
(defun DynamicObjectData.jset_NAME (value) (setq DynamicObjectData.jcell_NAME value))
(gv-define-simple-setter DynamicObjectData.jstatic_NAME DynamicObjectData.jset_NAME)

    
(defun DynamicObjectData.jnew_0 ()
  (let ((this (make-instance 'DynamicObjectData)))
    (DynamicObjectData.jinit_0 this)
    this))

(defun DynamicObjectData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "DynamicObjectData" "org.allbinary.business")

