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

(defclass PaymentTransactionHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PaymentTransactionHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PaymentTransactionHelperFactory.jcell_CLASSNAME :jnone)
(defun PaymentTransactionHelperFactory.jstatic_CLASSNAME ()
  (when (eq PaymentTransactionHelperFactory.jcell_CLASSNAME :jnone) (setq PaymentTransactionHelperFactory.jcell_CLASSNAME nil) (setq PaymentTransactionHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentTransactionHelper"))
  PaymentTransactionHelperFactory.jcell_CLASSNAME)
(defun PaymentTransactionHelperFactory.jset_CLASSNAME (value) (setq PaymentTransactionHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PaymentTransactionHelperFactory.jstatic_CLASSNAME PaymentTransactionHelperFactory.jset_CLASSNAME)

(defvar PaymentTransactionHelperFactory.jcell_FACTORYNAME :jnone)
(defun PaymentTransactionHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PaymentTransactionHelperFactory.jcell_FACTORYNAME :jnone) (setq PaymentTransactionHelperFactory.jcell_FACTORYNAME nil) (setq PaymentTransactionHelperFactory.jcell_FACTORYNAME "PaymentTransactionFactory"))
  PaymentTransactionHelperFactory.jcell_FACTORYNAME)
(defun PaymentTransactionHelperFactory.jset_FACTORYNAME (value) (setq PaymentTransactionHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PaymentTransactionHelperFactory.jstatic_FACTORYNAME PaymentTransactionHelperFactory.jset_FACTORYNAME)

    
(defun PaymentTransactionHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionHelperFactory)))
    (PaymentTransactionHelperFactory.jinit_0 this)
    this))

(defun PaymentTransactionHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentTransactionHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PaymentTransactionHelperFactory.jstatic_FACTORYNAME) (PaymentTransactionHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PaymentTransactionHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PaymentTransactionHelperFactory" "admin.taghelpers")

