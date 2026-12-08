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

(defclass AdminConfigurationHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote AdminConfigurationHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar AdminConfigurationHelperFactory.jcell_CLASSNAME :jnone)
(defun AdminConfigurationHelperFactory.jstatic_CLASSNAME ()
  (when (eq AdminConfigurationHelperFactory.jcell_CLASSNAME :jnone) (setq AdminConfigurationHelperFactory.jcell_CLASSNAME nil) (setq AdminConfigurationHelperFactory.jcell_CLASSNAME "admin.taghelpers.AdminConfigurationHelper"))
  AdminConfigurationHelperFactory.jcell_CLASSNAME)
(defun AdminConfigurationHelperFactory.jset_CLASSNAME (value) (setq AdminConfigurationHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter AdminConfigurationHelperFactory.jstatic_CLASSNAME AdminConfigurationHelperFactory.jset_CLASSNAME)

(defvar AdminConfigurationHelperFactory.jcell_FACTORYNAME :jnone)
(defun AdminConfigurationHelperFactory.jstatic_FACTORYNAME ()
  (when (eq AdminConfigurationHelperFactory.jcell_FACTORYNAME :jnone) (setq AdminConfigurationHelperFactory.jcell_FACTORYNAME nil) (setq AdminConfigurationHelperFactory.jcell_FACTORYNAME "AdminConfigurationHelperFactory"))
  AdminConfigurationHelperFactory.jcell_FACTORYNAME)
(defun AdminConfigurationHelperFactory.jset_FACTORYNAME (value) (setq AdminConfigurationHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter AdminConfigurationHelperFactory.jstatic_FACTORYNAME AdminConfigurationHelperFactory.jset_FACTORYNAME)

    
(defun AdminConfigurationHelperFactory.jnew_0 ()
  (let ((this (make-instance 'AdminConfigurationHelperFactory)))
    (AdminConfigurationHelperFactory.jinit_0 this)
    this))

(defun AdminConfigurationHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AdminConfigurationHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AdminConfigurationHelperFactory.jstatic_FACTORYNAME) (AdminConfigurationHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "AdminConfigurationHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "AdminConfigurationHelperFactory" "admin.taghelpers")

