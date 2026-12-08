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

(defclass UpdateOrderHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote UpdateOrderHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar UpdateOrderHelperFactory.jcell_CLASSNAME :jnone)
(defun UpdateOrderHelperFactory.jstatic_CLASSNAME ()
  (when (eq UpdateOrderHelperFactory.jcell_CLASSNAME :jnone) (setq UpdateOrderHelperFactory.jcell_CLASSNAME nil) (setq UpdateOrderHelperFactory.jcell_CLASSNAME "admin.taghelpers.UpdateOrderHelper"))
  UpdateOrderHelperFactory.jcell_CLASSNAME)
(defun UpdateOrderHelperFactory.jset_CLASSNAME (value) (setq UpdateOrderHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter UpdateOrderHelperFactory.jstatic_CLASSNAME UpdateOrderHelperFactory.jset_CLASSNAME)

(defvar UpdateOrderHelperFactory.jcell_FACTORYNAME :jnone)
(defun UpdateOrderHelperFactory.jstatic_FACTORYNAME ()
  (when (eq UpdateOrderHelperFactory.jcell_FACTORYNAME :jnone) (setq UpdateOrderHelperFactory.jcell_FACTORYNAME nil) (setq UpdateOrderHelperFactory.jcell_FACTORYNAME "UpdateOrderHelperFactory"))
  UpdateOrderHelperFactory.jcell_FACTORYNAME)
(defun UpdateOrderHelperFactory.jset_FACTORYNAME (value) (setq UpdateOrderHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter UpdateOrderHelperFactory.jstatic_FACTORYNAME UpdateOrderHelperFactory.jset_FACTORYNAME)

    
(defun UpdateOrderHelperFactory.jnew_0 ()
  (let ((this (make-instance 'UpdateOrderHelperFactory)))
    (UpdateOrderHelperFactory.jinit_0 this)
    this))

(defun UpdateOrderHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this UpdateOrderHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (UpdateOrderHelperFactory.jstatic_FACTORYNAME) (UpdateOrderHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "UpdateOrderHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "UpdateOrderHelperFactory" "admin.taghelpers")

