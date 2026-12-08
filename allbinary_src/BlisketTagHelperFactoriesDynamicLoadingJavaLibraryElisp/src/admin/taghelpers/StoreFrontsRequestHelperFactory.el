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

(defclass StoreFrontsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StoreFrontsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun StoreFrontsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq StoreFrontsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq StoreFrontsRequestHelperFactory.jcell_CLASSNAME nil) (setq StoreFrontsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontsRequestHelper"))
  StoreFrontsRequestHelperFactory.jcell_CLASSNAME)
(defun StoreFrontsRequestHelperFactory.jset_CLASSNAME (value) (setq StoreFrontsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StoreFrontsRequestHelperFactory.jstatic_CLASSNAME StoreFrontsRequestHelperFactory.jset_CLASSNAME)

(defvar StoreFrontsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StoreFrontsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq StoreFrontsRequestHelperFactory.jcell_FACTORYNAME nil) (setq StoreFrontsRequestHelperFactory.jcell_FACTORYNAME "StoreFrontsRequestHelperFactory"))
  StoreFrontsRequestHelperFactory.jcell_FACTORYNAME)
(defun StoreFrontsRequestHelperFactory.jset_FACTORYNAME (value) (setq StoreFrontsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME StoreFrontsRequestHelperFactory.jset_FACTORYNAME)

    
(defun StoreFrontsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsRequestHelperFactory)))
    (StoreFrontsRequestHelperFactory.jinit_0 this)
    this))

(defun StoreFrontsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StoreFrontsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME) (StoreFrontsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "StoreFrontsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StoreFrontsRequestHelperFactory" "admin.taghelpers")

