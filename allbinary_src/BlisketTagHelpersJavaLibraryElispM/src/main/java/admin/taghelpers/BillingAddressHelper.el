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

(defclass BillingAddressHelper (Table)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_request :initform nil)
   (f_userName :initform nil)
   (f_streetAddress :initform nil)
   (f_portion :initform nil)))

    
(defun BillingAddressHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'BillingAddressHelper)))
    (BillingAddressHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun BillingAddressHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "Table" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))
        (jm_getAddressForm_0 this)))
  this)

    
(unless (fboundp 'jm_getAddressForm_0) (cl-defgeneric jm_getAddressForm_0 (this)))
(cl-defmethod jm_getAddressForm_0 ((this BillingAddressHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (UserData.jstatic_USERNAME)))
        (if (null (JR.lexicalField this 'f_userName))
            (progn
            (setf (JR.lexicalField this 'f_userName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))))
        (setf (JR.lexicalField this 'f_streetAddress) (StreetAddress.jnew_1 (JR.lexicalField this 'f_request))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_drop_0 (BillingAddressesEntity.jnew_1 (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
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
(cl-defmethod jm_create_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_createTable_0 (BillingAddressesEntity.jnew_1 (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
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
(cl-defmethod jm_restore_0 ((this BillingAddressHelper))
  (let (l_success l_billingAddressesEntity l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_billingAddressesEntity (BillingAddressesEntity.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) l_billingAddressesEntity (JR.lexicalField this 'f_portion)))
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
(cl-defmethod jm_backup_0 ((this BillingAddressHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Backup Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (BillingAddressesEntity.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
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

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Added Billing Address")
            (jm_add_1 (jm_getInstance_1 (BillingAddressesEntityFactory.jm_getInstance_0) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))) (JR.lexicalField this 'f_streetAddress))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "add()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add Billing Address")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "add()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Updated Billing Address")
            (jm_update_1 (jm_getInstance_1 (BillingAddressesEntityFactory.jm_getInstance_0) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))) (JR.lexicalField this 'f_streetAddress))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Successfull update of a user Billing Address table" this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed update of a User Billing Address Table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setToShippingAddress_0) (cl-defgeneric jm_setToShippingAddress_0 (this)))
(cl-defmethod jm_setToShippingAddress_0 ((this BillingAddressHelper))
  (let (l_shippingAddressesEntityFactory l_streetAddress l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_shippingAddressesEntityFactory (ShippingAddressesEntityFactory.jm_getInstance_0))
            (setf l_streetAddress (jm_getDefault_0 (jm_getInstance_1 l_shippingAddressesEntityFactory (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)))))
            (if (not (null l_streetAddress))
                (progn
                (jm_add_1 (jm_getInstance_1 l_shippingAddressesEntityFactory (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))) l_streetAddress))
                (progn
                (cl-return-from jreturn "No Shipping Address")))
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to Set Billing address to Shipping Address")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setToShippingAddress()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Removed Billing Address")
            (jm_remove_1 (jm_getInstance_1 (BillingAddressesEntityFactory.jm_getInstance_0) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))) (jm_getId_0 (JR.lexicalField this 'f_streetAddress)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to remove Billing Address")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this BillingAddressHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Successfully Set Billing Address")
            (jm_setDefault_1 (jm_getInstance_1 (BillingAddressesEntityFactory.jm_getInstance_0) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession))) (jm_getId_0 (JR.lexicalField this 'f_streetAddress)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "set()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set billing Address")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "set()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "BillingAddressHelper" "Table")


(JR.classPackage "BillingAddressHelper" "admin.taghelpers")

