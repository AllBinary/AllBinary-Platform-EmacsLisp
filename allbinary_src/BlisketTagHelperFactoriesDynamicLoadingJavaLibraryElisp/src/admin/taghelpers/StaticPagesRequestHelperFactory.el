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

(defclass StaticPagesRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StaticPagesRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StaticPagesRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun StaticPagesRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq StaticPagesRequestHelperFactory.jcell_CLASSNAME :jnone) (setq StaticPagesRequestHelperFactory.jcell_CLASSNAME nil) (setq StaticPagesRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.StaticPagesRequestHelper"))
  StaticPagesRequestHelperFactory.jcell_CLASSNAME)
(defun StaticPagesRequestHelperFactory.jset_CLASSNAME (value) (setq StaticPagesRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StaticPagesRequestHelperFactory.jstatic_CLASSNAME StaticPagesRequestHelperFactory.jset_CLASSNAME)

(defvar StaticPagesRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun StaticPagesRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StaticPagesRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq StaticPagesRequestHelperFactory.jcell_FACTORYNAME nil) (setq StaticPagesRequestHelperFactory.jcell_FACTORYNAME "StaticPagesRequestHelperFactory"))
  StaticPagesRequestHelperFactory.jcell_FACTORYNAME)
(defun StaticPagesRequestHelperFactory.jset_FACTORYNAME (value) (setq StaticPagesRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StaticPagesRequestHelperFactory.jstatic_FACTORYNAME StaticPagesRequestHelperFactory.jset_FACTORYNAME)

    
(defun StaticPagesRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StaticPagesRequestHelperFactory)))
    (StaticPagesRequestHelperFactory.jinit_0 this)
    this))

(defun StaticPagesRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StaticPagesRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StaticPagesRequestHelperFactory.jstatic_FACTORYNAME) (StaticPagesRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "StaticPagesRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StaticPagesRequestHelperFactory" "admin.taghelpers")

