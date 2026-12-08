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

(defclass SpecialItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote SpecialItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar SpecialItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun SpecialItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq SpecialItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq SpecialItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq SpecialItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.SpecialItemsRequestHelper"))
  SpecialItemsRequestHelperFactory.jcell_CLASSNAME)
(defun SpecialItemsRequestHelperFactory.jset_CLASSNAME (value) (setq SpecialItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter SpecialItemsRequestHelperFactory.jstatic_CLASSNAME SpecialItemsRequestHelperFactory.jset_CLASSNAME)

(defvar SpecialItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq SpecialItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq SpecialItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq SpecialItemsRequestHelperFactory.jcell_FACTORYNAME "SpecialItemsRequestHelperFactory"))
  SpecialItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun SpecialItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq SpecialItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME SpecialItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun SpecialItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'SpecialItemsRequestHelperFactory)))
    (SpecialItemsRequestHelperFactory.jinit_0 this)
    this))

(defun SpecialItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this SpecialItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME) (SpecialItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "SpecialItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "SpecialItemsRequestHelperFactory" "admin.taghelpers")

