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
;;;; package org.allbinary.data.tables.user.address.billing

(defclass BillingAddressesEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar BillingAddressesEntityFactory.jcell_instance :jnone)
(defun BillingAddressesEntityFactory.jstatic_instance ()
  (when (eq BillingAddressesEntityFactory.jcell_instance :jnone) (setq BillingAddressesEntityFactory.jcell_instance nil) (setq BillingAddressesEntityFactory.jcell_instance (BillingAddressesEntityFactory.jnew_0)))
  BillingAddressesEntityFactory.jcell_instance)
(defun BillingAddressesEntityFactory.jset_instance (value) (setq BillingAddressesEntityFactory.jcell_instance value))
(gv-define-simple-setter BillingAddressesEntityFactory.jstatic_instance BillingAddressesEntityFactory.jset_instance)

    
(defun BillingAddressesEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BillingAddressesEntityFactory.jstatic_instance)))))

    
(defun BillingAddressesEntityFactory.jnew_0 ()
  (let ((this (make-instance 'BillingAddressesEntityFactory)))
    (BillingAddressesEntityFactory.jinit_0 this)
    this))

(defun BillingAddressesEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BillingAddressesEntityFactory) l_userName)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (BillingAddressesEntity.jnew_1 l_userName))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "BillingAddressesEntityFactory" "org.allbinary.data.tables.user.address.billing")

