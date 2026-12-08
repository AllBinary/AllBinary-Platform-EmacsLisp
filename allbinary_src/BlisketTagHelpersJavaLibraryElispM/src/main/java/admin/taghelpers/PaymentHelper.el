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
;;;; package admin.taghelpers

(defclass PaymentHelper (Table)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_request :initform nil)
   (f_value :initform nil)
   (f_portion :initform nil)))

    
(defun PaymentHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'PaymentHelper)))
    (PaymentHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun PaymentHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "Table" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this PaymentHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) (jm_getParameter_1 (JR.lexicalField this 'f_request) "VALUE")))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this PaymentHelper))
  (let (l_success l_paymentEntity l_paymentInterface l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Added Payment")
            (setf l_paymentEntity (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)))
            (setf l_paymentInterface (PaymentFactory.jm_getInstance_1 (JR.lexicalField this 'f_request)))
            (jm_add_2 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) l_paymentInterface)
            (jm_setDefault_2 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) (jm_getLastId_1 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "addPayment()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add Payment")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "addPayment()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_select_0) (cl-defgeneric jm_select_0 (this)))
(cl-defmethod jm_select_0 ((this PaymentHelper))
  (let (l_success l_paymentEntity l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Selected Payment")
            (setf l_paymentEntity (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)))
            (jm_setDefault_2 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) (JR.lexicalField this 'f_value))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "selectPayment()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to select Payment")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "selectPayment()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this PaymentHelper))
  (let (l_success l_paymentEntity l_paymentInterface l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Removed Payment")
            (setf l_paymentEntity (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)))
            (jm_remove_2 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) (JR.lexicalField this 'f_value))
            (setf l_paymentInterface (jm_getDefault_1 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (null l_paymentInterface)
                (progn
                (jm_setDefault_2 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)) (jm_getLastId_1 l_paymentEntity (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "removePayment()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to remove Payment")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "removePayment()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this PaymentHelper))
  (let (l_paymentEntity l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentEntity (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)))
            (setf l_success (jm_dropTable_0 l_paymentEntity))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop Admin table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this PaymentHelper))
  (let (l_paymentEntity l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentEntity (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)))
            (setf l_success (jm_createTable_0 l_paymentEntity))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "create()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create user table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this PaymentHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_portion)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "restore()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to restore backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "restore()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this PaymentHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Backup Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (jm_getPaymentEntityInstance_0 (PaymentEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "backup()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to make backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this PaymentHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED)))))
(JR.inheritStatics "PaymentHelper" "Table")


(JR.classPackage "PaymentHelper" "admin.taghelpers")

