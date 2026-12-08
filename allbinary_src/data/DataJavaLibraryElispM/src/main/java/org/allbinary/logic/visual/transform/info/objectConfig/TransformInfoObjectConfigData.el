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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig

(defclass TransformInfoObjectConfigData (JObject)
  ((f_NAME :initform nil)
   (f_VARKEY :initform nil)
   (f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar TransformInfoObjectConfigData.jcell_instance :jnone)
(defun TransformInfoObjectConfigData.jstatic_instance ()
  (when (eq TransformInfoObjectConfigData.jcell_instance :jnone) (setq TransformInfoObjectConfigData.jcell_instance nil) (setq TransformInfoObjectConfigData.jcell_instance (TransformInfoObjectConfigData.jnew_0)))
  TransformInfoObjectConfigData.jcell_instance)
(defun TransformInfoObjectConfigData.jset_instance (value) (setq TransformInfoObjectConfigData.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectConfigData.jstatic_instance TransformInfoObjectConfigData.jset_instance)

    
(defun TransformInfoObjectConfigData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectConfigData.jstatic_instance)))))

    
(defun TransformInfoObjectConfigData.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigData)))
    (TransformInfoObjectConfigData.jinit_0 this)
    this))

(defun TransformInfoObjectConfigData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "OBJECTCONFIG_NAME")
    (setf (slot-value this 'f_VARKEY) "$")
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformInfoObjectConfigData" "org.allbinary.logic.visual.transform.info.objectConfig")

