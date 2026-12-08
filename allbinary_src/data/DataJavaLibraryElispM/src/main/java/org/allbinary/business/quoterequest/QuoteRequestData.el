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
;;;; package org.allbinary.business.quoterequest

(defclass QuoteRequestData (JObject)
  ((f_ID :initform nil)
   (f_PROJECT_INFO :initform nil)
   (f_CUSTOMER_COMMENTS :initform nil)
   (f_BUDGET :initform nil)
   (f_TIMEFRAME :initform nil)
   (f_COMMENTS :initform nil)))

(defvar QuoteRequestData.jcell_instance :jnone)
(defun QuoteRequestData.jstatic_instance ()
  (when (eq QuoteRequestData.jcell_instance :jnone) (setq QuoteRequestData.jcell_instance nil) (setq QuoteRequestData.jcell_instance (QuoteRequestData.jnew_0)))
  QuoteRequestData.jcell_instance)
(defun QuoteRequestData.jset_instance (value) (setq QuoteRequestData.jcell_instance value))
(gv-define-simple-setter QuoteRequestData.jstatic_instance QuoteRequestData.jset_instance)

    
(defun QuoteRequestData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (QuoteRequestData.jstatic_instance)))))

    
(defun QuoteRequestData.jnew_0 ()
  (let ((this (make-instance 'QuoteRequestData)))
    (QuoteRequestData.jinit_0 this)
    this))

(defun QuoteRequestData.jinit_0 (this)
    (setf (slot-value this 'f_ID) "QUOTEREQUEST_ID")
    (setf (slot-value this 'f_PROJECT_INFO) "QUOTEREQUEST_PROJECT_INFO")
    (setf (slot-value this 'f_CUSTOMER_COMMENTS) "QUOTEREQUEST_CUSTOMER_COMMENTS")
    (setf (slot-value this 'f_BUDGET) "QUOTEREQUEST_BUDGET")
    (setf (slot-value this 'f_TIMEFRAME) "QUOTEREQUEST_TIMEFRAME")
    (setf (slot-value this 'f_COMMENTS) "QUOTEREQUEST_COMMENTS")
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "QuoteRequestData" "org.allbinary.business.quoterequest")

