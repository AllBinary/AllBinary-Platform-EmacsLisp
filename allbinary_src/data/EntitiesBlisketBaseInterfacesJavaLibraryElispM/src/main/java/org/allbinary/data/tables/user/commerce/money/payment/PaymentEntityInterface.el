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
;;;; package org.allbinary.data.tables.user.commerce.money.payment

(defclass PaymentEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote PaymentEntityInterface) (quote (BasicDataTableInterface )))

(defun PaymentEntityInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentEntityInterface)))
    (PaymentEntityInterface.jinit_0 this)
    this))

(defun PaymentEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLastId_1) (cl-defgeneric jm_getLastId_1 (this p1)))
(cl-defmethod jm_getLastId_1 ((this PaymentEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "getLastId")))

    
(unless (fboundp 'jm_setDefault_2) (cl-defgeneric jm_setDefault_2 (this p1 p2)))
(cl-defmethod jm_setDefault_2 ((this PaymentEntityInterface) l_userName l_index)
  (JR.throw (JR.newException "AbstractMethodError" "setDefault")))

    
(unless (fboundp 'jm_getDefault_1) (cl-defgeneric jm_getDefault_1 (this p1)))
(cl-defmethod jm_getDefault_1 ((this PaymentEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "getDefault")))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this PaymentEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_add_2) (cl-defgeneric jm_add_2 (this p1 p2)))
(cl-defmethod jm_add_2 ((this PaymentEntityInterface) l_userName l_paymentInterface)
  (JR.throw (JR.newException "AbstractMethodError" "add")))

    
(unless (fboundp 'jm_remove_2) (cl-defgeneric jm_remove_2 (this p1 p2)))
(cl-defmethod jm_remove_2 ((this PaymentEntityInterface) l_userName l_index)
  (JR.throw (JR.newException "AbstractMethodError" "remove")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this PaymentEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))
(JR.inheritStatics "PaymentEntityInterface" "BasicDataTableInterface")


(JR.classPackage "PaymentEntityInterface" "org.allbinary.data.tables.user.commerce.money.payment")

