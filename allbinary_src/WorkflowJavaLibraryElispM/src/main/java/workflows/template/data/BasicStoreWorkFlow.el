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
;;;; package workflows.template.data

(defclass BasicStoreWorkFlow (BasicWorkFlow)
  ())

(JR.registerInterfaces (quote BasicStoreWorkFlow) (quote (StoreWorkFlowInterface )))

    
(defun BasicStoreWorkFlow.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'BasicStoreWorkFlow)))
    (BasicStoreWorkFlow.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun BasicStoreWorkFlow.jinit_2 (this l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicWorkFlow" 2 this l_propertiesHashMap l_pageContext) nil)))
  this)

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this BasicStoreWorkFlow))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (jm_getPropertiesHashMap_0 this) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))))))
(JR.inheritStatics "BasicStoreWorkFlow" "BasicWorkFlow")
(JR.inheritStatics "BasicStoreWorkFlow" "StoreWorkFlowInterface")


(JR.classPackage "BasicStoreWorkFlow" "workflows.template.data")

