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

(defclass XmlOptionItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote XmlOptionItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.XmlOptionItemsRequestHelper"))
  XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME)
(defun XmlOptionItemsRequestHelperFactory.jset_CLASSNAME (value) (setq XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME XmlOptionItemsRequestHelperFactory.jset_CLASSNAME)

(defvar XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME "XmlOptionHelperFactory"))
  XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun XmlOptionItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME XmlOptionItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun XmlOptionItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'XmlOptionItemsRequestHelperFactory)))
    (XmlOptionItemsRequestHelperFactory.jinit_0 this)
    this))

(defun XmlOptionItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this XmlOptionItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME) (XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "XmlOptionItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "XmlOptionItemsRequestHelperFactory" "admin.taghelpers")

