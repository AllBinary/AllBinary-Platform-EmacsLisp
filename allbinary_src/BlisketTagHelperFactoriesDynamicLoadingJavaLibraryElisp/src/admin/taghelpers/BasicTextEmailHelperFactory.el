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

(defclass BasicTextEmailHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicTextEmailHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasicTextEmailHelperFactory.jcell_CLASSNAME :jnone)
(defun BasicTextEmailHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasicTextEmailHelperFactory.jcell_CLASSNAME :jnone) (setq BasicTextEmailHelperFactory.jcell_CLASSNAME nil) (setq BasicTextEmailHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicTextEmailHelper"))
  BasicTextEmailHelperFactory.jcell_CLASSNAME)
(defun BasicTextEmailHelperFactory.jset_CLASSNAME (value) (setq BasicTextEmailHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasicTextEmailHelperFactory.jstatic_CLASSNAME BasicTextEmailHelperFactory.jset_CLASSNAME)

(defvar BasicTextEmailHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasicTextEmailHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasicTextEmailHelperFactory.jcell_FACTORYNAME :jnone) (setq BasicTextEmailHelperFactory.jcell_FACTORYNAME nil) (setq BasicTextEmailHelperFactory.jcell_FACTORYNAME "BasicTextEmailHelperFactory"))
  BasicTextEmailHelperFactory.jcell_FACTORYNAME)
(defun BasicTextEmailHelperFactory.jset_FACTORYNAME (value) (setq BasicTextEmailHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasicTextEmailHelperFactory.jstatic_FACTORYNAME BasicTextEmailHelperFactory.jset_FACTORYNAME)

    
(defun BasicTextEmailHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasicTextEmailHelperFactory)))
    (BasicTextEmailHelperFactory.jinit_0 this)
    this))

(defun BasicTextEmailHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasicTextEmailHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasicTextEmailHelperFactory.jstatic_FACTORYNAME) (BasicTextEmailHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasicTextEmailHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasicTextEmailHelperFactory" "admin.taghelpers")

