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

(defclass BasketHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasketHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasketHelperFactory.jcell_CLASSNAME :jnone)
(defun BasketHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasketHelperFactory.jcell_CLASSNAME :jnone) (setq BasketHelperFactory.jcell_CLASSNAME nil) (setq BasketHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasketHelper"))
  BasketHelperFactory.jcell_CLASSNAME)
(defun BasketHelperFactory.jset_CLASSNAME (value) (setq BasketHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasketHelperFactory.jstatic_CLASSNAME BasketHelperFactory.jset_CLASSNAME)

(defvar BasketHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasketHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasketHelperFactory.jcell_FACTORYNAME :jnone) (setq BasketHelperFactory.jcell_FACTORYNAME nil) (setq BasketHelperFactory.jcell_FACTORYNAME "BasketHelperFactory"))
  BasketHelperFactory.jcell_FACTORYNAME)
(defun BasketHelperFactory.jset_FACTORYNAME (value) (setq BasketHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasketHelperFactory.jstatic_FACTORYNAME BasketHelperFactory.jset_FACTORYNAME)

    
(defun BasketHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasketHelperFactory)))
    (BasketHelperFactory.jinit_0 this)
    this))

(defun BasketHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasketHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasketHelperFactory.jstatic_FACTORYNAME) (BasketHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasketHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasketHelperFactory" "admin.taghelpers")

