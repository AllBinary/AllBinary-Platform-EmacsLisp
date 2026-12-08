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

(defclass TransactionResultEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransactionResultEntityFactory.jcell_instance :jnone)
(defun TransactionResultEntityFactory.jstatic_instance ()
  (when (eq TransactionResultEntityFactory.jcell_instance :jnone) (setq TransactionResultEntityFactory.jcell_instance nil) (setq TransactionResultEntityFactory.jcell_instance (TransactionResultEntityFactory.jnew_0)))
  TransactionResultEntityFactory.jcell_instance)
(defun TransactionResultEntityFactory.jset_instance (value) (setq TransactionResultEntityFactory.jcell_instance value))
(gv-define-simple-setter TransactionResultEntityFactory.jstatic_instance TransactionResultEntityFactory.jset_instance)

    
(defun TransactionResultEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransactionResultEntityFactory.jstatic_instance)))))

    
(defun TransactionResultEntityFactory.jnew_0 ()
  (let ((this (make-instance 'TransactionResultEntityFactory)))
    (TransactionResultEntityFactory.jinit_0 this)
    this))

(defun TransactionResultEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTransactionResultEntityInstance_0) (cl-defgeneric jm_getTransactionResultEntityInstance_0 (this)))
(cl-defmethod jm_getTransactionResultEntityInstance_0 ((this TransactionResultEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (TransactionResultEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransactionResultEntityFactory" "org.allbinary.data.tables.user.commerce.money.payment.transaction")

