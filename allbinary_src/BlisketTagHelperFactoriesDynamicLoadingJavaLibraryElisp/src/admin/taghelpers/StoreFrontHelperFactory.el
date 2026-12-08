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

(defclass StoreFrontHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StoreFrontHelperFactory.jcell_CLASSNAME :jnone)
(defun StoreFrontHelperFactory.jstatic_CLASSNAME ()
  (when (eq StoreFrontHelperFactory.jcell_CLASSNAME :jnone) (setq StoreFrontHelperFactory.jcell_CLASSNAME nil) (setq StoreFrontHelperFactory.jcell_CLASSNAME "admin.taghelpers.StoreFrontHelper"))
  StoreFrontHelperFactory.jcell_CLASSNAME)
(defun StoreFrontHelperFactory.jset_CLASSNAME (value) (setq StoreFrontHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StoreFrontHelperFactory.jstatic_CLASSNAME StoreFrontHelperFactory.jset_CLASSNAME)

(defvar StoreFrontHelperFactory.jcell_FACTORYNAME :jnone)
(defun StoreFrontHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StoreFrontHelperFactory.jcell_FACTORYNAME :jnone) (setq StoreFrontHelperFactory.jcell_FACTORYNAME nil) (setq StoreFrontHelperFactory.jcell_FACTORYNAME "StoreFrontHelperFactory"))
  StoreFrontHelperFactory.jcell_FACTORYNAME)
(defun StoreFrontHelperFactory.jset_FACTORYNAME (value) (setq StoreFrontHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StoreFrontHelperFactory.jstatic_FACTORYNAME StoreFrontHelperFactory.jset_FACTORYNAME)

    
(defun StoreFrontHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StoreFrontHelperFactory)))
    (StoreFrontHelperFactory.jinit_0 this)
    this))

(defun StoreFrontHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StoreFrontHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StoreFrontHelperFactory.jstatic_FACTORYNAME) (StoreFrontHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "StoreFrontHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StoreFrontHelperFactory" "admin.taghelpers")

