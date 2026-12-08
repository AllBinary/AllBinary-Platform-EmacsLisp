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

(defclass StoreTagWorkFlowHelperFactory (JObject)
  ())

(JR.registerInterfaces (quote StoreTagWorkFlowHelperFactory) (quote (TagHelperFactoryInterface )))

(defvar StoreTagWorkFlowHelperFactory.jcell_CLASSNAME :jnone)
(defun StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME ()
  (when (eq StoreTagWorkFlowHelperFactory.jcell_CLASSNAME :jnone) (setq StoreTagWorkFlowHelperFactory.jcell_CLASSNAME nil) (setq StoreTagWorkFlowHelperFactory.jcell_CLASSNAME "taghelpers.StoreTagWorkFlowHelper"))
  StoreTagWorkFlowHelperFactory.jcell_CLASSNAME)
(defun StoreTagWorkFlowHelperFactory.jset_CLASSNAME (value) (setq StoreTagWorkFlowHelperFactory.jcell_CLASSNAME value))
(gv-define-simple-setter StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME StoreTagWorkFlowHelperFactory.jset_CLASSNAME)

(defvar StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME :jnone)
(defun StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME ()
  (when (eq StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME :jnone) (setq StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME nil) (setq StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME "taghelpers.StoreTagWorkFlowHelperFactory"))
  StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME)
(defun StoreTagWorkFlowHelperFactory.jset_FACTORYNAME (value) (setq StoreTagWorkFlowHelperFactory.jcell_FACTORYNAME value))
(gv-define-simple-setter StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME StoreTagWorkFlowHelperFactory.jset_FACTORYNAME)

    
(defun StoreTagWorkFlowHelperFactory.jnew_0 ()
  (let ((this (make-instance 'StoreTagWorkFlowHelperFactory)))
    (StoreTagWorkFlowHelperFactory.jinit_0 this)
    this))

(defun StoreTagWorkFlowHelperFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this StoreTagWorkFlowHelperFactory) l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HelperFactory.jm_getInstance_4 (StoreTagWorkFlowHelperFactory.jstatic_FACTORYNAME) (StoreTagWorkFlowHelperFactory.jstatic_CLASSNAME) l_propertiesHashMap l_pageContext)))))
(JR.inheritStatics "StoreTagWorkFlowHelperFactory" "TagHelperFactoryInterface")


(JR.classPackage "StoreTagWorkFlowHelperFactory" "taghelpers")

