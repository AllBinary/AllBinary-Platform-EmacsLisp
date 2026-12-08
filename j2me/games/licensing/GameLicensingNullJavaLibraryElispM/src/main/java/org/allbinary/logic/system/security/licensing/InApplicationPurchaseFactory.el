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
;;;; package org.allbinary.logic.system.security.licensing

(defclass InApplicationPurchaseFactory (JObject)
  ())

(defvar InApplicationPurchaseFactory.jcell_instance :jnone)
(defun InApplicationPurchaseFactory.jstatic_instance ()
  (when (eq InApplicationPurchaseFactory.jcell_instance :jnone) (setq InApplicationPurchaseFactory.jcell_instance nil) (setq InApplicationPurchaseFactory.jcell_instance (InApplicationPurchaseFactory.jnew_0)))
  InApplicationPurchaseFactory.jcell_instance)
(defun InApplicationPurchaseFactory.jset_instance (value) (setq InApplicationPurchaseFactory.jcell_instance value))
(gv-define-simple-setter InApplicationPurchaseFactory.jstatic_instance InApplicationPurchaseFactory.jset_instance)

    
(defun InApplicationPurchaseFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InApplicationPurchaseFactory.jstatic_instance)))))

    
(defun InApplicationPurchaseFactory.jnew_0 ()
  (let ((this (make-instance 'InApplicationPurchaseFactory)))
    (InApplicationPurchaseFactory.jinit_0 this)
    this))

(defun InApplicationPurchaseFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this InApplicationPurchaseFactory) l_anyType l_stateObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onCreate_2) (cl-defgeneric jm_onCreate_2 (this p1 p2)))
(cl-defmethod jm_onCreate_2 ((this InApplicationPurchaseFactory) l_anyType l_stateObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onStart_0) (cl-defgeneric jm_onStart_0 (this)))
(cl-defmethod jm_onStart_0 ((this InApplicationPurchaseFactory))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onResult_3) (cl-defgeneric jm_onResult_3 (this p1 p2 p3)))
(cl-defmethod jm_onResult_3 ((this InApplicationPurchaseFactory) l_requestCode l_resultCode l_data)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onSaveState_1) (cl-defgeneric jm_onSaveState_1 (this p1)))
(cl-defmethod jm_onSaveState_1 ((this InApplicationPurchaseFactory) l_anyType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onStop_0) (cl-defgeneric jm_onStop_0 (this)))
(cl-defmethod jm_onStop_0 ((this InApplicationPurchaseFactory))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onDestroy_0) (cl-defgeneric jm_onDestroy_0 (this)))
(cl-defmethod jm_onDestroy_0 ((this InApplicationPurchaseFactory))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_purchase_1) (cl-defgeneric jm_purchase_1 (this p1)))
(cl-defmethod jm_purchase_1 ((this InApplicationPurchaseFactory) l_lockableFeature)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isPurchased_1) (cl-defgeneric jm_isPurchased_1 (this p1)))
(cl-defmethod jm_isPurchased_1 ((this InApplicationPurchaseFactory) l_lockableFeature)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this InApplicationPurchaseFactory) l_lockableFeature)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this InApplicationPurchaseFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_isEnabled_0) (cl-defgeneric jm_isEnabled_0 (this)))
(cl-defmethod jm_isEnabled_0 ((this InApplicationPurchaseFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))


(JR.classPackage "InApplicationPurchaseFactory" "org.allbinary.logic.system.security.licensing")

