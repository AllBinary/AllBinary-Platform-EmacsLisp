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

(defclass PermissionItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote PermissionItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar PermissionItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun PermissionItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq PermissionItemsHelperFactory.jcell_CLASSNAME :jnone) (setq PermissionItemsHelperFactory.jcell_CLASSNAME nil) (setq PermissionItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.PermissionItemsHelper"))
  PermissionItemsHelperFactory.jcell_CLASSNAME)
(defun PermissionItemsHelperFactory.jset_CLASSNAME (value) (setq PermissionItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter PermissionItemsHelperFactory.jstatic_CLASSNAME PermissionItemsHelperFactory.jset_CLASSNAME)

(defvar PermissionItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun PermissionItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq PermissionItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq PermissionItemsHelperFactory.jcell_FACTORYNAME nil) (setq PermissionItemsHelperFactory.jcell_FACTORYNAME "PermissionItemsHelperFactory"))
  PermissionItemsHelperFactory.jcell_FACTORYNAME)
(defun PermissionItemsHelperFactory.jset_FACTORYNAME (value) (setq PermissionItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter PermissionItemsHelperFactory.jstatic_FACTORYNAME PermissionItemsHelperFactory.jset_FACTORYNAME)

    
(defun PermissionItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'PermissionItemsHelperFactory)))
    (PermissionItemsHelperFactory.jinit_0 this)
    this))

(defun PermissionItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PermissionItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (PermissionItemsHelperFactory.jstatic_FACTORYNAME) (PermissionItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "PermissionItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "PermissionItemsHelperFactory" "admin.taghelpers")

