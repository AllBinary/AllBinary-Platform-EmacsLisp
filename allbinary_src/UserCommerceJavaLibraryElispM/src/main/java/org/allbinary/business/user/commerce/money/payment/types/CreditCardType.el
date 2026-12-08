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

(defclass CreditCardType (JObject)
  ((f_name :initform nil)))

(defvar CreditCardType.jcell_MAXLEN :jnone)
(defun CreditCardType.jstatic_MAXLEN ()
  (when (eq CreditCardType.jcell_MAXLEN :jnone) (setq CreditCardType.jcell_MAXLEN 0) (setq CreditCardType.jcell_MAXLEN 19))
  CreditCardType.jcell_MAXLEN)
(defun CreditCardType.jset_MAXLEN (value) (setq CreditCardType.jcell_MAXLEN value))
(gv-define-simple-setter CreditCardType.jstatic_MAXLEN CreditCardType.jset_MAXLEN)

    
(defun CreditCardType.jnew_1 (l_cardType)
  (let ((this (make-instance 'CreditCardType)))
    (CreditCardType.jinit_1 this l_cardType)
    this))

(defun CreditCardType.jinit_1 (this l_cardType)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_cardType)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CreditCardType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "CreditCardType" "org.allbinary.business.user.commerce.money.payment.types")

