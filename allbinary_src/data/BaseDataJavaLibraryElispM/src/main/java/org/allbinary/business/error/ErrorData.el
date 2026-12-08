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
;;;; package org.allbinary.business.error

(defclass ErrorData (JObject)
  ((f_NAME :initform nil)
   (f_TEXT :initform nil)))

(defvar ErrorData.jcell_instance :jnone)
(defun ErrorData.jstatic_instance ()
  (when (eq ErrorData.jcell_instance :jnone) (setq ErrorData.jcell_instance nil) (setq ErrorData.jcell_instance (ErrorData.jnew_0)))
  ErrorData.jcell_instance)
(defun ErrorData.jset_instance (value) (setq ErrorData.jcell_instance value))
(gv-define-simple-setter ErrorData.jstatic_instance ErrorData.jset_instance)

    
(defun ErrorData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ErrorData.jstatic_instance)))))

    
(defun ErrorData.jnew_0 ()
  (let ((this (make-instance 'ErrorData)))
    (ErrorData.jinit_0 this)
    this))

(defun ErrorData.jinit_0 (this)
    (setf (slot-value this 'f_NAME) "ERROR_NAME")
    (setf (slot-value this 'f_TEXT) "ERROR_TEXT")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ErrorData" "org.allbinary.business.error")

