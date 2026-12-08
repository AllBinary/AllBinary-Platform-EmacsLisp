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

(defclass CustomItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote CustomItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar CustomItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun CustomItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq CustomItemsHelperFactory.jcell_CLASSNAME :jnone) (setq CustomItemsHelperFactory.jcell_CLASSNAME nil) (setq CustomItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomItemsHelper"))
  CustomItemsHelperFactory.jcell_CLASSNAME)
(defun CustomItemsHelperFactory.jset_CLASSNAME (value) (setq CustomItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter CustomItemsHelperFactory.jstatic_CLASSNAME CustomItemsHelperFactory.jset_CLASSNAME)

(defvar CustomItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun CustomItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq CustomItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq CustomItemsHelperFactory.jcell_FACTORYNAME nil) (setq CustomItemsHelperFactory.jcell_FACTORYNAME "CustomItemselperFactory"))
  CustomItemsHelperFactory.jcell_FACTORYNAME)
(defun CustomItemsHelperFactory.jset_FACTORYNAME (value) (setq CustomItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter CustomItemsHelperFactory.jstatic_FACTORYNAME CustomItemsHelperFactory.jset_FACTORYNAME)

    
(defun CustomItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'CustomItemsHelperFactory)))
    (CustomItemsHelperFactory.jinit_0 this)
    this))

(defun CustomItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this CustomItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (CustomItemsHelperFactory.jstatic_FACTORYNAME) (CustomItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "CustomItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "CustomItemsHelperFactory" "admin.taghelpers")

