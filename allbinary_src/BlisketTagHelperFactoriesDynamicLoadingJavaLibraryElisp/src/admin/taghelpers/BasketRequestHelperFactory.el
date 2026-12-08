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

(defclass BasketRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasketRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasketRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun BasketRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasketRequestHelperFactory.jcell_CLASSNAME :jnone) (setq BasketRequestHelperFactory.jcell_CLASSNAME nil) (setq BasketRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasketRequestHelper"))
  BasketRequestHelperFactory.jcell_CLASSNAME)
(defun BasketRequestHelperFactory.jset_CLASSNAME (value) (setq BasketRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasketRequestHelperFactory.jstatic_CLASSNAME BasketRequestHelperFactory.jset_CLASSNAME)

(defvar BasketRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasketRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasketRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq BasketRequestHelperFactory.jcell_FACTORYNAME nil) (setq BasketRequestHelperFactory.jcell_FACTORYNAME "BasketRequestHelperFactory"))
  BasketRequestHelperFactory.jcell_FACTORYNAME)
(defun BasketRequestHelperFactory.jset_FACTORYNAME (value) (setq BasketRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasketRequestHelperFactory.jstatic_FACTORYNAME BasketRequestHelperFactory.jset_FACTORYNAME)

    
(defun BasketRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasketRequestHelperFactory)))
    (BasketRequestHelperFactory.jinit_0 this)
    this))

(defun BasketRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasketRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasketRequestHelperFactory.jstatic_FACTORYNAME) (BasketRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasketRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasketRequestHelperFactory" "admin.taghelpers")

