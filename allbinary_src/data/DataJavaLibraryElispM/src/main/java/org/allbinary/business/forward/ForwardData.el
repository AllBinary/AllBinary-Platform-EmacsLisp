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
;;;; package org.allbinary.business.forward

(defclass ForwardData (JObject)
  ((f_PAGE :initform nil)
   (f_NAME :initform nil)
   (f_VALUE :initform nil)))

(defvar ForwardData.jcell_instance :jnone)
(defun ForwardData.jstatic_instance ()
  (when (eq ForwardData.jcell_instance :jnone) (setq ForwardData.jcell_instance nil) (setq ForwardData.jcell_instance (ForwardData.jnew_0)))
  ForwardData.jcell_instance)
(defun ForwardData.jset_instance (value) (setq ForwardData.jcell_instance value))
(gv-define-simple-setter ForwardData.jstatic_instance ForwardData.jset_instance)

    
(defun ForwardData.jnew_0 ()
  (let ((this (make-instance 'ForwardData)))
    (ForwardData.jinit_0 this)
    this))

(defun ForwardData.jinit_0 (this)
    (setf (slot-value this 'f_PAGE) "FORWARD_PAGE")
    (setf (slot-value this 'f_NAME) "FORWARD_NAME")
    (setf (slot-value this 'f_VALUE) "FORWARD_VALUE")
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ForwardData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ForwardData.jstatic_instance)))))


(JR.classPackage "ForwardData" "org.allbinary.business.forward")

