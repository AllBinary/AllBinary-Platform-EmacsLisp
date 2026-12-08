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

(defclass QuoteHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote QuoteHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar QuoteHelperFactory.jcell_CLASSNAME :jnone)
(defun QuoteHelperFactory.jstatic_CLASSNAME ()
  (when (eq QuoteHelperFactory.jcell_CLASSNAME :jnone) (setq QuoteHelperFactory.jcell_CLASSNAME nil) (setq QuoteHelperFactory.jcell_CLASSNAME "admin.taghelpers.QuoteHelper"))
  QuoteHelperFactory.jcell_CLASSNAME)
(defun QuoteHelperFactory.jset_CLASSNAME (value) (setq QuoteHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter QuoteHelperFactory.jstatic_CLASSNAME QuoteHelperFactory.jset_CLASSNAME)

(defvar QuoteHelperFactory.jcell_FACTORYNAME :jnone)
(defun QuoteHelperFactory.jstatic_FACTORYNAME ()
  (when (eq QuoteHelperFactory.jcell_FACTORYNAME :jnone) (setq QuoteHelperFactory.jcell_FACTORYNAME nil) (setq QuoteHelperFactory.jcell_FACTORYNAME "QuoteHelperFactory"))
  QuoteHelperFactory.jcell_FACTORYNAME)
(defun QuoteHelperFactory.jset_FACTORYNAME (value) (setq QuoteHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter QuoteHelperFactory.jstatic_FACTORYNAME QuoteHelperFactory.jset_FACTORYNAME)

    
(defun QuoteHelperFactory.jnew_0 ()
  (let ((this (make-instance 'QuoteHelperFactory)))
    (QuoteHelperFactory.jinit_0 this)
    this))

(defun QuoteHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this QuoteHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (QuoteHelperFactory.jstatic_FACTORYNAME) (QuoteHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "QuoteHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "QuoteHelperFactory" "admin.taghelpers")

