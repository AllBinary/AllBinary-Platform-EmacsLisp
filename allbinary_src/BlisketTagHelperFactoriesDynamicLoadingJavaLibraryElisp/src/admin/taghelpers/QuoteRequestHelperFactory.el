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

(defclass QuoteRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote QuoteRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar QuoteRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun QuoteRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq QuoteRequestHelperFactory.jcell_CLASSNAME :jnone) (setq QuoteRequestHelperFactory.jcell_CLASSNAME nil) (setq QuoteRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.QuoteRequestHelper"))
  QuoteRequestHelperFactory.jcell_CLASSNAME)
(defun QuoteRequestHelperFactory.jset_CLASSNAME (value) (setq QuoteRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter QuoteRequestHelperFactory.jstatic_CLASSNAME QuoteRequestHelperFactory.jset_CLASSNAME)

(defvar QuoteRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun QuoteRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq QuoteRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq QuoteRequestHelperFactory.jcell_FACTORYNAME nil) (setq QuoteRequestHelperFactory.jcell_FACTORYNAME "QuodeRequestHelperFactory"))
  QuoteRequestHelperFactory.jcell_FACTORYNAME)
(defun QuoteRequestHelperFactory.jset_FACTORYNAME (value) (setq QuoteRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter QuoteRequestHelperFactory.jstatic_FACTORYNAME QuoteRequestHelperFactory.jset_FACTORYNAME)

    
(defun QuoteRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'QuoteRequestHelperFactory)))
    (QuoteRequestHelperFactory.jinit_0 this)
    this))

(defun QuoteRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this QuoteRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (QuoteRequestHelperFactory.jstatic_FACTORYNAME) (QuoteRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "QuoteRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "QuoteRequestHelperFactory" "admin.taghelpers")

