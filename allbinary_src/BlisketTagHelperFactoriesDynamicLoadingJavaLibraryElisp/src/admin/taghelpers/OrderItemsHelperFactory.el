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

(defclass OrderItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote OrderItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar OrderItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun OrderItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq OrderItemsHelperFactory.jcell_CLASSNAME :jnone) (setq OrderItemsHelperFactory.jcell_CLASSNAME nil) (setq OrderItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderItemsHelper"))
  OrderItemsHelperFactory.jcell_CLASSNAME)
(defun OrderItemsHelperFactory.jset_CLASSNAME (value) (setq OrderItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter OrderItemsHelperFactory.jstatic_CLASSNAME OrderItemsHelperFactory.jset_CLASSNAME)

(defvar OrderItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun OrderItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq OrderItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq OrderItemsHelperFactory.jcell_FACTORYNAME nil) (setq OrderItemsHelperFactory.jcell_FACTORYNAME "OrderItemsHelperFactory"))
  OrderItemsHelperFactory.jcell_FACTORYNAME)
(defun OrderItemsHelperFactory.jset_FACTORYNAME (value) (setq OrderItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter OrderItemsHelperFactory.jstatic_FACTORYNAME OrderItemsHelperFactory.jset_FACTORYNAME)

    
(defun OrderItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'OrderItemsHelperFactory)))
    (OrderItemsHelperFactory.jinit_0 this)
    this))

(defun OrderItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this OrderItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (OrderItemsHelperFactory.jstatic_FACTORYNAME) (OrderItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "OrderItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "OrderItemsHelperFactory" "admin.taghelpers")

