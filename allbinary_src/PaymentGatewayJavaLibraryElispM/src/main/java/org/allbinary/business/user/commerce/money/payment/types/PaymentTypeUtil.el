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
;;;; package org.allbinary.business.user.commerce.money.payment.types

(defclass PaymentTypeUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_PAYMENTGATEWAYFILEPATHSTRING :initform nil)
   (f_SHIPPINGMETHODSFILENAME :initform nil)
   (f_defaultName :initform nil)
   (f_paymentTypeVector :initform nil)))

(defvar PaymentTypeUtil.jclinit_state nil)
(defun PaymentTypeUtil.jclinit ()
  (unless PaymentTypeUtil.jclinit_state
    (setf PaymentTypeUtil.jclinit_state t)
    (PaymentTypeUtil.jinitializer))
  nil)

(defvar PaymentTypeUtil.jcell_instance :jnone)
(defun PaymentTypeUtil.jstatic_instance ()
  (PaymentTypeUtil.jclinit)
  (when (eq PaymentTypeUtil.jcell_instance :jnone) (setq PaymentTypeUtil.jcell_instance nil) (setq PaymentTypeUtil.jcell_instance (PaymentTypeUtil.jnew_0)))
  PaymentTypeUtil.jcell_instance)
(defun PaymentTypeUtil.jset_instance (value)
  (PaymentTypeUtil.jclinit) (setq PaymentTypeUtil.jcell_instance value))
(gv-define-simple-setter PaymentTypeUtil.jstatic_instance PaymentTypeUtil.jset_instance)

    
(defun PaymentTypeUtil.jinitializer ()
  (let ()
    (cl-block jreturn nil)))

    
(defun PaymentTypeUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentTypeUtil.jstatic_instance)))))

    
(defun PaymentTypeUtil.jnew_0 ()
  (PaymentTypeUtil.jclinit)
  (let ((this (make-instance 'PaymentTypeUtil)))
    (PaymentTypeUtil.jinit_0 this)
    this))

(defun PaymentTypeUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_SHIPPINGMETHODSFILENAME) "paymentGatewayTypes.xml")
    (setf (slot-value this 'f_defaultName) nil)
    (setf (slot-value this 'f_paymentTypeVector) (BasicArrayListD.jnew_0))
  (let (l_stringBuffer l_sep)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_sep (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "generic")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "user")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "commerce")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "money")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "payment")
        (jm_append_1 l_stringBuffer l_sep)
        (jm_append_1 l_stringBuffer "gateway")
        (jm_append_1 l_stringBuffer l_sep)
        (setf (JR.lexicalField this 'f_PAYMENTGATEWAYFILEPATHSTRING) (jm_toString_0 l_stringBuffer))))
  this)

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this PaymentTypeUtil) l_paymentType)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_paymentTypeVector) l_paymentType))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this PaymentTypeUtil) l_paymentTypeString)
  (let (l_size l_paymentType l_i)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_paymentTypeVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_paymentType (jm_get_1 (JR.lexicalField this 'f_paymentTypeVector) l_i))
            (if (= (jm_compareTo_1 (jm_getName_0 (jm_getBasicPaymentType_0 l_paymentType)) l_paymentTypeString) 0)
                (progn
                (cl-return-from jreturn l_paymentType))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat "Unknown PaymentType: " l_paymentTypeString))))))

    
(unless (fboundp 'jm_initDefault_1) (cl-defgeneric jm_initDefault_1 (this p1)))
(cl-defmethod jm_initDefault_1 ((this PaymentTypeUtil) l_storeName)
  (let (l_stringBuffer l_abPath l_data l_document l_nodeList l_node l_defaultPaymentGatewayNode l_defaultPaymentGatewayNodeValue l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "initDefault Payment: " (JR.lexicalField this 'f_defaultName)) this "initDefault")))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_defaultName))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
            (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
            (jm_append_1 l_stringBuffer l_storeName)
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_PAYMENTGATEWAYFILEPATHSTRING))
            (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (JR.lexicalField this 'f_SHIPPINGMETHODSFILENAME)))
            (setf l_data (jm_get_1 (CryptFileReader.jnew_2 (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)) l_abPath))
            (setf l_document (DomDocumentHelper.jm_create_1 l_data))
            (setf l_nodeList (jm_getElementsByTagName_1 l_document (PaymentGatewaysData.jstatic_NAME)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_node (jm_item_1 l_nodeList l_index))
                (setf l_defaultPaymentGatewayNode (DomSearchHelper.jm_getNode_2 (slot-value (EntryData.jm_getInstance_0) 'f_DEFAULT) (jm_getChildNodes_0 l_node)))
                (setf l_defaultPaymentGatewayNodeValue (DomNodeHelper.jm_getTextNodeValue_1 l_defaultPaymentGatewayNode))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "DefaultPaymentGatewayNodeValue: " l_defaultPaymentGatewayNodeValue) this "initDefault")))
                (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_defaultPaymentGatewayNodeValue))
                    (progn
                    (setf (JR.lexicalField this 'f_defaultName) l_defaultPaymentGatewayNodeValue))))
                    (setf l_index (JR.i32 (+ l_index 1)))))))))))

    
(unless (fboundp 'jm_getDefault_1) (cl-defgeneric jm_getDefault_1 (this p1)))
(cl-defmethod jm_getDefault_1 ((this PaymentTypeUtil) l_storeName)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getDefault")))
        (jm_initDefault_1 this l_storeName)
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_defaultName)))
            (progn
            (cl-return-from jreturn (jm_get_1 this (JR.lexicalField this 'f_defaultName)))))
        (JR.throw (JR.newException "Exception" (JR.concat "No Default: " (JR.lexicalField this 'f_defaultName)))))))

    
(unless (fboundp 'jm_isContain_1) (cl-defgeneric jm_isContain_1 (this p1)))
(cl-defmethod jm_isContain_1 ((this PaymentTypeUtil) l_paymentType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_paymentTypeVector) l_paymentType)))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this PaymentTypeUtil) l_a_PaymentTypeVector)
  (let (l_diff l_size l_paymentType l_i)
    (cl-block jreturn
        (setf l_diff (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_paymentTypeVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_paymentType (jm_get_1 (JR.lexicalField this 'f_paymentTypeVector) l_i))
            (if (not (jm_contains_1 l_a_PaymentTypeVector l_paymentType))
                (progn
                (jm_add_1 l_diff l_paymentType))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_diff))))


(JR.classPackage "PaymentTypeUtil" "org.allbinary.business.user.commerce.money.payment.types")

