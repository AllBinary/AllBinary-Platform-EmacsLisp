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

(defclass UserHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote UserHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar UserHelperFactory.jcell_CLASSNAME :jnone)
(defun UserHelperFactory.jstatic_CLASSNAME ()
  (when (eq UserHelperFactory.jcell_CLASSNAME :jnone) (setq UserHelperFactory.jcell_CLASSNAME nil) (setq UserHelperFactory.jcell_CLASSNAME "admin.taghelpers.UserHelper"))
  UserHelperFactory.jcell_CLASSNAME)
(defun UserHelperFactory.jset_CLASSNAME (value) (setq UserHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter UserHelperFactory.jstatic_CLASSNAME UserHelperFactory.jset_CLASSNAME)

(defvar UserHelperFactory.jcell_FACTORYNAME :jnone)
(defun UserHelperFactory.jstatic_FACTORYNAME ()
  (when (eq UserHelperFactory.jcell_FACTORYNAME :jnone) (setq UserHelperFactory.jcell_FACTORYNAME nil) (setq UserHelperFactory.jcell_FACTORYNAME "UserHelperFactory"))
  UserHelperFactory.jcell_FACTORYNAME)
(defun UserHelperFactory.jset_FACTORYNAME (value) (setq UserHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter UserHelperFactory.jstatic_FACTORYNAME UserHelperFactory.jset_FACTORYNAME)

    
(defun UserHelperFactory.jnew_0 ()
  (let ((this (make-instance 'UserHelperFactory)))
    (UserHelperFactory.jinit_0 this)
    this))

(defun UserHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this UserHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (UserHelperFactory.jstatic_FACTORYNAME) (UserHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "UserHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "UserHelperFactory" "admin.taghelpers")

