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

(defclass PaymentProcessHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PaymentProcessHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PaymentProcessHelperFactory.jcell_CLASSNAME :jnone)
(defun PaymentProcessHelperFactory.jstatic_CLASSNAME ()
  (when (eq PaymentProcessHelperFactory.jcell_CLASSNAME :jnone) (setq PaymentProcessHelperFactory.jcell_CLASSNAME nil) (setq PaymentProcessHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentProcessHelper"))
  PaymentProcessHelperFactory.jcell_CLASSNAME)
(defun PaymentProcessHelperFactory.jset_CLASSNAME (value) (setq PaymentProcessHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PaymentProcessHelperFactory.jstatic_CLASSNAME PaymentProcessHelperFactory.jset_CLASSNAME)

(defvar PaymentProcessHelperFactory.jcell_FACTORYNAME :jnone)
(defun PaymentProcessHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PaymentProcessHelperFactory.jcell_FACTORYNAME :jnone) (setq PaymentProcessHelperFactory.jcell_FACTORYNAME nil) (setq PaymentProcessHelperFactory.jcell_FACTORYNAME "PaymentProcessFactory"))
  PaymentProcessHelperFactory.jcell_FACTORYNAME)
(defun PaymentProcessHelperFactory.jset_FACTORYNAME (value) (setq PaymentProcessHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PaymentProcessHelperFactory.jstatic_FACTORYNAME PaymentProcessHelperFactory.jset_FACTORYNAME)

    
(defun PaymentProcessHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentProcessHelperFactory)))
    (PaymentProcessHelperFactory.jinit_0 this)
    this))

(defun PaymentProcessHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentProcessHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PaymentProcessHelperFactory.jstatic_FACTORYNAME) (PaymentProcessHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PaymentProcessHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PaymentProcessHelperFactory" "admin.taghelpers")

