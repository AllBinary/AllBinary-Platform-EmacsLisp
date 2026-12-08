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

(defclass AuthenticationHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote AuthenticationHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar AuthenticationHelperFactory.jcell_CLASSNAME :jnone)
(defun AuthenticationHelperFactory.jstatic_CLASSNAME ()
  (when (eq AuthenticationHelperFactory.jcell_CLASSNAME :jnone) (setq AuthenticationHelperFactory.jcell_CLASSNAME nil) (setq AuthenticationHelperFactory.jcell_CLASSNAME "admin.taghelpers.AuthenticationHelper"))
  AuthenticationHelperFactory.jcell_CLASSNAME)
(defun AuthenticationHelperFactory.jset_CLASSNAME (value) (setq AuthenticationHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter AuthenticationHelperFactory.jstatic_CLASSNAME AuthenticationHelperFactory.jset_CLASSNAME)

(defvar AuthenticationHelperFactory.jcell_FACTORYNAME :jnone)
(defun AuthenticationHelperFactory.jstatic_FACTORYNAME ()
  (when (eq AuthenticationHelperFactory.jcell_FACTORYNAME :jnone) (setq AuthenticationHelperFactory.jcell_FACTORYNAME nil) (setq AuthenticationHelperFactory.jcell_FACTORYNAME "AuthenticationHelperFactory"))
  AuthenticationHelperFactory.jcell_FACTORYNAME)
(defun AuthenticationHelperFactory.jset_FACTORYNAME (value) (setq AuthenticationHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter AuthenticationHelperFactory.jstatic_FACTORYNAME AuthenticationHelperFactory.jset_FACTORYNAME)

    
(defun AuthenticationHelperFactory.jnew_0 ()
  (let ((this (make-instance 'AuthenticationHelperFactory)))
    (AuthenticationHelperFactory.jinit_0 this)
    this))

(defun AuthenticationHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_2 ((this AuthenticationHelperFactory) l_hashMap l_pageContext)
  (JR.overload (list
    (list (lambda ( l_hashMap l_pageContext) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AuthenticationHelperFactory.jstatic_FACTORYNAME) (AuthenticationHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext))))) (list "L:HashMap" "L:PageContext"))
    (list (lambda ( l_hashMap l_httpServletRequest) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (AuthenticationHelperFactory.jstatic_FACTORYNAME) (AuthenticationHelperFactory.jstatic_CLASSNAME) l_hashMap l_httpServletRequest))))) (list "L:HashMap" "L:HttpServletRequest"))) l_hashMap l_pageContext))

    (JR.inheritStatics "AuthenticationHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "AuthenticationHelperFactory" "admin.taghelpers")

