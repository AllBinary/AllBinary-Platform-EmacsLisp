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

(defclass BasicOptionItemsRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicOptionItemsRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME :jnone) (setq BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME nil) (setq BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicOptionItemsRequestHelper"))
  BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME)
(defun BasicOptionItemsRequestHelperFactory.jset_CLASSNAME (value) (setq BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME BasicOptionItemsRequestHelperFactory.jset_CLASSNAME)

(defvar BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME nil) (setq BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME "BasicOptionItemsRequestHelperFactory"))
  BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME)
(defun BasicOptionItemsRequestHelperFactory.jset_FACTORYNAME (value) (setq BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME BasicOptionItemsRequestHelperFactory.jset_FACTORYNAME)

    
(defun BasicOptionItemsRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasicOptionItemsRequestHelperFactory)))
    (BasicOptionItemsRequestHelperFactory.jinit_0 this)
    this))

(defun BasicOptionItemsRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasicOptionItemsRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME) (BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasicOptionItemsRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasicOptionItemsRequestHelperFactory" "admin.taghelpers")

