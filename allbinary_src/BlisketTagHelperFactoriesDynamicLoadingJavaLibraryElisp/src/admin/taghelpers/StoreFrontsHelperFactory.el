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

(defclass StoreFrontsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StoreFrontsHelperFactory.jcell_CLASSNAME :jnone)
(defun StoreFrontsHelperFactory.jstatic_CLASSNAME ()
  (when (eq StoreFrontsHelperFactory.jcell_CLASSNAME :jnone) (setq StoreFrontsHelperFactory.jcell_CLASSNAME nil) (setq StoreFrontsHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontsHelper"))
  StoreFrontsHelperFactory.jcell_CLASSNAME)
(defun StoreFrontsHelperFactory.jset_CLASSNAME (value) (setq StoreFrontsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StoreFrontsHelperFactory.jstatic_CLASSNAME StoreFrontsHelperFactory.jset_CLASSNAME)

(defvar StoreFrontsHelperFactory.jcell_FACTORYNAME :jnone)
(defun StoreFrontsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StoreFrontsHelperFactory.jcell_FACTORYNAME :jnone) (setq StoreFrontsHelperFactory.jcell_FACTORYNAME nil) (setq StoreFrontsHelperFactory.jcell_FACTORYNAME "StoreFrontsHelperFactory"))
  StoreFrontsHelperFactory.jcell_FACTORYNAME)
(defun StoreFrontsHelperFactory.jset_FACTORYNAME (value) (setq StoreFrontsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StoreFrontsHelperFactory.jstatic_FACTORYNAME StoreFrontsHelperFactory.jset_FACTORYNAME)

    
(defun StoreFrontsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StoreFrontsHelperFactory)))
    (StoreFrontsHelperFactory.jinit_0 this)
    this))

(defun StoreFrontsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StoreFrontsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StoreFrontsHelperFactory.jstatic_FACTORYNAME) (StoreFrontsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "StoreFrontsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StoreFrontsHelperFactory" "admin.taghelpers")

