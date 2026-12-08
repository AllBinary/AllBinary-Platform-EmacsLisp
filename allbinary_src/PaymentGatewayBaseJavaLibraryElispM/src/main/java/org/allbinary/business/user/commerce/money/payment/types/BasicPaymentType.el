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

(defclass BasicPaymentType (JObject)
  ((f_name :initform nil)
   (f_value :initform nil)
   (f_paymentGatewayInterfaceFactoryInterface :initform nil)
   (f_paymentGatewayDomNodeFactoryInterface :initform nil)))

    
(defun BasicPaymentType.jnew_1 (l_paymentMethod)
  (let ((this (make-instance 'BasicPaymentType)))
    (BasicPaymentType.jinit_1 this l_paymentMethod)
    this))

(defun BasicPaymentType.jinit_1 (this l_paymentMethod)
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_init_1 this l_paymentMethod)))
  this)

    
(defun BasicPaymentType.jnew_3 (l_paymentMethod l_paymentGatewayInterfaceFactoryInterface l_paymentGatewayDomNodeFactoryInterface)
  (let ((this (make-instance 'BasicPaymentType)))
    (BasicPaymentType.jinit_3 this l_paymentMethod l_paymentGatewayInterfaceFactoryInterface l_paymentGatewayDomNodeFactoryInterface)
    this))

(defun BasicPaymentType.jinit_3 (this l_paymentMethod l_paymentGatewayInterfaceFactoryInterface l_paymentGatewayDomNodeFactoryInterface)
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_init_1 this l_paymentMethod)
        (setf (JR.lexicalField this 'f_paymentGatewayInterfaceFactoryInterface) l_paymentGatewayInterfaceFactoryInterface)
        (setf (JR.lexicalField this 'f_paymentGatewayDomNodeFactoryInterface) l_paymentGatewayDomNodeFactoryInterface)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BasicPaymentType) l_paymentMethod)
  (let (l_hashMap l_UNDERSCORE l_replace)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_UNDERSCORE "_")
        (jm_put_2 l_hashMap (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE) l_UNDERSCORE)
        (jm_put_2 l_hashMap (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP) l_UNDERSCORE)
        (jm_put_2 l_hashMap "-" l_UNDERSCORE)
        (setf l_replace (Replace.jnew_1 l_hashMap))
        (setf (JR.lexicalField this 'f_name) (jm_all_1 l_replace l_paymentMethod))
        (setf (JR.lexicalField this 'f_value) l_paymentMethod)
        (jm_add_1 (BasicPaymentTypeUtil.jm_getInstance_0) this))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_getPaymentGatewayInterfaceFactoryInterface_0) (cl-defgeneric jm_getPaymentGatewayInterfaceFactoryInterface_0 (this)))
(cl-defmethod jm_getPaymentGatewayInterfaceFactoryInterface_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_paymentGatewayInterfaceFactoryInterface))
            (progn
            (JR.throw (JR.newException "Exception" "PaymentGatewayInterfaceFactoryInterface is Null"))))
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentGatewayInterfaceFactoryInterface)))))

    
(unless (fboundp 'jm_getPaymentGatewayDomNodeFactoryInterface_0) (cl-defgeneric jm_getPaymentGatewayDomNodeFactoryInterface_0 (this)))
(cl-defmethod jm_getPaymentGatewayDomNodeFactoryInterface_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_paymentGatewayDomNodeFactoryInterface))
            (progn
            (JR.throw (JR.newException "Exception" "PaymentGatewayDomNodeFactoryInterface is Null"))))
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentGatewayDomNodeFactoryInterface)))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this BasicPaymentType))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (JR.lexicalField this 'f_name))
        (jm_add_1 l_vector (JR.lexicalField this 'f_value))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this BasicPaymentType))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (JR.toString (PaymentGatewayData.jstatic_NAME)) (JR.lexicalField this 'f_name))
        (jm_put_2 l_hashMap (JR.toString (PaymentGatewayData.jstatic_VALUE)) (JR.lexicalField this 'f_value))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicPaymentType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "BasicPaymentType" "org.allbinary.business.user.commerce.money.payment.types")

