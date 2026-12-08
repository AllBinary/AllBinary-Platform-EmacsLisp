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

(defclass WorkFlowRequestHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote WorkFlowRequestHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar WorkFlowRequestHelperFactory.jcell_CLASSNAME :jnone)
(defun WorkFlowRequestHelperFactory.jstatic_CLASSNAME ()
  (when (eq WorkFlowRequestHelperFactory.jcell_CLASSNAME :jnone) (setq WorkFlowRequestHelperFactory.jcell_CLASSNAME nil) (setq WorkFlowRequestHelperFactory.jcell_CLASSNAME "admin.taghelpers.WorkFlowHelper"))
  WorkFlowRequestHelperFactory.jcell_CLASSNAME)
(defun WorkFlowRequestHelperFactory.jset_CLASSNAME (value) (setq WorkFlowRequestHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter WorkFlowRequestHelperFactory.jstatic_CLASSNAME WorkFlowRequestHelperFactory.jset_CLASSNAME)

(defvar WorkFlowRequestHelperFactory.jcell_FACTORYNAME :jnone)
(defun WorkFlowRequestHelperFactory.jstatic_FACTORYNAME ()
  (when (eq WorkFlowRequestHelperFactory.jcell_FACTORYNAME :jnone) (setq WorkFlowRequestHelperFactory.jcell_FACTORYNAME nil) (setq WorkFlowRequestHelperFactory.jcell_FACTORYNAME "WorkFlowHelperFactory"))
  WorkFlowRequestHelperFactory.jcell_FACTORYNAME)
(defun WorkFlowRequestHelperFactory.jset_FACTORYNAME (value) (setq WorkFlowRequestHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter WorkFlowRequestHelperFactory.jstatic_FACTORYNAME WorkFlowRequestHelperFactory.jset_FACTORYNAME)

    
(defun WorkFlowRequestHelperFactory.jnew_0 ()
  (let ((this (make-instance 'WorkFlowRequestHelperFactory)))
    (WorkFlowRequestHelperFactory.jinit_0 this)
    this))

(defun WorkFlowRequestHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this WorkFlowRequestHelperFactory) l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (WorkFlowRequestHelperFactory.jstatic_FACTORYNAME) (WorkFlowRequestHelperFactory.jstatic_CLASSNAME) l_hashMap l_pageContext)))))
(JR.inheritStatics "WorkFlowRequestHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "WorkFlowRequestHelperFactory" "admin.taghelpers")

