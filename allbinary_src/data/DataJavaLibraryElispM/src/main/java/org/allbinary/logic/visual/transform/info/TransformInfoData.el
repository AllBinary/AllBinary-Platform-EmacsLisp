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

(defclass TransformInfoData (JObject)
  ((f_PARENT :initform nil)
   (f_MAPPED :initform nil)
   (f_NAME :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_CATEGORY :initform nil)
   (f_OBJECTFILENAME :initform nil)
   (f_OBJECT :initform nil)
   (f_OBJECTCONFIGFILENAME :initform nil)
   (f_OBJECTCONFIG :initform nil)
   (f_TEMPLATEFILENAME :initform nil)
   (f_TEMPLATE :initform nil)
   (f_DATAFILENAME :initform nil)
   (f_DATA :initform nil)
   (f_LABEL :initform nil)
   (f_OWNER :initform nil)
   (f_PARTIAL :initform nil)))

(defvar TransformInfoData.jcell_instance :jnone)
(defun TransformInfoData.jstatic_instance ()
  (when (eq TransformInfoData.jcell_instance :jnone) (setq TransformInfoData.jcell_instance nil) (setq TransformInfoData.jcell_instance (TransformInfoData.jnew_0)))
  TransformInfoData.jcell_instance)
(defun TransformInfoData.jset_instance (value) (setq TransformInfoData.jcell_instance value))
(gv-define-simple-setter TransformInfoData.jstatic_instance TransformInfoData.jset_instance)

    
(defun TransformInfoData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoData.jstatic_instance)))))

    
(defun TransformInfoData.jnew_0 ()
  (let ((this (make-instance 'TransformInfoData)))
    (TransformInfoData.jinit_0 this)
    this))

(defun TransformInfoData.jinit_0 (this)
    (setf (slot-value this 'f_PARENT) "TRANSFORM_INFO_PARENT")
    (setf (slot-value this 'f_MAPPED) "TRANSFORM_INFO_MAPPED")
    (setf (slot-value this 'f_NAME) "TRANSFORM_INFO_NAME")
    (setf (slot-value this 'f_DESCRIPTION) "TRANSFORM_INFO_DESCRIPTION")
    (setf (slot-value this 'f_CATEGORY) "TRANSFORM_INFO_CATEGORY")
    (setf (slot-value this 'f_OBJECTFILENAME) "TRANSFORM_INFO_OBJECTFILENAME")
    (setf (slot-value this 'f_OBJECT) "TRANSFORM_INFO_OBJECT")
    (setf (slot-value this 'f_OBJECTCONFIGFILENAME) "TRANSFORM_INFO_OBJECTCONFIGFILENAME")
    (setf (slot-value this 'f_OBJECTCONFIG) "TRANSFORM_INFO_OBJECTCONFIG")
    (setf (slot-value this 'f_TEMPLATEFILENAME) "TRANSFORM_INFO_TEMPLATEFILENAME")
    (setf (slot-value this 'f_TEMPLATE) "TRANSFORM_INFO_TEMPLATE")
    (setf (slot-value this 'f_DATAFILENAME) "TRANSFORM_INFO_DATAFILENAME")
    (setf (slot-value this 'f_DATA) "TRANSFORM_INFO_DATA")
    (setf (slot-value this 'f_LABEL) "TRANSFORM_INFO_LABEL")
    (setf (slot-value this 'f_OWNER) (JR.concat "OWNER_" (JR.lexicalField this 'f_NAME)))
    (setf (slot-value this 'f_PARTIAL) (JR.concat "PARTIAL_" (JR.lexicalField this 'f_NAME)))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformInfoData" "org.allbinary.logic.visual.transform.info")

