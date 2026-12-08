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

(defclass PaymentTransactionInterfaceRequestFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar PaymentTransactionInterfaceRequestFactory.jcell_instance :jnone)
(defun PaymentTransactionInterfaceRequestFactory.jstatic_instance ()
  (when (eq PaymentTransactionInterfaceRequestFactory.jcell_instance :jnone) (setq PaymentTransactionInterfaceRequestFactory.jcell_instance nil) (setq PaymentTransactionInterfaceRequestFactory.jcell_instance (PaymentTransactionInterfaceRequestFactory.jnew_0)))
  PaymentTransactionInterfaceRequestFactory.jcell_instance)
(defun PaymentTransactionInterfaceRequestFactory.jset_instance (value) (setq PaymentTransactionInterfaceRequestFactory.jcell_instance value))
(gv-define-simple-setter PaymentTransactionInterfaceRequestFactory.jstatic_instance PaymentTransactionInterfaceRequestFactory.jset_instance)

    
(defun PaymentTransactionInterfaceRequestFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentTransactionInterfaceRequestFactory.jstatic_instance)))))

    
(defun PaymentTransactionInterfaceRequestFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentTransactionInterfaceRequestFactory)))
    (PaymentTransactionInterfaceRequestFactory.jinit_0 this)
    this))

(defun PaymentTransactionInterfaceRequestFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this PaymentTransactionInterfaceRequestFactory) l_transformInfoInterface)
  (let (l_httpTransformInfoInterface l_pageContext l_httpServletRequest l_command l_propertiesHashMap l_weblisketSession l_storeFrontInterface l_order l_orderId l_orderHistoryEntityInterface l_orderReview l_orderPaymentInfo l_paymentTransactionInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_httpTransformInfoInterface l_transformInfoInterface)
            (setf l_pageContext (jm_getPageContext_0 l_httpTransformInfoInterface))
            (setf l_httpServletRequest (jm_getRequest_0 l_pageContext))
            (setf l_command (jm_getParameter_1 l_httpServletRequest (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (and (not (null l_command)) (= (JR.compareTo l_command (GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR)) 0))
                (progn
                (cl-return-from jreturn (jm_generateFromTestData_1 this l_transformInfoInterface)))
                (progn
                (setf l_propertiesHashMap (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface))
                (setf l_weblisketSession (WeblisketSession.jnew_2 l_propertiesHashMap l_pageContext))
                (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_weblisketSession)))
                (setf l_order (jm_getOrder_0 l_weblisketSession))
                (setf l_orderId (jm_getId_0 l_order))
                (setf l_orderHistoryEntityInterface (OrderHistoryEntityFactory.jm_getInstance_0))
                (setf l_orderReview (jm_getOrder_1 l_orderHistoryEntityInterface l_orderId))
                (setf l_orderPaymentInfo (jm_getPaymentInfo_0 l_orderReview))
                (jm_setTransactionType_1 l_orderPaymentInfo (JR.toString (slot-value (TransactionTypeFactory.jm_getInstance_0) 'f_SALE)))
                (jm_setTenderType_1 l_orderPaymentInfo (JR.toString (slot-value (TenderTypeFactory.jm_getInstance_0) 'f_CREDITCARD)))
                (jm_setPaymentInfo_1 l_orderReview l_orderPaymentInfo)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getId_0 l_orderReview) this "getPaymentTransactionInterface()")))
                (setf l_paymentTransactionInterface (jm_getInstance_1 (PaymentTransactionInterfaceFactory.jm_getInstance_0) l_orderReview))
                (cl-return-from jreturn l_paymentTransactionInterface)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getPaymentTransactionInterface()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateFromTestData_1) (cl-defgeneric jm_generateFromTestData_1 (this p1)))
(cl-defmethod jm_generateFromTestData_1 ((this PaymentTransactionInterfaceRequestFactory) l_transformInfoInterface)
  (let (l_httpTransformInfoInterface l_propertiesHashMap l_pageContext l_weblisketSession l_storeFrontInterface l_httpServletRequest l_gatewayName l_transactionType l_tenderType l_payment l_orderReview l_orderId l_account l_expirationDate l_checkNumber l_driversLicense l_magneticInkCheckReader l_aba l_accountType l_name l_street l_city l_state l_zip l_streetAddress l_email l_amount l_paymentTransactionInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_httpTransformInfoInterface l_transformInfoInterface)
            (setf l_propertiesHashMap (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface))
            (setf l_pageContext (jm_getPageContext_0 l_httpTransformInfoInterface))
            (setf l_weblisketSession (WeblisketSession.jnew_2 l_propertiesHashMap l_pageContext))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_weblisketSession)))
            (setf l_httpServletRequest (jm_getRequest_0 l_pageContext))
            (setf l_gatewayName (jm_getPaymentMethod_0 l_weblisketSession))
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_gatewayName)
                (progn
                (setf l_gatewayName (jm_getParameter_1 l_httpServletRequest (JR.toString (PaymentGatewayData.jstatic_NAME))))))
            (setf l_transactionType (jm_getParameter_1 l_httpServletRequest (PaymentData.jstatic_TRANSACTIONTYPE)))
            (setf l_tenderType (jm_getParameter_1 l_httpServletRequest (PaymentData.jstatic_TENDERTYPE)))
            (setf l_payment (Payment.jnew_0))
            (jm_setTransactionType_1 l_payment l_transactionType)
            (jm_setTenderType_1 l_payment l_tenderType)
            (setf l_orderReview (OrderHistory.jnew_1 (Basket.jnew_0)))
            (jm_setStoreName_1 l_orderReview (jm_getName_0 l_storeFrontInterface))
            (jm_setPaymentMethod_1 l_orderReview l_gatewayName)
            (jm_setUserName_1 l_orderReview "testing")
            (setf l_orderId (jm_getParameter_1 l_httpServletRequest "orderNumber"))
            (if (or (null l_orderId) (= (JR.compareTo l_orderId (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_orderId (jm_getNext_0 (OrderIdGenerator.jnew_0)))
                (jm_setId_1 l_orderReview l_orderId)
                (setf l_account (jm_getParameter_1 l_httpServletRequest "account"))
                (setf l_expirationDate (jm_getParameter_1 l_httpServletRequest "expirationDate"))
                (setf l_checkNumber (jm_getParameter_1 l_httpServletRequest "checkNumber"))
                (setf l_driversLicense (jm_getParameter_1 l_httpServletRequest "driversLicense"))
                (setf l_magneticInkCheckReader (jm_getParameter_1 l_httpServletRequest "magneticInkCheckReader"))
                (setf l_aba (jm_getParameter_1 l_httpServletRequest "aba"))
                (setf l_accountType (jm_getParameter_1 l_httpServletRequest "accountType"))
                (setf l_name (jm_getParameter_1 l_httpServletRequest "name"))
                (jm_setName_1 l_payment l_name)
                (jm_setNumber_1 l_payment l_account)
                (jm_setExpiration_1 l_payment l_expirationDate)
                (jm_setCheckNumber_1 l_payment l_checkNumber)
                (jm_setDriversLicense_1 l_payment l_driversLicense)
                (jm_setMagneticInkCheckReader_1 l_payment l_magneticInkCheckReader)
                (jm_setAba_1 l_payment l_aba)
                (jm_setAccountType_1 l_payment l_accountType)
                (setf l_street (jm_getParameter_1 l_httpServletRequest "street"))
                (setf l_city (jm_getParameter_1 l_httpServletRequest "city"))
                (setf l_state (jm_getParameter_1 l_httpServletRequest "state"))
                (setf l_zip (jm_getParameter_1 l_httpServletRequest "zip"))
                (setf l_streetAddress (StreetAddress.jnew_0))
                (jm_setName_1 l_streetAddress l_name)
                (jm_setStreet_1 l_streetAddress l_street)
                (jm_setCity_1 l_streetAddress l_city)
                (jm_setState_1 l_streetAddress l_state)
                (jm_setCode_1 l_streetAddress l_zip)
                (setf l_email (jm_getParameter_1 l_httpServletRequest "email"))
                (setf l_amount (jm_getParameter_1 l_httpServletRequest "amount"))
                (jm_setTotal_1 l_orderReview (Money.jnew_1 l_amount))
                (jm_setBillingAddress_1 l_orderReview l_streetAddress))
                (progn
                (jm_setId_1 l_orderReview l_orderId)))
            (jm_setPaymentInfo_1 l_orderReview l_payment)
            (setf l_paymentTransactionInterface (jm_getInstance_1 (PaymentTransactionInterfaceFactory.jm_getInstance_0) l_orderReview))
            (cl-return-from jreturn l_paymentTransactionInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generatePaymentTransactionInterfaceFromTestData()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PaymentTransactionInterfaceRequestFactory" "org.allbinary.business.user.commerce.money.payment.gateway.transaction")

