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

(defclass StaticPagesHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StaticPagesHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StaticPagesHelperFactory.jcell_CLASSNAME :jnone)
(defun StaticPagesHelperFactory.jstatic_CLASSNAME ()
  (when (eq StaticPagesHelperFactory.jcell_CLASSNAME :jnone) (setq StaticPagesHelperFactory.jcell_CLASSNAME nil) (setq StaticPagesHelperFactory.jcell_CLASSNAME "admin.taghelpers.StaticPagesHelper"))
  StaticPagesHelperFactory.jcell_CLASSNAME)
(defun StaticPagesHelperFactory.jset_CLASSNAME (value) (setq StaticPagesHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StaticPagesHelperFactory.jstatic_CLASSNAME StaticPagesHelperFactory.jset_CLASSNAME)

(defvar StaticPagesHelperFactory.jcell_FACTORYNAME :jnone)
(defun StaticPagesHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StaticPagesHelperFactory.jcell_FACTORYNAME :jnone) (setq StaticPagesHelperFactory.jcell_FACTORYNAME nil) (setq StaticPagesHelperFactory.jcell_FACTORYNAME "StaticPagesHelperFactory"))
  StaticPagesHelperFactory.jcell_FACTORYNAME)
(defun StaticPagesHelperFactory.jset_FACTORYNAME (value) (setq StaticPagesHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StaticPagesHelperFactory.jstatic_FACTORYNAME StaticPagesHelperFactory.jset_FACTORYNAME)

    
(defun StaticPagesHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StaticPagesHelperFactory)))
    (StaticPagesHelperFactory.jinit_0 this)
    this))

(defun StaticPagesHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StaticPagesHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StaticPagesHelperFactory.jstatic_FACTORYNAME) (StaticPagesHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "StaticPagesHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StaticPagesHelperFactory" "admin.taghelpers")

