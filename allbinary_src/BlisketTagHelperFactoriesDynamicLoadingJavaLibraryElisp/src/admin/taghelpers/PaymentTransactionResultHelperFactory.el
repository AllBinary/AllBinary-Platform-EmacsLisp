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

(defclass PaymentTransactionResultHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PaymentTransactionResultHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PaymentTransactionResultHelperFactory.jcell_CLASSNAME :jnone)
(defun PaymentTransactionResultHelperFactory.jstatic_CLASSNAME ()
  (when (eq PaymentTransactionResultHelperFactory.jcell_CLASSNAME :jnone) (setq PaymentTransactionResultHelperFactory.jcell_CLASSNAME nil) (setq PaymentTransactionResultHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentTransactionResultHelper"))
  PaymentTransactionResultHelperFactory.jcell_CLASSNAME)
(defun PaymentTransactionResultHelperFactory.jset_CLASSNAME (value) (setq PaymentTransactionResultHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PaymentTransactionResultHelperFactory.jstatic_CLASSNAME PaymentTransactionResultHelperFactory.jset_CLASSNAME)

(defvar PaymentTransactionResultHelperFactory.jcell_FACTORYNAME :jnone)
(defun PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PaymentTransactionResultHelperFactory.jcell_FACTORYNAME :jnone) (setq PaymentTransactionResultHelperFactory.jcell_FACTORYNAME nil) (setq PaymentTransactionResultHelperFactory.jcell_FACTORYNAME "PaymentTransactionResultFactory"))
  PaymentTransactionResultHelperFactory.jcell_FACTORYNAME)
(defun PaymentTransactionResultHelperFactory.jset_FACTORYNAME (value) (setq PaymentTransactionResultHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME PaymentTransactionResultHelperFactory.jset_FACTORYNAME)

    
(defun PaymentTransactionResultHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionResultHelperFactory)))
    (PaymentTransactionResultHelperFactory.jinit_0 this)
    this))

(defun PaymentTransactionResultHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentTransactionResultHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PaymentTransactionResultHelperFactory.jstatic_FACTORYNAME) (PaymentTransactionResultHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PaymentTransactionResultHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PaymentTransactionResultHelperFactory" "admin.taghelpers")

