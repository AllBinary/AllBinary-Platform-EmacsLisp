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
;;;; package org.allbinary.data.tables.user.commerce.money.payment.transaction

(defclass TransactionResultEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote TransactionResultEntityInterface) (quote (BasicDataTableInterface )))

(defun TransactionResultEntityInterface.jnew_0 ()
  (let ((this (make-instance 'TransactionResultEntityInterface)))
    (TransactionResultEntityInterface.jinit_0 this)
    this))

(defun TransactionResultEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTransactionResultInterface_1) (cl-defgeneric jm_getTransactionResultInterface_1 (this p1)))
(cl-defmethod jm_getTransactionResultInterface_1 ((this TransactionResultEntityInterface) l_orderNumber)
  (JR.throw (JR.newException "AbstractMethodError" "getTransactionResultInterface")))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this TransactionResultEntityInterface) l_userName l_orderNumber)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))

    
(unless (fboundp 'jm_add_3) (cl-defgeneric jm_add_3 (this p1 p2 p3)))
(cl-defmethod jm_add_3 ((this TransactionResultEntityInterface) l_userName l_orderNumber l_resultInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))
(JR.inheritStatics "TransactionResultEntityInterface" "BasicDataTableInterface")


(JR.classPackage "TransactionResultEntityInterface" "org.allbinary.data.tables.user.commerce.money.payment.transaction")

