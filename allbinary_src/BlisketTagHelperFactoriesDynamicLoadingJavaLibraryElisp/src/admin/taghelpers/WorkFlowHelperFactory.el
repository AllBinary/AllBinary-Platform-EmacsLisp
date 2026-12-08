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

(defclass WorkFlowHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote WorkFlowHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar WorkFlowHelperFactory.jcell_CLASSNAME :jnone)
(defun WorkFlowHelperFactory.jstatic_CLASSNAME ()
  (when (eq WorkFlowHelperFactory.jcell_CLASSNAME :jnone) (setq WorkFlowHelperFactory.jcell_CLASSNAME nil) (setq WorkFlowHelperFactory.jcell_CLASSNAME "admin.taghelpers.WorkFlowHelper"))
  WorkFlowHelperFactory.jcell_CLASSNAME)
(defun WorkFlowHelperFactory.jset_CLASSNAME (value) (setq WorkFlowHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter WorkFlowHelperFactory.jstatic_CLASSNAME WorkFlowHelperFactory.jset_CLASSNAME)

(defvar WorkFlowHelperFactory.jcell_FACTORYNAME :jnone)
(defun WorkFlowHelperFactory.jstatic_FACTORYNAME ()
  (when (eq WorkFlowHelperFactory.jcell_FACTORYNAME :jnone) (setq WorkFlowHelperFactory.jcell_FACTORYNAME nil) (setq WorkFlowHelperFactory.jcell_FACTORYNAME "WorkFlowHelperFactory"))
  WorkFlowHelperFactory.jcell_FACTORYNAME)
(defun WorkFlowHelperFactory.jset_FACTORYNAME (value) (setq WorkFlowHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter WorkFlowHelperFactory.jstatic_FACTORYNAME WorkFlowHelperFactory.jset_FACTORYNAME)

    
(defun WorkFlowHelperFactory.jnew_0 ()
  (let ((this (make-instance 'WorkFlowHelperFactory)))
    (WorkFlowHelperFactory.jinit_0 this)
    this))

(defun WorkFlowHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this WorkFlowHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (WorkFlowHelperFactory.jstatic_FACTORYNAME) (WorkFlowHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "WorkFlowHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "WorkFlowHelperFactory" "admin.taghelpers")

