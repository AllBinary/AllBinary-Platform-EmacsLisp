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

(defclass BasicOptionItemsHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicOptionItemsHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar BasicOptionItemsHelperFactory.jcell_CLASSNAME :jnone)
(defun BasicOptionItemsHelperFactory.jstatic_CLASSNAME ()
  (when (eq BasicOptionItemsHelperFactory.jcell_CLASSNAME :jnone) (setq BasicOptionItemsHelperFactory.jcell_CLASSNAME nil) (setq BasicOptionItemsHelperFactory.jcell_CLASSNAME "admin.taghelpers.BasicOptionItemsHelper"))
  BasicOptionItemsHelperFactory.jcell_CLASSNAME)
(defun BasicOptionItemsHelperFactory.jset_CLASSNAME (value) (setq BasicOptionItemsHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter BasicOptionItemsHelperFactory.jstatic_CLASSNAME BasicOptionItemsHelperFactory.jset_CLASSNAME)

(defvar BasicOptionItemsHelperFactory.jcell_FACTORYNAME :jnone)
(defun BasicOptionItemsHelperFactory.jstatic_FACTORYNAME ()
  (when (eq BasicOptionItemsHelperFactory.jcell_FACTORYNAME :jnone) (setq BasicOptionItemsHelperFactory.jcell_FACTORYNAME nil) (setq BasicOptionItemsHelperFactory.jcell_FACTORYNAME "BasicOptionItemsHelperFactory"))
  BasicOptionItemsHelperFactory.jcell_FACTORYNAME)
(defun BasicOptionItemsHelperFactory.jset_FACTORYNAME (value) (setq BasicOptionItemsHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter BasicOptionItemsHelperFactory.jstatic_FACTORYNAME BasicOptionItemsHelperFactory.jset_FACTORYNAME)

    
(defun BasicOptionItemsHelperFactory.jnew_0 ()
  (let ((this (make-instance 'BasicOptionItemsHelperFactory)))
    (BasicOptionItemsHelperFactory.jinit_0 this)
    this))

(defun BasicOptionItemsHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this BasicOptionItemsHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (BasicOptionItemsHelperFactory.jstatic_FACTORYNAME) (BasicOptionItemsHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "BasicOptionItemsHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "BasicOptionItemsHelperFactory" "admin.taghelpers")

