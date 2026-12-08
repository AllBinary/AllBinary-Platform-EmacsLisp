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

(defclass SpecialItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote SpecialItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar SpecialItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun SpecialItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq SpecialItemsHelperFactory.jcell_CLASSNAME :jnone) (setq SpecialItemsHelperFactory.jcell_CLASSNAME nil) (setq SpecialItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.SpecialItemsHelper"))
  SpecialItemsHelperFactory.jcell_CLASSNAME)
(defun SpecialItemsHelperFactory.jset_CLASSNAME (value) (setq SpecialItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter SpecialItemsHelperFactory.jstatic_CLASSNAME SpecialItemsHelperFactory.jset_CLASSNAME)

(defvar SpecialItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun SpecialItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq SpecialItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq SpecialItemsHelperFactory.jcell_FACTORYNAME nil) (setq SpecialItemsHelperFactory.jcell_FACTORYNAME "SpecialItemsHelperFactory"))
  SpecialItemsHelperFactory.jcell_FACTORYNAME)
(defun SpecialItemsHelperFactory.jset_FACTORYNAME (value) (setq SpecialItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter SpecialItemsHelperFactory.jstatic_FACTORYNAME SpecialItemsHelperFactory.jset_FACTORYNAME)

    
(defun SpecialItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'SpecialItemsHelperFactory)))
    (SpecialItemsHelperFactory.jinit_0 this)
    this))

(defun SpecialItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this SpecialItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (SpecialItemsHelperFactory.jstatic_FACTORYNAME) (SpecialItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "SpecialItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "SpecialItemsHelperFactory" "admin.taghelpers")

