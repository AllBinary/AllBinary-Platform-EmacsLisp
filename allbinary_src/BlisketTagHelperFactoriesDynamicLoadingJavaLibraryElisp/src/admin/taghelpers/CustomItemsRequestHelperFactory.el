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

(defclass CustomItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote CustomItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar CustomItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun CustomItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq CustomItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq CustomItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq CustomItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomItemsRequestHelper"))
  CustomItemsRequestHelperFactory.jcell_CLASSNAME)
(defun CustomItemsRequestHelperFactory.jset_CLASSNAME (value) (setq CustomItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter CustomItemsRequestHelperFactory.jstatic_CLASSNAME CustomItemsRequestHelperFactory.jset_CLASSNAME)

(defvar CustomItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun CustomItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq CustomItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq CustomItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq CustomItemsRequestHelperFactory.jcell_FACTORYNAME "CustomItemsRequestHelperFactory"))
  CustomItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun CustomItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq CustomItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter CustomItemsRequestHelperFactory.jstatic_FACTORYNAME CustomItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun CustomItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'CustomItemsRequestHelperFactory)))
    (CustomItemsRequestHelperFactory.jinit_0 this)
    this))

(defun CustomItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this CustomItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (CustomItemsRequestHelperFactory.jstatic_FACTORYNAME) (CustomItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "CustomItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "CustomItemsRequestHelperFactory" "admin.taghelpers")

