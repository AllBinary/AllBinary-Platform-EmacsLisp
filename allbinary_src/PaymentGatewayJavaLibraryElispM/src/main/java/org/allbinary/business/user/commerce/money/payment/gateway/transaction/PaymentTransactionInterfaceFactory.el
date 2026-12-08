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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction

(defclass PaymentTransactionInterfaceFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar PaymentTransactionInterfaceFactory.jcell_instance :jnone)
(defun PaymentTransactionInterfaceFactory.jstatic_instance ()
  (when (eq PaymentTransactionInterfaceFactory.jcell_instance :jnone) (setq PaymentTransactionInterfaceFactory.jcell_instance nil) (setq PaymentTransactionInterfaceFactory.jcell_instance (PaymentTransactionInterfaceFactory.jnew_0)))
  PaymentTransactionInterfaceFactory.jcell_instance)
(defun PaymentTransactionInterfaceFactory.jset_instance (value) (setq PaymentTransactionInterfaceFactory.jcell_instance value))
(gv-define-simple-setter PaymentTransactionInterfaceFactory.jstatic_instance PaymentTransactionInterfaceFactory.jset_instance)

    
(defun PaymentTransactionInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentTransactionInterfaceFactory.jstatic_instance)))))

    
(defun PaymentTransactionInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionInterfaceFactory)))
    (PaymentTransactionInterfaceFactory.jinit_0 this)
    this))

(defun PaymentTransactionInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PaymentTransactionInterfaceFactory) l_orderReview)
  (let (l_gatewayName l_paymentType l_paymentTransactionInterfaceFactoryInterface l_paymentTransactionInterface l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gatewayName (jm_getPaymentMethod_0 l_orderReview))
            (if (not (null l_gatewayName))
                (progn
                (setf l_paymentType (jm_get_1 (PaymentTypeUtil.jm_getInstance_0) l_gatewayName))
                (setf l_paymentTransactionInterfaceFactoryInterface (jm_getPaymentTransactionInterfaceFactoryInterface_0 l_paymentType))
                (setf l_paymentTransactionInterface (jm_getInstance_1 l_paymentTransactionInterfaceFactoryInterface l_orderReview))
                (cl-return-from jreturn l_paymentTransactionInterface)))
            (JR.throw (JR.newException "Exception" (JR.concat (JR.concat "Failed to create PaymentTransactionInterface: " "GatewayName is: ") l_gatewayName)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate test data" this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PaymentTransactionInterfaceFactory" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

