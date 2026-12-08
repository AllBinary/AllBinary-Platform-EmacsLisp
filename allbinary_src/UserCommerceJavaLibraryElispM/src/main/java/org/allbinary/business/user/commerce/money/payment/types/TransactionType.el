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

(defclass TransactionType (JObject)
  ((f_name :initform nil)))

    
(defun TransactionType.jnew_1 (l_name)
  (let ((this (make-instance 'TransactionType)))
    (TransactionType.jinit_1 this l_name)
    this))

(defun TransactionType.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)))
  this)

    
(unless (fboundp 'jm_isEqual_1) (cl-defgeneric jm_isEqual_1 (this p1)))
(cl-defmethod jm_isEqual_1 ((this TransactionType) l_transactionType)
  (let ()
    (cl-block jreturn
        (if (= (JR.compareTo (jm_toString_0 this) (jm_toString_0 l_transactionType)) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TransactionType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "TransactionType" "org.allbinary.business.user.commerce.money.payment.types")

