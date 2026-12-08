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
;;;; package org.allbinary.logic.visual.transform.template

(defclass XslData (JObject)
  ((f_NAME :initform nil)
   (f_ROOT_IMPORT_URI :initform nil)))

(defvar XslData.jcell_instance :jnone)
(defun XslData.jstatic_instance ()
  (when (eq XslData.jcell_instance :jnone) (setq XslData.jcell_instance nil) (setq XslData.jcell_instance (XslData.jnew_0)))
  XslData.jcell_instance)
(defun XslData.jset_instance (value) (setq XslData.jcell_instance value))
(gv-define-simple-setter XslData.jstatic_instance XslData.jset_instance)

    
(defun XslData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (XslData.jstatic_instance)))))

    
(defun XslData.jnew_0 ()
  (let ((this (make-instance 'XslData)))
    (XslData.jinit_0 this)
    this))

(defun XslData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "XSL_NAME")
    (setf (slot-value this 'f_ROOT_IMPORT_URI) "ROOT_IMPORT_URI")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "XslData" "org.allbinary.logic.visual.transform.template")

