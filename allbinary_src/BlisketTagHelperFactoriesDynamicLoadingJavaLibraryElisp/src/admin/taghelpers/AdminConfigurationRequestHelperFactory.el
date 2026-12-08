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

(defclass AdminConfigurationRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote AdminConfigurationRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar AdminConfigurationRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq AdminConfigurationRequestHelperFactory.jcell_CLASSNAME :jnone) (setq AdminConfigurationRequestHelperFactory.jcell_CLASSNAME nil) (setq AdminConfigurationRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.AdminConfigurationRequestHelper"))
  AdminConfigurationRequestHelperFactory.jcell_CLASSNAME)
(defun AdminConfigurationRequestHelperFactory.jset_CLASSNAME (value) (setq AdminConfigurationRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME AdminConfigurationRequestHelperFactory.jset_CLASSNAME)

(defvar AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME nil) (setq AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME "AdminConfigurationRequestHelperFactory"))
  AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME)
(defun AdminConfigurationRequestHelperFactory.jset_FACTORYNAME (value) (setq AdminConfigurationRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME AdminConfigurationRequestHelperFactory.jset_FACTORYNAME)

    
(defun AdminConfigurationRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'AdminConfigurationRequestHelperFactory)))
    (AdminConfigurationRequestHelperFactory.jinit_0 this)
    this))

(defun AdminConfigurationRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this AdminConfigurationRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AdminConfigurationRequestHelperFactory.jstatic_FACTORYNAME) (AdminConfigurationRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "AdminConfigurationRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "AdminConfigurationRequestHelperFactory" "admin.taghelpers")

