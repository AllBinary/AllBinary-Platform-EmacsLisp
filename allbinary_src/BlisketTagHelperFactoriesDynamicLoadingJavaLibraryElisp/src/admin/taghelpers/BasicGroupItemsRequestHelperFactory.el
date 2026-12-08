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

(defclass BasicGroupItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicGroupItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicGroupItemsRequestHelper"))
  BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME)
(defun BasicGroupItemsRequestHelperFactory.jset_CLASSNAME (value) (setq BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME BasicGroupItemsRequestHelperFactory.jset_CLASSNAME)

(defvar BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME "BasicGroupItemsRequestHelperFactory"))
  BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun BasicGroupItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME BasicGroupItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun BasicGroupItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasicGroupItemsRequestHelperFactory)))
    (BasicGroupItemsRequestHelperFactory.jinit_0 this)
    this))

(defun BasicGroupItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasicGroupItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME) (BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasicGroupItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasicGroupItemsRequestHelperFactory" "admin.taghelpers")

