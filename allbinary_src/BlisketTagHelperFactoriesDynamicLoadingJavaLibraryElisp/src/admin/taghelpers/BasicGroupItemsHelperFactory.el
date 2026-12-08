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

(defclass BasicGroupItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicGroupItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasicGroupItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun BasicGroupItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasicGroupItemsHelperFactory.jcell_CLASSNAME :jnone) (setq BasicGroupItemsHelperFactory.jcell_CLASSNAME nil) (setq BasicGroupItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicGroupItemsHelper"))
  BasicGroupItemsHelperFactory.jcell_CLASSNAME)
(defun BasicGroupItemsHelperFactory.jset_CLASSNAME (value) (setq BasicGroupItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasicGroupItemsHelperFactory.jstatic_CLASSNAME BasicGroupItemsHelperFactory.jset_CLASSNAME)

(defvar BasicGroupItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasicGroupItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasicGroupItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq BasicGroupItemsHelperFactory.jcell_FACTORYNAME nil) (setq BasicGroupItemsHelperFactory.jcell_FACTORYNAME "BasicGroupItemsHelperFactory"))
  BasicGroupItemsHelperFactory.jcell_FACTORYNAME)
(defun BasicGroupItemsHelperFactory.jset_FACTORYNAME (value) (setq BasicGroupItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasicGroupItemsHelperFactory.jstatic_FACTORYNAME BasicGroupItemsHelperFactory.jset_FACTORYNAME)

    
(defun BasicGroupItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGroupItemsHelperFactory)))
    (BasicGroupItemsHelperFactory.jinit_0 this)
    this))

(defun BasicGroupItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasicGroupItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasicGroupItemsHelperFactory.jstatic_FACTORYNAME) (BasicGroupItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasicGroupItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasicGroupItemsHelperFactory" "admin.taghelpers")

