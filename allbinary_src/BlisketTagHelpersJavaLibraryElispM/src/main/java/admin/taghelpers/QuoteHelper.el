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

(defclass QuoteHelper (BasicTable)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_portion :initform nil)))

    
(defun QuoteHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'QuoteHelper)))
    (QuoteHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun QuoteHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "BasicTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
  (let (l_storeName)
    (cl-block jreturn
        (setf l_storeName (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (if (not (null l_storeName))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName)))
            (progn
            (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFront.jnew_0))))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_emailUser_1) (cl-defgeneric jm_emailUser_1 (this p1)))
(cl-defmethod jm_emailUser_1 ((this QuoteHelper) l_quoteRequest)
  (let (l_user l_userEmailSubject l_stringBuffer l_userEmailTextBody l_basicEmailInfo l_emailInfo l_userEmailEventHandler)
    (cl-block jreturn
        (setf l_user (jm_getUser_1 (UserEntityFactory.jm_getInstance_0) (jm_getUserName_0 l_quoteRequest)))
        (setf l_userEmailSubject "Quote Request Receipt")
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "This is just a verification email. ")
        (jm_append_1 l_stringBuffer "We usually respond to quote request within 24 hours.")
        (jm_append_1 l_stringBuffer (JR.unescape "\\n\\nThank You For Your Business."))
        (setf l_userEmailTextBody (jm_toString_0 l_stringBuffer))
        (setf l_basicEmailInfo (StoreEmailInfo.jnew_3 (JR.lexicalField this 'f_storeFrontInterface) l_userEmailSubject l_userEmailTextBody))
        (setf l_emailInfo (EmailInfo.jnew_1 l_basicEmailInfo))
        (setf l_userEmailEventHandler (jm_getInstance_3 (UserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_QUOTEREQUEST) l_user))
        (jm_receiveEmailInfo_2 l_userEmailEventHandler (UserEmailEventNameData.jstatic_QUOTEREQUEST) l_emailInfo))))

    
(unless (fboundp 'jm_emailAdmins_1) (cl-defgeneric jm_emailAdmins_1 (this p1)))
(cl-defmethod jm_emailAdmins_1 ((this QuoteHelper) l_quoteRequest)
  (let (l_adminEmailSubject l_stringBuffer l_adminEmailTextBody l_basicEmailInfo l_emailInfo l_storeAdminUserEmailEventHandler l_adminUserEmailEventHandler)
    (cl-block jreturn
        (setf l_adminEmailSubject "Quote Request")
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nUserName: "))
        (jm_append_1 l_stringBuffer (jm_getUserName_0 l_quoteRequest))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nProject Info: \\n"))
        (jm_append_1 l_stringBuffer (jm_getProjectInfo_0 l_quoteRequest))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nUser Comments: \\n"))
        (jm_append_1 l_stringBuffer (jm_getUserComments_0 l_quoteRequest))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nBudget: \\n"))
        (jm_append_1 l_stringBuffer (jm_getBudget_0 l_quoteRequest))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nTime Frame: \\n"))
        (jm_append_1 l_stringBuffer (jm_getTimeFrame_0 l_quoteRequest))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nComments: \\n"))
        (jm_append_1 l_stringBuffer (jm_getComments_0 l_quoteRequest))
        (setf l_adminEmailTextBody (jm_toString_0 l_stringBuffer))
        (setf l_basicEmailInfo (StoreEmailInfo.jnew_3 (JR.lexicalField this 'f_storeFrontInterface) l_adminEmailSubject l_adminEmailTextBody))
        (setf l_emailInfo (EmailInfo.jnew_1 l_basicEmailInfo))
        (setf l_storeAdminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_QUOTEREQUEST)))
        (setf l_adminUserEmailEventHandler (jm_getInstance_3 (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) (UserEmailEventNameData.jstatic_QUOTEREQUEST) (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_storeFrontInterface)))
        (jm_receiveEmailInfo_2 l_storeAdminUserEmailEventHandler (UserEmailEventNameData.jstatic_QUOTEREQUEST) l_emailInfo)
        (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler (UserEmailEventNameData.jstatic_QUOTEREQUEST) l_emailInfo))))

    
(unless (fboundp 'jm_email_0) (cl-defgeneric jm_email_0 (this)))
(cl-defmethod jm_email_0 ((this QuoteHelper))
  (let (l_quoteRequestEntity l_userName l_vector l_id l_size l_nextId l_index l_quoteRequest)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_quoteRequestEntity (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0)))
            (setf l_userName (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_vector (jm_getIds_1 l_quoteRequestEntity l_userName))
            (setf l_id 0)
            (setf l_size (jm_size_0 l_vector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextId (jm_intValue_0 (jm_get_1 l_vector l_index)))
                (if (< l_id l_nextId)
                    (progn
                    (setf l_id l_nextId))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_quoteRequest (jm_get_2 l_quoteRequestEntity l_userName l_id))
            (if (not (null l_quoteRequest))
                (progn
                (jm_emailUser_1 this l_quoteRequest)
                (jm_emailAdmins_1 this l_quoteRequest)
                (cl-return-from jreturn "Thank You For Your Business.<p/>"))
                (progn
                (JR.throw (JR.newException "Exception" "No Quote Request"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "email" l_e)))
            (cl-return-from jreturn "Thank You For Your Business.<p>"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this QuoteHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_dropTable_0 (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP))))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to drop QuoteRequest table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_DROP) l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_create_0) (cl-defgeneric jm_create_0 (this)))
(cl-defmethod jm_create_0 ((this QuoteHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success (jm_createTable_0 (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "create()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to create new QuoteRequest table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "create()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_restore_0) (cl-defgeneric jm_restore_0 (this)))
(cl-defmethod jm_restore_0 ((this QuoteHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_restoreTable_2 (AbSqlTableUtil.jm_getInstance_0) (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_portion)))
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
(cl-defmethod jm_backup_0 ((this QuoteHelper))
  (let (l_success l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Restore Successful")
            (setf l_result (jm_backupTable_1 (AbSqlTableUtil.jm_getInstance_0) (jm_getQuoteRequestEntityInstance_0 (QuoteRequestEntityFactory.jm_getInstance_0))))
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
(JR.inheritStatics "QuoteHelper" "BasicTable")


(JR.classPackage "QuoteHelper" "admin.taghelpers")

