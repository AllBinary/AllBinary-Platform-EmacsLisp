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

(defclass PaymentGatewayHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PaymentGatewayHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PaymentGatewayHelperFactory.jcell_CLASSNAME :jnone)
(defun PaymentGatewayHelperFactory.jstatic_CLASSNAME ()
  (when (eq PaymentGatewayHelperFactory.jcell_CLASSNAME :jnone) (setq PaymentGatewayHelperFactory.jcell_CLASSNAME nil) (setq PaymentGatewayHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentGatewayHelper"))
  PaymentGatewayHelperFactory.jcell_CLASSNAME)
(defun PaymentGatewayHelperFactory.jset_CLASSNAME (value) (setq PaymentGatewayHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PaymentGatewayHelperFactory.jstatic_CLASSNAME PaymentGatewayHelperFactory.jset_CLASSNAME)

(defvar PaymentGatewayHelperFactory.jcell_FACTORYNAME :jnone)
(defun PaymentGatewayHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PaymentGatewayHelperFactory.jcell_FACTORYNAME :jnone) (setq PaymentGatewayHelperFactory.jcell_FACTORYNAME nil) (setq PaymentGatewayHelperFactory.jcell_FACTORYNAME "PaymentGatewayFactory"))
  PaymentGatewayHelperFactory.jcell_FACTORYNAME)
(defun PaymentGatewayHelperFactory.jset_FACTORYNAME (value) (setq PaymentGatewayHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PaymentGatewayHelperFactory.jstatic_FACTORYNAME PaymentGatewayHelperFactory.jset_FACTORYNAME)

    
(defun PaymentGatewayHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayHelperFactory)))
    (PaymentGatewayHelperFactory.jinit_0 this)
    this))

(defun PaymentGatewayHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentGatewayHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PaymentGatewayHelperFactory.jstatic_FACTORYNAME) (PaymentGatewayHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PaymentGatewayHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PaymentGatewayHelperFactory" "admin.taghelpers")

