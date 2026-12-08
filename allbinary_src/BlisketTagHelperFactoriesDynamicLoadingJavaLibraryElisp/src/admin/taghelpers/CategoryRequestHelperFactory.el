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

(defclass CategoryRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote CategoryRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar CategoryRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun CategoryRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq CategoryRequestHelperFactory.jcell_CLASSNAME :jnone) (setq CategoryRequestHelperFactory.jcell_CLASSNAME nil) (setq CategoryRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.CategoryRequestHelper"))
  CategoryRequestHelperFactory.jcell_CLASSNAME)
(defun CategoryRequestHelperFactory.jset_CLASSNAME (value) (setq CategoryRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter CategoryRequestHelperFactory.jstatic_CLASSNAME CategoryRequestHelperFactory.jset_CLASSNAME)

(defvar CategoryRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun CategoryRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq CategoryRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq CategoryRequestHelperFactory.jcell_FACTORYNAME nil) (setq CategoryRequestHelperFactory.jcell_FACTORYNAME "CategoryRequestHelperFactory"))
  CategoryRequestHelperFactory.jcell_FACTORYNAME)
(defun CategoryRequestHelperFactory.jset_FACTORYNAME (value) (setq CategoryRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter CategoryRequestHelperFactory.jstatic_FACTORYNAME CategoryRequestHelperFactory.jset_FACTORYNAME)

    
(defun CategoryRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'CategoryRequestHelperFactory)))
    (CategoryRequestHelperFactory.jinit_0 this)
    this))

(defun CategoryRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this CategoryRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (CategoryRequestHelperFactory.jstatic_FACTORYNAME) (CategoryRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "CategoryRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "CategoryRequestHelperFactory" "admin.taghelpers")

