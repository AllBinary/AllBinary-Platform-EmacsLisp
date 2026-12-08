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

(defclass CategoryHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote CategoryHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar CategoryHelperFactory.jcell_CLASSNAME :jnone)
(defun CategoryHelperFactory.jstatic_CLASSNAME ()
  (when (eq CategoryHelperFactory.jcell_CLASSNAME :jnone) (setq CategoryHelperFactory.jcell_CLASSNAME nil) (setq CategoryHelperFactory.jcell_CLASSNAME "admin.taghelpers.CategoryHelper"))
  CategoryHelperFactory.jcell_CLASSNAME)
(defun CategoryHelperFactory.jset_CLASSNAME (value) (setq CategoryHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter CategoryHelperFactory.jstatic_CLASSNAME CategoryHelperFactory.jset_CLASSNAME)

(defvar CategoryHelperFactory.jcell_FACTORYNAME :jnone)
(defun CategoryHelperFactory.jstatic_FACTORYNAME ()
  (when (eq CategoryHelperFactory.jcell_FACTORYNAME :jnone) (setq CategoryHelperFactory.jcell_FACTORYNAME nil) (setq CategoryHelperFactory.jcell_FACTORYNAME "CategoryHelperFactory"))
  CategoryHelperFactory.jcell_FACTORYNAME)
(defun CategoryHelperFactory.jset_FACTORYNAME (value) (setq CategoryHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter CategoryHelperFactory.jstatic_FACTORYNAME CategoryHelperFactory.jset_FACTORYNAME)

    
(defun CategoryHelperFactory.jnew_0 ()
  (let ((this (make-instance 'CategoryHelperFactory)))
    (CategoryHelperFactory.jinit_0 this)
    this))

(defun CategoryHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this CategoryHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (CategoryHelperFactory.jstatic_FACTORYNAME) (CategoryHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "CategoryHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "CategoryHelperFactory" "admin.taghelpers")

