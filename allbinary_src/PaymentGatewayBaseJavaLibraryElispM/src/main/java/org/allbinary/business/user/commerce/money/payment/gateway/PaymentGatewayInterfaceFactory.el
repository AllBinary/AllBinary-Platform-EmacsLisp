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

(defclass PaymentGatewayInterfaceFactory (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote PaymentGatewayInterfaceFactory) (quote (PaymentGatewayInterfaceFactoryInterface )))

    
(defun PaymentGatewayInterfaceFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayInterfaceFactory)))
    (PaymentGatewayInterfaceFactory.jinit_0 this)
    this))

(defun PaymentGatewayInterfaceFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_1 ((this PaymentGatewayInterfaceFactory) l_httpServletRequest)
  (JR.overload (list
    (list (lambda ( l_httpServletRequest) 
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Getting" this (slot-value l_commonStrings 'f_GET_INSTANCE))))
            (cl-return-from jreturn (jm_getInstance_1 this (jm_toHashMap_0 (RequestParams.jnew_1 l_httpServletRequest))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getInstance(HttpServletRequest)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:HttpServletRequest"))
    (list (lambda ( l_paymentType) 
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (JR.toString (PaymentGatewayData.jstatic_NAME)) (jm_getName_0 l_paymentType))
        (cl-return-from jreturn (jm_getInstance_1 this l_hashMap))))) (list "L:BasicPaymentType"))
    (list (lambda ( l_hashMap) 
  (let (l_commonStrings l_gatewayName l_paymentType l_paymentGatewayInterfaceFactoryInterface)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_gatewayName (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_NAME))))
            (setf l_paymentType (jm_get_1 (BasicPaymentTypeUtil.jm_getInstance_0) l_gatewayName))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENT))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Getting PaymentGatewayInterface for PaymentType: " (jm_getName_0 l_paymentType)) " with: ") (JR.str l_hashMap)) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
            (setf l_paymentGatewayInterfaceFactoryInterface (jm_getPaymentGatewayInterfaceFactoryInterface_0 l_paymentType))
            (cl-return-from jreturn (jm_getInstance_1 l_paymentGatewayInterfaceFactoryInterface l_hashMap))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:HashMap"))) l_httpServletRequest))

    
    (JR.inheritStatics "PaymentGatewayInterfaceFactory" "PaymentGatewayInterfaceFactoryInterface")


(JR.classPackage "PaymentGatewayInterfaceFactory" "org.allbinary.business.user.commerce.money.payment.gateway")

