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

(defclass PaymentHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PaymentHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PaymentHelperFactory.jcell_CLASSNAME :jnone)
(defun PaymentHelperFactory.jstatic_CLASSNAME ()
  (when (eq PaymentHelperFactory.jcell_CLASSNAME :jnone) (setq PaymentHelperFactory.jcell_CLASSNAME nil) (setq PaymentHelperFactory.jcell_CLASSNAME "admin.taghelpers.PaymentHelper"))
  PaymentHelperFactory.jcell_CLASSNAME)
(defun PaymentHelperFactory.jset_CLASSNAME (value) (setq PaymentHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PaymentHelperFactory.jstatic_CLASSNAME PaymentHelperFactory.jset_CLASSNAME)

(defvar PaymentHelperFactory.jcell_FACTORYNAME :jnone)
(defun PaymentHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PaymentHelperFactory.jcell_FACTORYNAME :jnone) (setq PaymentHelperFactory.jcell_FACTORYNAME nil) (setq PaymentHelperFactory.jcell_FACTORYNAME "PaymentHelperFactory"))
  PaymentHelperFactory.jcell_FACTORYNAME)
(defun PaymentHelperFactory.jset_FACTORYNAME (value) (setq PaymentHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PaymentHelperFactory.jstatic_FACTORYNAME PaymentHelperFactory.jset_FACTORYNAME)

    
(defun PaymentHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentHelperFactory)))
    (PaymentHelperFactory.jinit_0 this)
    this))

(defun PaymentHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PaymentHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PaymentHelperFactory.jstatic_FACTORYNAME) (PaymentHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PaymentHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PaymentHelperFactory" "admin.taghelpers")

