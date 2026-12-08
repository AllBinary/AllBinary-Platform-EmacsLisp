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

(defclass AuthenticationRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote AuthenticationRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar AuthenticationRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun AuthenticationRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq AuthenticationRequestHelperFactory.jcell_CLASSNAME :jnone) (setq AuthenticationRequestHelperFactory.jcell_CLASSNAME nil) (setq AuthenticationRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.AuthenticationRequestHelper"))
  AuthenticationRequestHelperFactory.jcell_CLASSNAME)
(defun AuthenticationRequestHelperFactory.jset_CLASSNAME (value) (setq AuthenticationRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter AuthenticationRequestHelperFactory.jstatic_CLASSNAME AuthenticationRequestHelperFactory.jset_CLASSNAME)

(defvar AuthenticationRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun AuthenticationRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq AuthenticationRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq AuthenticationRequestHelperFactory.jcell_FACTORYNAME nil) (setq AuthenticationRequestHelperFactory.jcell_FACTORYNAME "AuthenticationRequestHelperFactory"))
  AuthenticationRequestHelperFactory.jcell_FACTORYNAME)
(defun AuthenticationRequestHelperFactory.jset_FACTORYNAME (value) (setq AuthenticationRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter AuthenticationRequestHelperFactory.jstatic_FACTORYNAME AuthenticationRequestHelperFactory.jset_FACTORYNAME)

    
(defun AuthenticationRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'AuthenticationRequestHelperFactory)))
    (AuthenticationRequestHelperFactory.jinit_0 this)
    this))

(defun AuthenticationRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_2 ((this AuthenticationRequestHelperFactory) l_hashMap l_pageContext)
  (JR.overload (list
    (list (lambda ( l_hashMap l_pageContext) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AuthenticationRequestHelperFactory.jstatic_FACTORYNAME) (AuthenticationRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext))))) (list "L:HashMap" "L:PageContext"))
    (list (lambda ( l_hashMap l_httpServletRequest) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AuthenticationRequestHelperFactory.jstatic_FACTORYNAME) (AuthenticationRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_httpServletRequest))))) (list "L:HashMap" "L:HttpServletRequest"))) l_hashMap l_pageContext))

    (JR.inheritStatics "AuthenticationRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "AuthenticationRequestHelperFactory" "admin.taghelpers")

