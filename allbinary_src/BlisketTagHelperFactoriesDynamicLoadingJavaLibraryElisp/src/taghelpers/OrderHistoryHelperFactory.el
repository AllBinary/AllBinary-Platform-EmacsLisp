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

(defclass OrderHistoryHelperFactory (JObject)
  ())

(defvar OrderHistoryHelperFactory.jcell_CLASSNAME :jnone)
(defun OrderHistoryHelperFactory.jstatic_CLASSNAME ()
  (when (eq OrderHistoryHelperFactory.jcell_CLASSNAME :jnone) (setq OrderHistoryHelperFactory.jcell_CLASSNAME nil) (setq OrderHistoryHelperFactory.jcell_CLASSNAME "taghelpers.OrderHistoryHelper"))
  OrderHistoryHelperFactory.jcell_CLASSNAME)
(defun OrderHistoryHelperFactory.jset_CLASSNAME (value) (setq OrderHistoryHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter OrderHistoryHelperFactory.jstatic_CLASSNAME OrderHistoryHelperFactory.jset_CLASSNAME)

(defvar OrderHistoryHelperFactory.jcell_FACTORYNAME :jnone)
(defun OrderHistoryHelperFactory.jstatic_FACTORYNAME ()
  (when (eq OrderHistoryHelperFactory.jcell_FACTORYNAME :jnone) (setq OrderHistoryHelperFactory.jcell_FACTORYNAME nil) (setq OrderHistoryHelperFactory.jcell_FACTORYNAME "taghelpers.OrderHistoryHelperFactory"))
  OrderHistoryHelperFactory.jcell_FACTORYNAME)
(defun OrderHistoryHelperFactory.jset_FACTORYNAME (value) (setq OrderHistoryHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter OrderHistoryHelperFactory.jstatic_FACTORYNAME OrderHistoryHelperFactory.jset_FACTORYNAME)

    
(defun OrderHistoryHelperFactory.jnew_0 ()
  (let ((this (make-instance 'OrderHistoryHelperFactory)))
    (OrderHistoryHelperFactory.jinit_0 this)
    this))

(defun OrderHistoryHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun OrderHistoryHelperFactory.jm_getInstance_2 (l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (OrderHistoryHelperFactory.jstatic_FACTORYNAME) (OrderHistoryHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))


(JR.classPackage "OrderHistoryHelperFactory" "taghelpers")

