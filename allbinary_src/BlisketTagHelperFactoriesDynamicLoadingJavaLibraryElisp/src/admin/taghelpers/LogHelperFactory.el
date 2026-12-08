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

(defclass LogHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote LogHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar LogHelperFactory.jcell_CLASSNAME :jnone)
(defun LogHelperFactory.jstatic_CLASSNAME ()
  (when (eq LogHelperFactory.jcell_CLASSNAME :jnone) (setq LogHelperFactory.jcell_CLASSNAME nil) (setq LogHelperFactory.jcell_CLASSNAME "admin.taghelpers.LogHelper"))
  LogHelperFactory.jcell_CLASSNAME)
(defun LogHelperFactory.jset_CLASSNAME (value) (setq LogHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter LogHelperFactory.jstatic_CLASSNAME LogHelperFactory.jset_CLASSNAME)

(defvar LogHelperFactory.jcell_FACTORYNAME :jnone)
(defun LogHelperFactory.jstatic_FACTORYNAME ()
  (when (eq LogHelperFactory.jcell_FACTORYNAME :jnone) (setq LogHelperFactory.jcell_FACTORYNAME nil) (setq LogHelperFactory.jcell_FACTORYNAME "LogelperFactory"))
  LogHelperFactory.jcell_FACTORYNAME)
(defun LogHelperFactory.jset_FACTORYNAME (value) (setq LogHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter LogHelperFactory.jstatic_FACTORYNAME LogHelperFactory.jset_FACTORYNAME)

    
(defun LogHelperFactory.jnew_0 ()
  (let ((this (make-instance 'LogHelperFactory)))
    (LogHelperFactory.jinit_0 this)
    this))

(defun LogHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this LogHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (LogHelperFactory.jstatic_FACTORYNAME) (LogHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "LogHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "LogHelperFactory" "admin.taghelpers")

