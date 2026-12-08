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
;;;; package taghelpers

(defclass ValidatedViewHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote ValidatedViewHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar ValidatedViewHelperFactory.jcell_CLASSNAME :jnone)
(defun ValidatedViewHelperFactory.jstatic_CLASSNAME ()
  (when (eq ValidatedViewHelperFactory.jcell_CLASSNAME :jnone) (setq ValidatedViewHelperFactory.jcell_CLASSNAME nil) (setq ValidatedViewHelperFactory.jcell_CLASSNAME "taghelpers.ValidationViewHelper"))
  ValidatedViewHelperFactory.jcell_CLASSNAME)
(defun ValidatedViewHelperFactory.jset_CLASSNAME (value) (setq ValidatedViewHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter ValidatedViewHelperFactory.jstatic_CLASSNAME ValidatedViewHelperFactory.jset_CLASSNAME)

(defvar ValidatedViewHelperFactory.jcell_FACTORYNAME :jnone)
(defun ValidatedViewHelperFactory.jstatic_FACTORYNAME ()
  (when (eq ValidatedViewHelperFactory.jcell_FACTORYNAME :jnone) (setq ValidatedViewHelperFactory.jcell_FACTORYNAME nil) (setq ValidatedViewHelperFactory.jcell_FACTORYNAME "taghelpers.ValidationViewHelperFactory"))
  ValidatedViewHelperFactory.jcell_FACTORYNAME)
(defun ValidatedViewHelperFactory.jset_FACTORYNAME (value) (setq ValidatedViewHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter ValidatedViewHelperFactory.jstatic_FACTORYNAME ValidatedViewHelperFactory.jset_FACTORYNAME)

    
(defun ValidatedViewHelperFactory.jnew_0 ()
  (let ((this (make-instance 'ValidatedViewHelperFactory)))
    (ValidatedViewHelperFactory.jinit_0 this)
    this))

(defun ValidatedViewHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this ValidatedViewHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (ValidatedViewHelperFactory.jstatic_FACTORYNAME) (ValidatedViewHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "ValidatedViewHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "ValidatedViewHelperFactory" "taghelpers")

