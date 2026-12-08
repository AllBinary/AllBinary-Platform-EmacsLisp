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

(defclass PermissionItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PermissionItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PermissionItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun PermissionItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq PermissionItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq PermissionItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq PermissionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.PermissionItemsRequestHelper"))
  PermissionItemsRequestHelperFactory.jcell_CLASSNAME)
(defun PermissionItemsRequestHelperFactory.jset_CLASSNAME (value) (setq PermissionItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PermissionItemsRequestHelperFactory.jstatic_CLASSNAME PermissionItemsRequestHelperFactory.jset_CLASSNAME)

(defvar PermissionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PermissionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq PermissionItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq PermissionItemsRequestHelperFactory.jcell_FACTORYNAME "PermissionItemsRequestHelperFactory"))
  PermissionItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun PermissionItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq PermissionItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME PermissionItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun PermissionItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PermissionItemsRequestHelperFactory)))
    (PermissionItemsRequestHelperFactory.jinit_0 this)
    this))

(defun PermissionItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PermissionItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME) (PermissionItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PermissionItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PermissionItemsRequestHelperFactory" "admin.taghelpers")

