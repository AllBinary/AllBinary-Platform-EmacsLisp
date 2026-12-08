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
;;;; package org.allbinary.business.user.commerce.money.payment

(defclass Payment (JObject)
  ((f_name :initform nil)
   (f_expiration :initform nil)
   (f_encryption :initform nil)
   (f_number :initform nil)
   (f_id :initform nil)
   (f_type :initform nil)
   (f_tenderType :initform nil)
   (f_transactionType :initform nil)
   (f_aba :initform nil)
   (f_account :initform nil)
   (f_accountType :initform nil)
   (f_authorizationCode :initform nil)
   (f_checkNumber :initform nil)
   (f_checkType :initform nil)
   (f_driversLicense :initform nil)
   (f_magneticInkCheckReader :initform nil)
   (f_isDefault :initform nil)))

(JR.registerInterfaces (quote Payment) (quote (PaymentInterface DomNodeInterface )))

    
(defun Payment.jnew_1 (l_payment)
  (let ((this (make-instance 'Payment)))
    (Payment.jinit_1 this l_payment)
    this))

(defun Payment.jinit_1 (this l_payment)
  (JR.overload (list
    (list (function Payment.jinit_1__1) (list "?" "L:HashMap"))
    (list (function Payment.jinit_1__2) (list "?" "L:ServletRequest"))) this l_payment))

(defun Payment.jinit_1__1 (this l_payment)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let (l_def)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_payment (PaymentData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_type) (jm_get_1 l_payment (PaymentData.jstatic_TYPE)))
        (setf (JR.lexicalField this 'f_expiration) (jm_get_1 l_payment (PaymentData.jstatic_EXPIRATION)))
        (setf (JR.lexicalField this 'f_encryption) (jm_get_1 l_payment (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION)))
        (setf (JR.lexicalField this 'f_number) (jm_decrypt_1 (SuperCrypt.jnew_1 (jm_intValue_0 (JR.lexicalField this 'f_encryption))) (jm_get_1 l_payment (PaymentData.jstatic_NUMBER))))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_payment (PaymentData.jstatic_ID)))
        (setf l_def (jm_get_1 l_payment (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT)))
        (if (and (not (null l_def)) (= (JR.compareTo l_def (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT)) 0))
            (progn
            (setf (JR.lexicalField this 'f_isDefault) t))
            (progn
            (setf (JR.lexicalField this 'f_isDefault) nil)))
        (setf (JR.lexicalField this 'f_tenderType) (jm_get_1 l_payment (PaymentData.jstatic_TENDERTYPE)))
        (setf (JR.lexicalField this 'f_transactionType) (jm_get_1 l_payment (PaymentData.jstatic_TRANSACTIONTYPE)))
        (setf (JR.lexicalField this 'f_aba) (jm_get_1 l_payment (PaymentData.jstatic_ABA)))
        (setf (JR.lexicalField this 'f_account) (jm_get_1 l_payment (PaymentData.jstatic_ACCOUNT)))
        (setf (JR.lexicalField this 'f_accountType) (jm_get_1 l_payment (PaymentData.jstatic_ACCOUNTTYPE)))
        (setf (JR.lexicalField this 'f_authorizationCode) (jm_get_1 l_payment (PaymentData.jstatic_AUTHORIZATIONCODE)))
        (setf (JR.lexicalField this 'f_checkNumber) (jm_get_1 l_payment (PaymentData.jstatic_CHECKNUMBER)))
        (setf (JR.lexicalField this 'f_checkType) (jm_get_1 l_payment (PaymentData.jstatic_CHECKTYPE)))
        (setf (JR.lexicalField this 'f_driversLicense) (jm_get_1 l_payment (PaymentData.jstatic_DRIVERSLICENSE)))
        (setf (JR.lexicalField this 'f_magneticInkCheckReader) (jm_get_1 l_payment (PaymentData.jstatic_MAGNETICINKCHECKREADER)))))
  this)

    
(defun Payment.jinit_1__2 (this l_request)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) (jm_getParameter_1 l_request (PaymentData.jstatic_NAME)))
        (setf (JR.lexicalField this 'f_type) (jm_getParameter_1 l_request (PaymentData.jstatic_TYPE)))
        (setf (JR.lexicalField this 'f_expiration) (jm_getParameter_1 l_request (PaymentData.jstatic_EXPIRATION)))
        (setf (JR.lexicalField this 'f_number) (jm_getParameter_1 l_request (PaymentData.jstatic_NUMBER)))
        (setf (JR.lexicalField this 'f_tenderType) (jm_getParameter_1 l_request (PaymentData.jstatic_TENDERTYPE)))
        (setf (JR.lexicalField this 'f_transactionType) (jm_getParameter_1 l_request (PaymentData.jstatic_TRANSACTIONTYPE)))
        (setf (JR.lexicalField this 'f_aba) (jm_getParameter_1 l_request (PaymentData.jstatic_ABA)))
        (setf (JR.lexicalField this 'f_account) (jm_getParameter_1 l_request (PaymentData.jstatic_ACCOUNT)))
        (setf (JR.lexicalField this 'f_accountType) (jm_getParameter_1 l_request (PaymentData.jstatic_ACCOUNTTYPE)))
        (setf (JR.lexicalField this 'f_authorizationCode) (jm_getParameter_1 l_request (PaymentData.jstatic_AUTHORIZATIONCODE)))
        (setf (JR.lexicalField this 'f_checkNumber) (jm_getParameter_1 l_request (PaymentData.jstatic_CHECKNUMBER)))
        (setf (JR.lexicalField this 'f_checkType) (jm_getParameter_1 l_request (PaymentData.jstatic_CHECKTYPE)))
        (setf (JR.lexicalField this 'f_driversLicense) (jm_getParameter_1 l_request (PaymentData.jstatic_DRIVERSLICENSE)))
        (setf (JR.lexicalField this 'f_magneticInkCheckReader) (jm_getParameter_1 l_request (PaymentData.jstatic_MAGNETICINKCHECKREADER)))))
  this)

    
(defun Payment.jnew_0 ()
  (let ((this (make-instance 'Payment)))
    (Payment.jinit_0 this)
    this))

(defun Payment.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_isDefault) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Payment))
  (let (l_stringUtil l_aFalse)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_aFalse nil)
        (if (or (null (JR.lexicalField this 'f_name)) (= (JR.compareTo (JR.lexicalField this 'f_name) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
            (progn
            (cl-return-from jreturn l_aFalse)))
        (if (or (null (JR.lexicalField this 'f_type)) (= (JR.compareTo (JR.lexicalField this 'f_type) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
            (progn
            (cl-return-from jreturn l_aFalse)))
        (if (or (null (JR.lexicalField this 'f_expiration)) (= (JR.compareTo (JR.lexicalField this 'f_expiration) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
            (progn
            (cl-return-from jreturn l_aFalse)))
        (if (or (null (JR.lexicalField this 'f_number)) (= (JR.compareTo (JR.lexicalField this 'f_number) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
            (progn
            (cl-return-from jreturn l_aFalse)))
        (if (> (length (JR.lexicalField this 'f_number)) (CreditCardType.jstatic_MAXLEN))
            (progn
            (cl-return-from jreturn l_aFalse)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_setTenderType_1) (cl-defgeneric jm_setTenderType_1 (this p1)))
(cl-defmethod jm_setTenderType_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tenderType) l_value))))

    
(unless (fboundp 'jm_setTransactionType_1) (cl-defgeneric jm_setTransactionType_1 (this p1)))
(cl-defmethod jm_setTransactionType_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transactionType) l_value))))

    
(unless (fboundp 'jm_setAuthorizationCode_1) (cl-defgeneric jm_setAuthorizationCode_1 (this p1)))
(cl-defmethod jm_setAuthorizationCode_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_authorizationCode) l_value))))

    
(unless (fboundp 'jm_setCheckType_1) (cl-defgeneric jm_setCheckType_1 (this p1)))
(cl-defmethod jm_setCheckType_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_checkType) l_value))))

    
(unless (fboundp 'jm_setCheckNumber_1) (cl-defgeneric jm_setCheckNumber_1 (this p1)))
(cl-defmethod jm_setCheckNumber_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_checkNumber) l_value))))

    
(unless (fboundp 'jm_setDriversLicense_1) (cl-defgeneric jm_setDriversLicense_1 (this p1)))
(cl-defmethod jm_setDriversLicense_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_driversLicense) l_value))))

    
(unless (fboundp 'jm_setMagneticInkCheckReader_1) (cl-defgeneric jm_setMagneticInkCheckReader_1 (this p1)))
(cl-defmethod jm_setMagneticInkCheckReader_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_magneticInkCheckReader) l_value))))

    
(unless (fboundp 'jm_setAba_1) (cl-defgeneric jm_setAba_1 (this p1)))
(cl-defmethod jm_setAba_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_aba) l_value))))

    
(unless (fboundp 'jm_setAccountType_1) (cl-defgeneric jm_setAccountType_1 (this p1)))
(cl-defmethod jm_setAccountType_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_accountType) l_value))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setType_1) (cl-defgeneric jm_setType_1 (this p1)))
(cl-defmethod jm_setType_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_value))))

    
(unless (fboundp 'jm_setExpiration_1) (cl-defgeneric jm_setExpiration_1 (this p1)))
(cl-defmethod jm_setExpiration_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_expiration) l_value))))

    
(unless (fboundp 'jm_setNumber_1) (cl-defgeneric jm_setNumber_1 (this p1)))
(cl-defmethod jm_setNumber_1 ((this Payment) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_number) l_value))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_getExpiration_0) (cl-defgeneric jm_getExpiration_0 (this)))
(cl-defmethod jm_getExpiration_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_expiration)))))

    
(unless (fboundp 'jm_getEncryption_0) (cl-defgeneric jm_getEncryption_0 (this)))
(cl-defmethod jm_getEncryption_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_encryption)))))

    
(unless (fboundp 'jm_getNumber_0) (cl-defgeneric jm_getNumber_0 (this)))
(cl-defmethod jm_getNumber_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_number)))))

    
(unless (fboundp 'jm_getTenderType_0) (cl-defgeneric jm_getTenderType_0 (this)))
(cl-defmethod jm_getTenderType_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tenderType)))))

    
(unless (fboundp 'jm_getTransactionType_0) (cl-defgeneric jm_getTransactionType_0 (this)))
(cl-defmethod jm_getTransactionType_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transactionType)))))

    
(unless (fboundp 'jm_getAba_0) (cl-defgeneric jm_getAba_0 (this)))
(cl-defmethod jm_getAba_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_aba)))))

    
(unless (fboundp 'jm_getAccount_0) (cl-defgeneric jm_getAccount_0 (this)))
(cl-defmethod jm_getAccount_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_account)))))

    
(unless (fboundp 'jm_getAccountType_0) (cl-defgeneric jm_getAccountType_0 (this)))
(cl-defmethod jm_getAccountType_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_accountType)))))

    
(unless (fboundp 'jm_getAuthorizationCode_0) (cl-defgeneric jm_getAuthorizationCode_0 (this)))
(cl-defmethod jm_getAuthorizationCode_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_authorizationCode)))))

    
(unless (fboundp 'jm_getCheckNumber_0) (cl-defgeneric jm_getCheckNumber_0 (this)))
(cl-defmethod jm_getCheckNumber_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_checkNumber)))))

    
(unless (fboundp 'jm_getCheckType_0) (cl-defgeneric jm_getCheckType_0 (this)))
(cl-defmethod jm_getCheckType_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_checkType)))))

    
(unless (fboundp 'jm_getDriversLicense_0) (cl-defgeneric jm_getDriversLicense_0 (this)))
(cl-defmethod jm_getDriversLicense_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_driversLicense)))))

    
(unless (fboundp 'jm_getMagneticInkCheckReader_0) (cl-defgeneric jm_getMagneticInkCheckReader_0 (this)))
(cl-defmethod jm_getMagneticInkCheckReader_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_magneticInkCheckReader)))))

    
(unless (fboundp 'jm_getLastFour_0) (cl-defgeneric jm_getLastFour_0 (this)))
(cl-defmethod jm_getLastFour_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (if (and (> (length (JR.lexicalField this 'f_number)) (PaymentData.jstatic_MIN)) (<= (length (JR.lexicalField this 'f_number)) (PaymentData.jstatic_MAX)))
            (progn
            (cl-return-from jreturn (JR.substring (JR.lexicalField this 'f_number) (JR.i32 (- (length (JR.lexicalField this 'f_number)) 4)))))
            (progn
            (cl-return-from jreturn "Invalid #"))))))

    
(unless (fboundp 'jm_isDefault_0) (cl-defgeneric jm_isDefault_0 (this)))
(cl-defmethod jm_isDefault_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isDefault)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this Payment))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (PaymentData.jstatic_NAME) (JR.lexicalField this 'f_name))
        (jm_put_2 l_hashMap (PaymentData.jstatic_TYPE) (JR.lexicalField this 'f_type))
        (jm_put_2 l_hashMap (PaymentData.jstatic_EXPIRATION) (JR.lexicalField this 'f_expiration))
        (jm_put_2 l_hashMap (PaymentData.jstatic_NUMBER) (jm_getLastFour_0 this))
        (jm_put_2 l_hashMap (PaymentData.jstatic_TENDERTYPE) (JR.lexicalField this 'f_tenderType))
        (jm_put_2 l_hashMap (PaymentData.jstatic_TRANSACTIONTYPE) (JR.lexicalField this 'f_transactionType))
        (jm_put_2 l_hashMap (PaymentData.jstatic_ABA) (JR.lexicalField this 'f_aba))
        (jm_put_2 l_hashMap (PaymentData.jstatic_ACCOUNT) (JR.lexicalField this 'f_account))
        (jm_put_2 l_hashMap (PaymentData.jstatic_ACCOUNTTYPE) (JR.lexicalField this 'f_accountType))
        (jm_put_2 l_hashMap (PaymentData.jstatic_AUTHORIZATIONCODE) (JR.lexicalField this 'f_authorizationCode))
        (jm_put_2 l_hashMap (PaymentData.jstatic_CHECKNUMBER) (JR.lexicalField this 'f_checkNumber))
        (jm_put_2 l_hashMap (PaymentData.jstatic_DRIVERSLICENSE) (JR.lexicalField this 'f_driversLicense))
        (jm_put_2 l_hashMap (PaymentData.jstatic_MAGNETICINKCHECKREADER) (JR.lexicalField this 'f_magneticInkCheckReader))
        (if (JR.lexicalField this 'f_isDefault)
            (progn
            (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT)))
            (progn
            (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this Payment) l_document)
  (let (l_hashMap l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (PaymentData.jstatic_PAYMENT) l_hashMap))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this Payment) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this Payment))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "Payment" "PaymentInterface")
(JR.inheritStatics "Payment" "DomNodeInterface")


(JR.classPackage "Payment" "org.allbinary.business.user.commerce.money.payment")

