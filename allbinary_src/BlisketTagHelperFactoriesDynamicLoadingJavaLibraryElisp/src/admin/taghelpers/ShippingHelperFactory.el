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

(defclass ShippingHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote ShippingHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar ShippingHelperFactory.jcell_CLASSNAME :jnone)
(defun ShippingHelperFactory.jstatic_CLASSNAME ()
  (when (eq ShippingHelperFactory.jcell_CLASSNAME :jnone) (setq ShippingHelperFactory.jcell_CLASSNAME nil) (setq ShippingHelperFactory.jcell_CLASSNAME "admin.taghelpers.ShippingHelper"))
  ShippingHelperFactory.jcell_CLASSNAME)
(defun ShippingHelperFactory.jset_CLASSNAME (value) (setq ShippingHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter ShippingHelperFactory.jstatic_CLASSNAME ShippingHelperFactory.jset_CLASSNAME)

(defvar ShippingHelperFactory.jcell_FACTORYNAME :jnone)
(defun ShippingHelperFactory.jstatic_FACTORYNAME ()
  (when (eq ShippingHelperFactory.jcell_FACTORYNAME :jnone) (setq ShippingHelperFactory.jcell_FACTORYNAME nil) (setq ShippingHelperFactory.jcell_FACTORYNAME "ShippingHelperFactory"))
  ShippingHelperFactory.jcell_FACTORYNAME)
(defun ShippingHelperFactory.jset_FACTORYNAME (value) (setq ShippingHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter ShippingHelperFactory.jstatic_FACTORYNAME ShippingHelperFactory.jset_FACTORYNAME)

    
(defun ShippingHelperFactory.jnew_0 ()
  (let ((this (make-instance 'ShippingHelperFactory)))
    (ShippingHelperFactory.jinit_0 this)
    this))

(defun ShippingHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this ShippingHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (ShippingHelperFactory.jstatic_FACTORYNAME) (ShippingHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "ShippingHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "ShippingHelperFactory" "admin.taghelpers")

