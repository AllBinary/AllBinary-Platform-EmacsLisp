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

(defclass InitHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote InitHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar InitHelperFactory.jcell_CLASSNAME :jnone)
(defun InitHelperFactory.jstatic_CLASSNAME ()
  (when (eq InitHelperFactory.jcell_CLASSNAME :jnone) (setq InitHelperFactory.jcell_CLASSNAME nil) (setq InitHelperFactory.jcell_CLASSNAME "admin.taghelpers.InitHelper"))
  InitHelperFactory.jcell_CLASSNAME)
(defun InitHelperFactory.jset_CLASSNAME (value) (setq InitHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter InitHelperFactory.jstatic_CLASSNAME InitHelperFactory.jset_CLASSNAME)

(defvar InitHelperFactory.jcell_FACTORYNAME :jnone)
(defun InitHelperFactory.jstatic_FACTORYNAME ()
  (when (eq InitHelperFactory.jcell_FACTORYNAME :jnone) (setq InitHelperFactory.jcell_FACTORYNAME nil) (setq InitHelperFactory.jcell_FACTORYNAME "InitHelperFactory"))
  InitHelperFactory.jcell_FACTORYNAME)
(defun InitHelperFactory.jset_FACTORYNAME (value) (setq InitHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter InitHelperFactory.jstatic_FACTORYNAME InitHelperFactory.jset_FACTORYNAME)

    
(defun InitHelperFactory.jnew_0 ()
  (let ((this (make-instance 'InitHelperFactory)))
    (InitHelperFactory.jinit_0 this)
    this))

(defun InitHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this InitHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (InitHelperFactory.jstatic_FACTORYNAME) (InitHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "InitHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "InitHelperFactory" "admin.taghelpers")

