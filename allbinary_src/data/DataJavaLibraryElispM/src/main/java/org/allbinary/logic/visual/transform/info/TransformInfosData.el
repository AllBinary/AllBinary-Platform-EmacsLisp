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

(defclass TransformInfosData (JObject)
  ((f_NAME :initform nil)
   (f_GROUP :initform nil)
   (f_ALL :initform nil)
   (f_PREVIEW :initform nil)
   (f_SMALL_PREVIEW :initform nil)))

(defvar TransformInfosData.jcell_instance :jnone)
(defun TransformInfosData.jstatic_instance ()
  (when (eq TransformInfosData.jcell_instance :jnone) (setq TransformInfosData.jcell_instance nil) (setq TransformInfosData.jcell_instance (TransformInfosData.jnew_0)))
  TransformInfosData.jcell_instance)
(defun TransformInfosData.jset_instance (value) (setq TransformInfosData.jcell_instance value))
(gv-define-simple-setter TransformInfosData.jstatic_instance TransformInfosData.jset_instance)

    
(defun TransformInfosData.jnew_0 ()
  (let ((this (make-instance 'TransformInfosData)))
    (TransformInfosData.jinit_0 this)
    this))

(defun TransformInfosData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "TRANSFORM_INFOS_NAME")
    (setf (slot-value this 'f_GROUP) "TRANSFORM_INFOS_GROUP")
    (setf (slot-value this 'f_ALL) "TRANSFORM_INFOS_ALL")
    (setf (slot-value this 'f_PREVIEW) "TRANSFORM_INFOS_PREVIEW")
    (setf (slot-value this 'f_SMALL_PREVIEW) "TRANSFORM_INFOS_SMALL_PREVIEW")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TransformInfosData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfosData.jstatic_instance)))))


(JR.classPackage "TransformInfosData" "org.allbinary.logic.visual.transform.info")

