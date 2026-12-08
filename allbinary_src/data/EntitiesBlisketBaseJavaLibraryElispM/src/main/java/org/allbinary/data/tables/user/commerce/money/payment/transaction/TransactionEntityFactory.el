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

(defclass TransactionEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransactionEntityFactory.jcell_instance :jnone)
(defun TransactionEntityFactory.jstatic_instance ()
  (when (eq TransactionEntityFactory.jcell_instance :jnone) (setq TransactionEntityFactory.jcell_instance nil) (setq TransactionEntityFactory.jcell_instance (TransactionEntityFactory.jnew_0)))
  TransactionEntityFactory.jcell_instance)
(defun TransactionEntityFactory.jset_instance (value) (setq TransactionEntityFactory.jcell_instance value))
(gv-define-simple-setter TransactionEntityFactory.jstatic_instance TransactionEntityFactory.jset_instance)

    
(defun TransactionEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransactionEntityFactory.jstatic_instance)))))

    
(defun TransactionEntityFactory.jnew_0 ()
  (let ((this (make-instance 'TransactionEntityFactory)))
    (TransactionEntityFactory.jinit_0 this)
    this))

(defun TransactionEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTransactionEntityInstance_0) (cl-defgeneric jm_getTransactionEntityInstance_0 (this)))
(cl-defmethod jm_getTransactionEntityInstance_0 ((this TransactionEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (TransactionEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransactionEntityFactory" "org.allbinary.data.tables.user.commerce.money.payment.transaction")

