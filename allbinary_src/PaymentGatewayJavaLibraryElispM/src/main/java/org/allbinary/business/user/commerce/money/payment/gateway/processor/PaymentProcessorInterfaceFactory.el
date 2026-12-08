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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.processor

(defclass PaymentProcessorInterfaceFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar PaymentProcessorInterfaceFactory.jcell_instance :jnone)
(defun PaymentProcessorInterfaceFactory.jstatic_instance ()
  (when (eq PaymentProcessorInterfaceFactory.jcell_instance :jnone) (setq PaymentProcessorInterfaceFactory.jcell_instance nil) (setq PaymentProcessorInterfaceFactory.jcell_instance (PaymentProcessorInterfaceFactory.jnew_0)))
  PaymentProcessorInterfaceFactory.jcell_instance)
(defun PaymentProcessorInterfaceFactory.jset_instance (value) (setq PaymentProcessorInterfaceFactory.jcell_instance value))
(gv-define-simple-setter PaymentProcessorInterfaceFactory.jstatic_instance PaymentProcessorInterfaceFactory.jset_instance)

    
(defun PaymentProcessorInterfaceFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentProcessorInterfaceFactory.jstatic_instance)))))

    
(defun PaymentProcessorInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentProcessorInterfaceFactory)))
    (PaymentProcessorInterfaceFactory.jinit_0 this)
    this))

(defun PaymentProcessorInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PaymentProcessorInterfaceFactory) l_transformInfoInterface)
  (let (l_paymentTransactionInterface l_gatewayName l_paymentType l_paymentProcessorInterfaceFactoryInterface l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentTransactionInterface (jm_getInstance_1 (PaymentTransactionInterfaceRequestFactory.jm_getInstance_0) l_transformInfoInterface))
            (setf l_gatewayName (jm_getPaymentMethod_0 (jm_getOrderHistory_0 l_paymentTransactionInterface)))
            (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_gatewayName))
                (progn
                (setf l_paymentType (jm_get_1 (PaymentTypeUtil.jm_getInstance_0) l_gatewayName))
                (setf l_paymentProcessorInterfaceFactoryInterface (jm_getPaymentProcessorInterfaceFactoryInterface_0 l_paymentType))
                (cl-return-from jreturn (jm_getInstance_2 l_paymentProcessorInterfaceFactoryInterface l_transformInfoInterface l_paymentTransactionInterface))))
            (JR.throw (JR.newException "Exception" "Error Getting PaymentProcessorInterface"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PaymentProcessorInterfaceFactory" "org.allbinary.business.user.commerce.money.payment.gateway.processor")

