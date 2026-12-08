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

(defclass InventoryRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote InventoryRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar InventoryRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun InventoryRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq InventoryRequestHelperFactory.jcell_CLASSNAME :jnone) (setq InventoryRequestHelperFactory.jcell_CLASSNAME nil) (setq InventoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.InventoryRequestHelper"))
  InventoryRequestHelperFactory.jcell_CLASSNAME)
(defun InventoryRequestHelperFactory.jset_CLASSNAME (value) (setq InventoryRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter InventoryRequestHelperFactory.jstatic_CLASSNAME InventoryRequestHelperFactory.jset_CLASSNAME)

(defvar InventoryRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun InventoryRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq InventoryRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq InventoryRequestHelperFactory.jcell_FACTORYNAME nil) (setq InventoryRequestHelperFactory.jcell_FACTORYNAME "InventoryRequestHelperFactory"))
  InventoryRequestHelperFactory.jcell_FACTORYNAME)
(defun InventoryRequestHelperFactory.jset_FACTORYNAME (value) (setq InventoryRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter InventoryRequestHelperFactory.jstatic_FACTORYNAME InventoryRequestHelperFactory.jset_FACTORYNAME)

    
(defun InventoryRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'InventoryRequestHelperFactory)))
    (InventoryRequestHelperFactory.jinit_0 this)
    this))

(defun InventoryRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this InventoryRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (InventoryRequestHelperFactory.jstatic_FACTORYNAME) (InventoryRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "InventoryRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "InventoryRequestHelperFactory" "admin.taghelpers")

