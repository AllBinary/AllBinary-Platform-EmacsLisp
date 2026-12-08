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
;;;; package org.allbinary.logic.visual.transform.info.data

(defclass TransformInfoDataData (JObject)
  ((f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar TransformInfoDataData.jcell_instance :jnone)
(defun TransformInfoDataData.jstatic_instance ()
  (when (eq TransformInfoDataData.jcell_instance :jnone) (setq TransformInfoDataData.jcell_instance nil) (setq TransformInfoDataData.jcell_instance (TransformInfoDataData.jnew_0)))
  TransformInfoDataData.jcell_instance)
(defun TransformInfoDataData.jset_instance (value) (setq TransformInfoDataData.jcell_instance value))
(gv-define-simple-setter TransformInfoDataData.jstatic_instance TransformInfoDataData.jset_instance)

    
(defun TransformInfoDataData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoDataData.jstatic_instance)))))

    
(defun TransformInfoDataData.jnew_0 ()
  (let ((this (make-instance 'TransformInfoDataData)))
    (TransformInfoDataData.jinit_0 this)
    this))

(defun TransformInfoDataData.jinit_0 (this)
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) (slot-value (CommonDataFileStrings.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformInfoDataData" "org.allbinary.logic.visual.transform.info.data")

