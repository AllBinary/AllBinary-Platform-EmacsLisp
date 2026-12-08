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

(defclass StoreFrontsRequestHelper (ModifyTable)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_pageContext :initform nil)
   (f_request :initform nil)
   (f_weblisketSession :initform nil)
   (f_storeName :initform nil)
   (f_modifyingStoreFrontInterface :initform nil)
   (f_portion :initform nil)))

    
(defun StoreFrontsRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'StoreFrontsRequestHelper)))
    (StoreFrontsRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun StoreFrontsRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.superInit "ModifyTable" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_portion) (Portion.jnew_1 l_hashMap))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this StoreFrontsRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) (jm_getStoreName_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_modifyingStoreFrontInterface) (StoreFront.jnew_1 (JR.lexicalField this 'f_request))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this StoreFrontsRequestHelper))
  (let (l_success l_hashMapData l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Updated Successfully")
            (setf l_hashMapData (jm_toHashMap_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
            (jm_update_1 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)) l_hashMapData)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "update()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to update storefronts table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "update()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_sendStoreCreatedEmails_0) (cl-defgeneric jm_sendStoreCreatedEmails_0 (this)))
(cl-defmethod jm_sendStoreCreatedEmails_0 ((this StoreFrontsRequestHelper))
  (let (l_storeManagerEmailSubject l_adminEmailSubject l_stringBuffer l_adminEmailTextBody l_adminBasicEmailInfo l_storeAdminBasicEmailInfo l_storeAdminEmailInfo l_adminEmailInfo l_adminUserEmailEventHandler l_storeAdminUserEmailEventHandler)
    (cl-block jreturn
        (setf l_storeManagerEmailSubject (JR.concat "Store Manager Nofification For Store: " (jm_getName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface))))
        (setf l_adminEmailSubject (JR.concat "Admin Notification For Store: " (jm_getName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "Store Created: ")
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
        (jm_append_1 l_stringBuffer (JR.unescape "\\n\\n"))
        (jm_append_1 l_stringBuffer (JR.unescape "Click here for the Admin Interface:\\n"))
        (jm_append_1 l_stringBuffer (jm_getCurrentHomeHostName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
        (jm_append_1 l_stringBuffer (JR.unescape "/admin/login.jsp\\n\\n"))
        (jm_append_1 l_stringBuffer (JR.unescape "Goto Your Store:\\n"))
        (jm_append_1 l_stringBuffer (jm_getCurrentHomeHostName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
        (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
        (jm_append_1 l_stringBuffer "/index.jsp")
        (jm_append_1 l_stringBuffer (JR.unescape "\\n\\n"))
        (jm_append_1 l_stringBuffer "UserName: ")
        (jm_append_1 l_stringBuffer (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf l_adminEmailTextBody (jm_toString_0 l_stringBuffer))
        (setf l_adminBasicEmailInfo (AdminEmailInfo.jnew_2 l_adminEmailSubject l_adminEmailTextBody))
        (setf l_storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 (JR.lexicalField this 'f_modifyingStoreFrontInterface) l_storeManagerEmailSubject l_adminEmailTextBody))
        (setf l_storeAdminEmailInfo (EmailInfo.jnew_1 l_storeAdminBasicEmailInfo))
        (setf l_adminEmailInfo (EmailInfo.jnew_1 l_adminBasicEmailInfo))
        (setf l_adminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_STORECREATED)))
        (setf l_storeAdminUserEmailEventHandler (jm_getInstance_3 (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) (UserEmailEventNameData.jstatic_STORECREATED) (JR.lexicalField this 'f_abeClientInformation) (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
        (jm_receiveEmailInfo_2 l_storeAdminUserEmailEventHandler (UserEmailEventNameData.jstatic_STORECREATED) l_storeAdminEmailInfo)
        (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler (UserEmailEventNameData.jstatic_STORECREATED) l_adminEmailInfo))))

    
(unless (fboundp 'jm_install_0) (cl-defgeneric jm_install_0 (this)))
(cl-defmethod jm_install_0 ((this StoreFrontsRequestHelper))
  (let (l_stringBuffer l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Intall StoreFront Successfully: ")
            (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getCurrent_0 (JR.lexicalField this 'f_portion))))
            (jm_append_1 l_stringBuffer " of ")
            (jm_appendint_1 l_stringBuffer (jm_intValue_0 (jm_getTotal_0 (JR.lexicalField this 'f_portion))))
            (setf l_success (jm_toString_0 l_stringBuffer))
            (jm_install_2 (JR.lexicalField this 'f_modifyingStoreFrontInterface) (jm_intValue_0 (jm_getCurrent_0 (JR.lexicalField this 'f_portion))) (jm_intValue_0 (jm_getTotal_0 (JR.lexicalField this 'f_portion))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "install()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to Install storefront")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "install()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_insert_0) (cl-defgeneric jm_insert_0 (this)))
(cl-defmethod jm_insert_0 ((this StoreFrontsRequestHelper))
  (let (l_success l_values l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Added Successfully")
            (setf l_values (jm_toVector_0 (JR.lexicalField this 'f_modifyingStoreFrontInterface)))
            (jm_insert_1 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)) l_values)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "insert()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to add storefront")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insert()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_delete_0) (cl-defgeneric jm_delete_0 (this)))
(cl-defmethod jm_delete_0 ((this StoreFrontsRequestHelper))
  (let (l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_success "Delete Successfully")
            (jm_delete_1 (jm_getStoreFrontsEntityInstance_0 (StoreFrontsEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_storeName))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "delete()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to delete storefronts table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "delete()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StoreFrontsRequestHelper" "ModifyTable")


(JR.classPackage "StoreFrontsRequestHelper" "admin.taghelpers")

