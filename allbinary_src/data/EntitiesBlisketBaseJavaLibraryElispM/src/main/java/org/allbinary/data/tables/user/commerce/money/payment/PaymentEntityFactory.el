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

(defclass PaymentEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar PaymentEntityFactory.jcell_instance :jnone)
(defun PaymentEntityFactory.jstatic_instance ()
  (when (eq PaymentEntityFactory.jcell_instance :jnone) (setq PaymentEntityFactory.jcell_instance nil) (setq PaymentEntityFactory.jcell_instance (PaymentEntityFactory.jnew_0)))
  PaymentEntityFactory.jcell_instance)
(defun PaymentEntityFactory.jset_instance (value) (setq PaymentEntityFactory.jcell_instance value))
(gv-define-simple-setter PaymentEntityFactory.jstatic_instance PaymentEntityFactory.jset_instance)

    
(defun PaymentEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentEntityFactory.jstatic_instance)))))

    
(defun PaymentEntityFactory.jnew_0 ()
  (let ((this (make-instance 'PaymentEntityFactory)))
    (PaymentEntityFactory.jinit_0 this)
    this))

(defun PaymentEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getPaymentEntityInstance_0) (cl-defgeneric jm_getPaymentEntityInstance_0 (this)))
(cl-defmethod jm_getPaymentEntityInstance_0 ((this PaymentEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (PaymentEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PaymentEntityFactory" "org.allbinary.data.tables.user.commerce.money.payment")

