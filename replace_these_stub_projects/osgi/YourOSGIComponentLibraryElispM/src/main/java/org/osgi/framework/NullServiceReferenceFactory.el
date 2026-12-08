;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.osgi.framework

(defclass NullServiceReferenceFactory (JObject)
  ((f_NULL_SERVICE_REFERENCE :initform nil)))

(defvar NullServiceReferenceFactory.jcell_instance :jnone)
(defun NullServiceReferenceFactory.jstatic_instance ()
  (when (eq NullServiceReferenceFactory.jcell_instance :jnone) (setq NullServiceReferenceFactory.jcell_instance nil) (setq NullServiceReferenceFactory.jcell_instance (NullServiceReferenceFactory.jnew_0)))
  NullServiceReferenceFactory.jcell_instance)
(defun NullServiceReferenceFactory.jset_instance (value) (setq NullServiceReferenceFactory.jcell_instance value))
(gv-define-simple-setter NullServiceReferenceFactory.jstatic_instance NullServiceReferenceFactory.jset_instance)

(defun NullServiceReferenceFactory.jnew_0 ()
  (let ((this (make-instance 'NullServiceReferenceFactory)))
    (NullServiceReferenceFactory.jinit_0 this)
    this))

(defun NullServiceReferenceFactory.jinit_0 (this)
    (setf (slot-value this 'f_NULL_SERVICE_REFERENCE) (NullServiceReference.jnew_0))
  this)

    
(defun NullServiceReferenceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullServiceReferenceFactory.jstatic_instance)))))


(JR.classPackage "NullServiceReferenceFactory" "org.osgi.framework")

