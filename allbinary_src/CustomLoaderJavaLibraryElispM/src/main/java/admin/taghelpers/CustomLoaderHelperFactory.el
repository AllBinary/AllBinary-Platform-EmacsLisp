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

(defclass CustomLoaderHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote CustomLoaderHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar CustomLoaderHelperFactory.jcell_CLASSNAME :jnone)
(defun CustomLoaderHelperFactory.jstatic_CLASSNAME ()
  (when (eq CustomLoaderHelperFactory.jcell_CLASSNAME :jnone) (setq CustomLoaderHelperFactory.jcell_CLASSNAME nil) (setq CustomLoaderHelperFactory.jcell_CLASSNAME "admin.taghelpers.CustomLoaderHelper"))
  CustomLoaderHelperFactory.jcell_CLASSNAME)
(defun CustomLoaderHelperFactory.jset_CLASSNAME (value) (setq CustomLoaderHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter CustomLoaderHelperFactory.jstatic_CLASSNAME CustomLoaderHelperFactory.jset_CLASSNAME)

(defvar CustomLoaderHelperFactory.jcell_FACTORYNAME :jnone)
(defun CustomLoaderHelperFactory.jstatic_FACTORYNAME ()
  (when (eq CustomLoaderHelperFactory.jcell_FACTORYNAME :jnone) (setq CustomLoaderHelperFactory.jcell_FACTORYNAME nil) (setq CustomLoaderHelperFactory.jcell_FACTORYNAME "CustomLoaderHelperFactory"))
  CustomLoaderHelperFactory.jcell_FACTORYNAME)
(defun CustomLoaderHelperFactory.jset_FACTORYNAME (value) (setq CustomLoaderHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter CustomLoaderHelperFactory.jstatic_FACTORYNAME CustomLoaderHelperFactory.jset_FACTORYNAME)

    
(defun CustomLoaderHelperFactory.jnew_0 ()
  (let ((this (make-instance 'CustomLoaderHelperFactory)))
    (CustomLoaderHelperFactory.jinit_0 this)
    this))

(defun CustomLoaderHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this CustomLoaderHelperFactory) l_hashMap l_pageContext)
  (let (l_abeClientInformation)
    (cl-block jreturn
        (setf l_abeClientInformation (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
        (cl-return-from jreturn (HelperFactory.jm_getInstance_5 l_abeClientInformation (CustomLoaderHelperFactory.jstatic_FACTORYNAME) (CustomLoaderHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this CustomLoaderHelperFactory) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_3 l_abeClientInformation (CustomLoaderHelperFactory.jstatic_FACTORYNAME) (CustomLoaderHelperFactory.jstatic_CLASSNAME))))))
(JR.inheritStatics "CustomLoaderHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "CustomLoaderHelperFactory" "admin.taghelpers")

