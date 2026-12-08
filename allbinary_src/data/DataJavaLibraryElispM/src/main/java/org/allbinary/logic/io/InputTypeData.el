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
;;;; package org.allbinary.logic.io

(defclass InputTypeData (JObject)
  ((f_NAME :initform nil)))

(defvar InputTypeData.jcell_instance :jnone)
(defun InputTypeData.jstatic_instance ()
  (when (eq InputTypeData.jcell_instance :jnone) (setq InputTypeData.jcell_instance nil) (setq InputTypeData.jcell_instance (InputTypeData.jnew_0)))
  InputTypeData.jcell_instance)
(defun InputTypeData.jset_instance (value) (setq InputTypeData.jcell_instance value))
(gv-define-simple-setter InputTypeData.jstatic_instance InputTypeData.jset_instance)

    
(defun InputTypeData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputTypeData.jstatic_instance)))))

    
(defun InputTypeData.jnew_0 ()
  (let ((this (make-instance 'InputTypeData)))
    (InputTypeData.jinit_0 this)
    this))

(defun InputTypeData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "INPUT_TYPE_NAME")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "InputTypeData" "org.allbinary.logic.io")

