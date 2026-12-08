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

(defclass CreditCardTypeFactory (JObject)
  ((f_VISA :initform nil)
   (f_MASTERCARD :initform nil)
   (f_DISCOVER :initform nil)
   (f_AMERICANEXPRESS :initform nil)))

(defvar CreditCardTypeFactory.jcell_instance :jnone)
(defun CreditCardTypeFactory.jstatic_instance ()
  (when (eq CreditCardTypeFactory.jcell_instance :jnone) (setq CreditCardTypeFactory.jcell_instance nil) (setq CreditCardTypeFactory.jcell_instance (CreditCardTypeFactory.jnew_0)))
  CreditCardTypeFactory.jcell_instance)
(defun CreditCardTypeFactory.jset_instance (value) (setq CreditCardTypeFactory.jcell_instance value))
(gv-define-simple-setter CreditCardTypeFactory.jstatic_instance CreditCardTypeFactory.jset_instance)

(defun CreditCardTypeFactory.jnew_0 ()
  (let ((this (make-instance 'CreditCardTypeFactory)))
    (CreditCardTypeFactory.jinit_0 this)
    this))

(defun CreditCardTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_VISA) (CreditCardType.jnew_1 "Visa"))
    (setf (slot-value this 'f_MASTERCARD) (CreditCardType.jnew_1 "MasterCard"))
    (setf (slot-value this 'f_DISCOVER) (CreditCardType.jnew_1 "Discover"))
    (setf (slot-value this 'f_AMERICANEXPRESS) (CreditCardType.jnew_1 "AMX"))
  this)

    
(defun CreditCardTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CreditCardTypeFactory.jstatic_instance)))))


(JR.classPackage "CreditCardTypeFactory" "org.allbinary.business.user.commerce.money.payment.types")

