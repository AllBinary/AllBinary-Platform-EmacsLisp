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

(defclass ShippingAddressHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote ShippingAddressHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar ShippingAddressHelperFactory.jcell_CLASSNAME :jnone)
(defun ShippingAddressHelperFactory.jstatic_CLASSNAME ()
  (when (eq ShippingAddressHelperFactory.jcell_CLASSNAME :jnone) (setq ShippingAddressHelperFactory.jcell_CLASSNAME nil) (setq ShippingAddressHelperFactory.jcell_CLASSNAME "admin.taghelpers.ShippingAddressHelper"))
  ShippingAddressHelperFactory.jcell_CLASSNAME)
(defun ShippingAddressHelperFactory.jset_CLASSNAME (value) (setq ShippingAddressHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter ShippingAddressHelperFactory.jstatic_CLASSNAME ShippingAddressHelperFactory.jset_CLASSNAME)

(defvar ShippingAddressHelperFactory.jcell_FACTORYNAME :jnone)
(defun ShippingAddressHelperFactory.jstatic_FACTORYNAME ()
  (when (eq ShippingAddressHelperFactory.jcell_FACTORYNAME :jnone) (setq ShippingAddressHelperFactory.jcell_FACTORYNAME nil) (setq ShippingAddressHelperFactory.jcell_FACTORYNAME "ShippingAddressHelperFactory"))
  ShippingAddressHelperFactory.jcell_FACTORYNAME)
(defun ShippingAddressHelperFactory.jset_FACTORYNAME (value) (setq ShippingAddressHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter ShippingAddressHelperFactory.jstatic_FACTORYNAME ShippingAddressHelperFactory.jset_FACTORYNAME)

    
(defun ShippingAddressHelperFactory.jnew_0 ()
  (let ((this (make-instance 'ShippingAddressHelperFactory)))
    (ShippingAddressHelperFactory.jinit_0 this)
    this))

(defun ShippingAddressHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this ShippingAddressHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (ShippingAddressHelperFactory.jstatic_FACTORYNAME) (ShippingAddressHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "ShippingAddressHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "ShippingAddressHelperFactory" "admin.taghelpers")

