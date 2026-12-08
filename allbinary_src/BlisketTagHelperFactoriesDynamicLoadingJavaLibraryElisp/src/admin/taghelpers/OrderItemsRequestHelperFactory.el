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

(defclass OrderItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote OrderItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar OrderItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun OrderItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq OrderItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq OrderItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq OrderItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderItemsRequestHelper"))
  OrderItemsRequestHelperFactory.jcell_CLASSNAME)
(defun OrderItemsRequestHelperFactory.jset_CLASSNAME (value) (setq OrderItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter OrderItemsRequestHelperFactory.jstatic_CLASSNAME OrderItemsRequestHelperFactory.jset_CLASSNAME)

(defvar OrderItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun OrderItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq OrderItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq OrderItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq OrderItemsRequestHelperFactory.jcell_FACTORYNAME "OrderItemsRequestHelperFactory"))
  OrderItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun OrderItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq OrderItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter OrderItemsRequestHelperFactory.jstatic_FACTORYNAME OrderItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun OrderItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'OrderItemsRequestHelperFactory)))
    (OrderItemsRequestHelperFactory.jinit_0 this)
    this))

(defun OrderItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this OrderItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (OrderItemsRequestHelperFactory.jstatic_FACTORYNAME) (OrderItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "OrderItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "OrderItemsRequestHelperFactory" "admin.taghelpers")

