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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway

(defclass PaymentGatewayView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_paymentGatewayInterface :initform nil)))

(JR.registerInterfaces (quote PaymentGatewayView) (quote (DomNodeInterface )))

    
(defun PaymentGatewayView.jnew_1 (l_paymentGatewayInterface)
  (let ((this (make-instance 'PaymentGatewayView)))
    (PaymentGatewayView.jinit_1 this l_paymentGatewayInterface)
    this))

(defun PaymentGatewayView.jinit_1 (this l_paymentGatewayInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paymentGatewayInterface) l_paymentGatewayInterface)))
  this)

    
(unless (fboundp 'jm_getPaymentGatewayInterface_0) (cl-defgeneric jm_getPaymentGatewayInterface_0 (this)))
(cl-defmethod jm_getPaymentGatewayInterface_0 ((this PaymentGatewayView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentGatewayInterface)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this PaymentGatewayView))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this PaymentGatewayView) l_document)
  (let (l_hashMap l_paymentGatewayNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toXmlNode")))
            (setf l_hashMap (jm_toHashMap_0 (PaymentGatewayMapping.jnew_1 (JR.lexicalField this 'f_paymentGatewayInterface))))
            (jm_putAll_1 l_hashMap (jm_toHashMap_0 this))
            (setf l_paymentGatewayNode (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (JR.toString (PaymentGatewayData.jstatic_NAME)) l_hashMap))
            (cl-return-from jreturn l_paymentGatewayNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "PaymentGatewayView" "DomNodeInterface")


(JR.classPackage "PaymentGatewayView" "org.allbinary.business.user.commerce.money.payment.gateway")

