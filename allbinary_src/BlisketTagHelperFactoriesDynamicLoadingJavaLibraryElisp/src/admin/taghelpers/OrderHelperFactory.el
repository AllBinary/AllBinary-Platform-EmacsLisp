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

(defclass OrderHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote OrderHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar OrderHelperFactory.jcell_CLASSNAME :jnone)
(defun OrderHelperFactory.jstatic_CLASSNAME ()
  (when (eq OrderHelperFactory.jcell_CLASSNAME :jnone) (setq OrderHelperFactory.jcell_CLASSNAME nil) (setq OrderHelperFactory.jcell_CLASSNAME "admin.taghelpers.OrderHelper"))
  OrderHelperFactory.jcell_CLASSNAME)
(defun OrderHelperFactory.jset_CLASSNAME (value) (setq OrderHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter OrderHelperFactory.jstatic_CLASSNAME OrderHelperFactory.jset_CLASSNAME)

(defvar OrderHelperFactory.jcell_FACTORYNAME :jnone)
(defun OrderHelperFactory.jstatic_FACTORYNAME ()
  (when (eq OrderHelperFactory.jcell_FACTORYNAME :jnone) (setq OrderHelperFactory.jcell_FACTORYNAME nil) (setq OrderHelperFactory.jcell_FACTORYNAME "OrderHelperFactory"))
  OrderHelperFactory.jcell_FACTORYNAME)
(defun OrderHelperFactory.jset_FACTORYNAME (value) (setq OrderHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter OrderHelperFactory.jstatic_FACTORYNAME OrderHelperFactory.jset_FACTORYNAME)

    
(defun OrderHelperFactory.jnew_0 ()
  (let ((this (make-instance 'OrderHelperFactory)))
    (OrderHelperFactory.jinit_0 this)
    this))

(defun OrderHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this OrderHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (OrderHelperFactory.jstatic_FACTORYNAME) (OrderHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "OrderHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "OrderHelperFactory" "admin.taghelpers")

