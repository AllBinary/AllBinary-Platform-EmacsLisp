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
;;;; package admin.taghelpers

(defclass BillingAddressHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BillingAddressHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BillingAddressHelperFactory.jcell_CLASSNAME :jnone)
(defun BillingAddressHelperFactory.jstatic_CLASSNAME ()
  (when (eq BillingAddressHelperFactory.jcell_CLASSNAME :jnone) (setq BillingAddressHelperFactory.jcell_CLASSNAME nil) (setq BillingAddressHelperFactory.jcell_CLASSNAME "admin.taghelpers.BillingAddressHelper"))
  BillingAddressHelperFactory.jcell_CLASSNAME)
(defun BillingAddressHelperFactory.jset_CLASSNAME (value) (setq BillingAddressHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BillingAddressHelperFactory.jstatic_CLASSNAME BillingAddressHelperFactory.jset_CLASSNAME)

(defvar BillingAddressHelperFactory.jcell_FACTORYNAME :jnone)
(defun BillingAddressHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BillingAddressHelperFactory.jcell_FACTORYNAME :jnone) (setq BillingAddressHelperFactory.jcell_FACTORYNAME nil) (setq BillingAddressHelperFactory.jcell_FACTORYNAME "BillingAddressHelperFactory"))
  BillingAddressHelperFactory.jcell_FACTORYNAME)
(defun BillingAddressHelperFactory.jset_FACTORYNAME (value) (setq BillingAddressHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BillingAddressHelperFactory.jstatic_FACTORYNAME BillingAddressHelperFactory.jset_FACTORYNAME)

    
(defun BillingAddressHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BillingAddressHelperFactory)))
    (BillingAddressHelperFactory.jinit_0 this)
    this))

(defun BillingAddressHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BillingAddressHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BillingAddressHelperFactory.jstatic_FACTORYNAME) (BillingAddressHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BillingAddressHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BillingAddressHelperFactory" "admin.taghelpers")

