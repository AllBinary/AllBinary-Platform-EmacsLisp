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

(defclass UserHelper (Table)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)
   (f_path :initform nil)
   (f_portion :initform nil)))

    
(defun UserHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'UserHelper)))
    (UserHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun UserHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "Table" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hashMap) l_hashMap)
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_path) (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)))
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this UserHelper))
  (let (l_requestHashMap l_userName l_stringBuffer l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_requestHashMap (jm_toHashMap_0 (RequestParams.jnew_1 (JR.lexicalField this 'f_request))))
            (setf l_userName (UserName.jnew_1 l_requestHashMap))
            (jm_deleteWhere_2 (UserEntityFactory.jm_getInstance_0) (UserData.jstatic_USERNAME) (jm_get_0 l_userName))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Successfully Removed the user with ")
            (jm_append_1 l_stringBuffer (UserData.jstatic_USERNAME))
            (jm_append_1 l_stringBuffer "=")
            (jm_append_1 l_stringBuffer (jm_get_0 l_userName))
            (jm_append_1 l_stringBuffer " from to the user table")
            (setf l_success (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat (JR.concat "Failed to remove user with " (UserData.jstatic_USERNAME)) " from User table"))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this UserHelper))
  (let (l_userInterface l_enable l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_userInterface (NewUserFactory.jm_getInstance_2 (JR.lexicalField this 'f_request) (JR.lexicalField this 'f_hashMap)))
            (setf l_enable (jm_get_1 (JR.lexicalField this 'f_hashMap) (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))
            (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_enable))
                (progn
                (jm_setEnable_1 l_userInterface l_enable)))
            (setf l_values (jm_toVector_0 l_userInterface))
            (jm_insert_1 (UserEntityFactory.jm_getInstance_0) l_values)
            (setf l_success "New User Successfully added to the Users Table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "add()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add User")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "add()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this UserHelper))
  (let (l_user l_values l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_user (NewUserFactory.jm_getInstance_2 (JR.lexicalField this 'f_request) (JR.lexicalField this 'f_hashMap)))
            (setf l_values (jm_toHashMap_0 l_user))
            (jm_update_2 (UserEntityFactory.jm_getInstance_0) (jm_getUserName_0 l_user) l_values)
            (setf l_success "New User Successfully added to the Users Table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add User")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this UserHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_dropTable_0 (UserEntityFactory.jm_getInstance_0)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop user table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this UserHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_createTable_0 (UserEntityFactory.jm_getInstance_0)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "create()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create user table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this UserHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (UserEntityFactory.jm_getInstance_0) (JR.lexicalField this 'f_portion)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "restore()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to restore backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "restore()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_backup_0) (cl-defgeneric jm_backup_0 (this)))
(cl-defmethod jm_backup_0 ((this UserHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (UserEntityFactory.jm_getInstance_0)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "backup()")))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to make backup")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "backup()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "UserHelper" "Table")


(JR.classPackage "UserHelper" "admin.taghelpers")

