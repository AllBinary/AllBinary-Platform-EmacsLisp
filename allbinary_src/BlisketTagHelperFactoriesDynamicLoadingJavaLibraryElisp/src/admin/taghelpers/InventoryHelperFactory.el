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

(defclass InventoryHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote InventoryHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar InventoryHelperFactory.jcell_CLASSNAME :jnone)
(defun InventoryHelperFactory.jstatic_CLASSNAME ()
  (when (eq InventoryHelperFactory.jcell_CLASSNAME :jnone) (setq InventoryHelperFactory.jcell_CLASSNAME nil) (setq InventoryHelperFactory.jcell_CLASSNAME "admin.taghelpers.InventoryHelper"))
  InventoryHelperFactory.jcell_CLASSNAME)
(defun InventoryHelperFactory.jset_CLASSNAME (value) (setq InventoryHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter InventoryHelperFactory.jstatic_CLASSNAME InventoryHelperFactory.jset_CLASSNAME)

(defvar InventoryHelperFactory.jcell_FACTORYNAME :jnone)
(defun InventoryHelperFactory.jstatic_FACTORYNAME ()
  (when (eq InventoryHelperFactory.jcell_FACTORYNAME :jnone) (setq InventoryHelperFactory.jcell_FACTORYNAME nil) (setq InventoryHelperFactory.jcell_FACTORYNAME "InventoryHelperFactory"))
  InventoryHelperFactory.jcell_FACTORYNAME)
(defun InventoryHelperFactory.jset_FACTORYNAME (value) (setq InventoryHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter InventoryHelperFactory.jstatic_FACTORYNAME InventoryHelperFactory.jset_FACTORYNAME)

    
(defun InventoryHelperFactory.jnew_0 ()
  (let ((this (make-instance 'InventoryHelperFactory)))
    (InventoryHelperFactory.jinit_0 this)
    this))

(defun InventoryHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this InventoryHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (InventoryHelperFactory.jstatic_FACTORYNAME) (InventoryHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "InventoryHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "InventoryHelperFactory" "admin.taghelpers")

