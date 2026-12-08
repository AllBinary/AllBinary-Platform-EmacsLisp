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

(defclass PaymentGatewayHelper (BasicTable)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_httpServletRequest :initform nil)
   (f_portion :initform nil)))

    
(defun PaymentGatewayHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'PaymentGatewayHelper)))
    (PaymentGatewayHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun PaymentGatewayHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "BasicTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
            (setf (JR.lexicalField this 'f_httpServletRequest) (jm_getRequest_0 l_pageContext))
            (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PAYMENTERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this PaymentGatewayHelper))
  (let (l_paymentGatewayInterface l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayInterface (jm_getInstance_1 (PaymentGatewayInterfaceFactory.jnew_0) (JR.lexicalField this 'f_httpServletRequest)))
            (jm_setStoreName_1 l_paymentGatewayInterface (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession)))
            (jm_add_1 (PaymentGatewayEntityFactory.jm_getInstance_0) l_paymentGatewayInterface)
            (setf l_success "Successfully Added New Payment Gateway")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn (JR.concat l_success "<br/>"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "add()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br>") "Exception: ") (JR.str l_e)) "<br>")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this PaymentGatewayHelper))
  (let (l_paymentGatewayInterface l_stringBuffer l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayInterface (jm_getInstance_1 (PaymentGatewayInterfaceFactory.jnew_0) (JR.lexicalField this 'f_httpServletRequest)))
            (jm_setStoreName_1 l_paymentGatewayInterface (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Gateway Name: ")
                (jm_append_1 l_stringBuffer (jm_getName_0 l_paymentGatewayInterface))
                (jm_append_1 l_stringBuffer " HashMap=")
                (jm_append_1 l_stringBuffer (JR.toString (jm_toHashMap_1 l_paymentGatewayInterface t)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "update()")))
            (jm_update_1 (PaymentGatewayEntityFactory.jm_getInstance_0) l_paymentGatewayInterface)
            (setf l_success "Successfully Updated Payment Gateway information")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn (JR.concat l_success "<br/>"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update payment gateway information")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br/>") "Exception: ") (JR.str l_e)) "<br/>")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this PaymentGatewayHelper))
  (let (l_paymentGatewayInterface l_storeName l_gatewayName l_stringBuffer l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_paymentGatewayInterface (jm_getInstance_1 (PaymentGatewayInterfaceFactory.jnew_0) (JR.lexicalField this 'f_httpServletRequest)))
            (jm_setStoreName_1 l_paymentGatewayInterface (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_storeName (jm_getStoreName_0 l_paymentGatewayInterface))
            (setf l_gatewayName (jm_getName_0 l_paymentGatewayInterface))
            (jm_remove_2 (PaymentGatewayEntityFactory.jm_getInstance_0) l_storeName (jm_get_1 (BasicPaymentTypeUtil.jm_getInstance_0) l_gatewayName))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Successfully Removed payment gateway where store name=")
            (jm_append_1 l_stringBuffer l_storeName)
            (jm_append_1 l_stringBuffer " and gateway name=")
            (jm_append_1 l_stringBuffer l_gatewayName)
            (setf l_success (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn (JR.concat l_success "<br/>"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to remove payment gateway from table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "remove()" l_e)))
            (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat l_error "<br/>") "Exception: ") (JR.str l_e)) "<br>")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this PaymentGatewayHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_dropTable_0 (PaymentGatewayEntityFactory.jm_getInstance_0)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop payment transaction result table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this PaymentGatewayHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_createTable_0 (PaymentGatewayEntityFactory.jm_getInstance_0)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "create()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create payment transaction result table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this PaymentGatewayHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (PaymentGatewayEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_portion)))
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
(cl-defmethod jm_backup_0 ((this PaymentGatewayHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (PaymentGatewayEntityFactory.jm_getInstance_0)))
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
(JR.inheritStatics "PaymentGatewayHelper" "BasicTable")


(JR.classPackage "PaymentGatewayHelper" "admin.taghelpers")

