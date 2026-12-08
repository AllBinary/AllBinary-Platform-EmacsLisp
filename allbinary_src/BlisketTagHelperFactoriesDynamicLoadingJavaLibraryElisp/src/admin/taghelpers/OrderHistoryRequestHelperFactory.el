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

(defclass OrderHistoryRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote OrderHistoryRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar OrderHistoryRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun OrderHistoryRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq OrderHistoryRequestHelperFactory.jcell_CLASSNAME :jnone) (setq OrderHistoryRequestHelperFactory.jcell_CLASSNAME nil) (setq OrderHistoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderHistoryRequestHelper"))
  OrderHistoryRequestHelperFactory.jcell_CLASSNAME)
(defun OrderHistoryRequestHelperFactory.jset_CLASSNAME (value) (setq OrderHistoryRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter OrderHistoryRequestHelperFactory.jstatic_CLASSNAME OrderHistoryRequestHelperFactory.jset_CLASSNAME)

(defvar OrderHistoryRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq OrderHistoryRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq OrderHistoryRequestHelperFactory.jcell_FACTORYNAME nil) (setq OrderHistoryRequestHelperFactory.jcell_FACTORYNAME "OrderHistoryRequestHelperFactory"))
  OrderHistoryRequestHelperFactory.jcell_FACTORYNAME)
(defun OrderHistoryRequestHelperFactory.jset_FACTORYNAME (value) (setq OrderHistoryRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME OrderHistoryRequestHelperFactory.jset_FACTORYNAME)

    
(defun OrderHistoryRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryRequestHelperFactory)))
    (OrderHistoryRequestHelperFactory.jinit_0 this)
    this))

(defun OrderHistoryRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this OrderHistoryRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (OrderHistoryRequestHelperFactory.jstatic_FACTORYNAME) (OrderHistoryRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "OrderHistoryRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "OrderHistoryRequestHelperFactory" "admin.taghelpers")

