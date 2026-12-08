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
;;;; package org.allbinary.logic.visual.transform.info.viewObject

(defclass TransformInfoObjectData (JObject)
  ((f_UNCRYPTED_EXTENSION :initform nil)
   (f_ENCRYPTED_EXTENSION :initform nil)))

(defvar TransformInfoObjectData.jcell_instance :jnone)
(defun TransformInfoObjectData.jstatic_instance ()
  (when (eq TransformInfoObjectData.jcell_instance :jnone) (setq TransformInfoObjectData.jcell_instance nil) (setq TransformInfoObjectData.jcell_instance (TransformInfoObjectData.jnew_0)))
  TransformInfoObjectData.jcell_instance)
(defun TransformInfoObjectData.jset_instance (value) (setq TransformInfoObjectData.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectData.jstatic_instance TransformInfoObjectData.jset_instance)

    
(defun TransformInfoObjectData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectData.jstatic_instance)))))

    
(defun TransformInfoObjectData.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectData)))
    (TransformInfoObjectData.jinit_0 this)
    this))

(defun TransformInfoObjectData.jinit_0 (this)
    (setf (slot-value this 'f_UNCRYPTED_EXTENSION) "class")
    (setf (slot-value this 'f_ENCRYPTED_EXTENSION) "abw")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "TransformInfoObjectData" "org.allbinary.logic.visual.transform.info.viewObject")

