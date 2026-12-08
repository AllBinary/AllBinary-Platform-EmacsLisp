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
;;;; package admin.tags

(defclass AuthenticationTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_command :initform nil)
   (f_userName :initform nil)
   (f_password :initform nil)
   (f_newPassword :initform nil)
   (f_roles :initform nil)
   (f_propertiesHashMap :initform nil)))

    
(defun AuthenticationTag.jnew_0 ()
  (let ((this (make-instance 'AuthenticationTag)))
    (AuthenticationTag.jinit_0 this)
    this))

(defun AuthenticationTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_stringUtil)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_userName) (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_password) (slot-value l_stringUtil 'f_EMPTY_STRING))))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this AuthenticationTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this AuthenticationTag) l_userName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_userName))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this AuthenticationTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_value))))

    
(unless (fboundp 'jm_setNewPassword_1) (cl-defgeneric jm_setNewPassword_1 (this p1)))
(cl-defmethod jm_setNewPassword_1 ((this AuthenticationTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newPassword) l_value))))

    
(unless (fboundp 'jm_setRoles_1) (cl-defgeneric jm_setRoles_1 (this p1)))
(cl-defmethod jm_setRoles_1 ((this AuthenticationTag) l_values)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_roles) l_values))))

    
(unless (fboundp 'jm_changePassword_0) (cl-defgeneric jm_changePassword_0 (this)))
(cl-defmethod jm_changePassword_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "changePassword" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "changePassword()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_newPassword_0) (cl-defgeneric jm_newPassword_0 (this)))
(cl-defmethod jm_newPassword_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_result)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "newPassword" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_result))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "newPassword()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_invalidateSession_0) (cl-defgeneric jm_invalidateSession_0 (this)))
(cl-defmethod jm_invalidateSession_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_resultInteger)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "invalidateSession" nil))
            (setf l_resultInteger (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_intValue_0 l_resultInteger))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidateSession()" l_e)))
            (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isSessionOld_0) (cl-defgeneric jm_isSessionOld_0 (this)))
(cl-defmethod jm_isSessionOld_0 ((this AuthenticationTag))
  (let (l_anyType l_helperClass l_method l_resultBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass "isSessionOld" nil))
            (setf l_resultBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_resultBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isSessionOld()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isRoleValid_0) (cl-defgeneric jm_isRoleValid_0 (this)))
(cl-defmethod jm_isRoleValid_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_methodParams l_method l_methodArgs l_resultBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationRequestHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_methodParams (vector (JR.className (JR.lexicalField this 'f_userName)) (JR.className (JR.lexicalField this 'f_password)) (JR.className (JR.lexicalField this 'f_roles))))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "isRoleValid" l_methodParams))
            (setf l_methodArgs (vector (JR.lexicalField this 'f_userName) (JR.lexicalField this 'f_password) (JR.lexicalField this 'f_roles)))
            (setf l_resultBoolean (jm_invoke_2 l_method l_anyType l_methodArgs))
            (cl-return-from jreturn (jm_booleanValue_0 l_resultBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isRoleValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validRole_0) (cl-defgeneric jm_validRole_0 (this)))
(cl-defmethod jm_validRole_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "validRole" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set valid role")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "validRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_invalidRole_0) (cl-defgeneric jm_invalidRole_0 (this)))
(cl-defmethod jm_invalidRole_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "invalidRole" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set role invalid")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isAuthenticationSessionValid_0) (cl-defgeneric jm_isAuthenticationSessionValid_0 (this)))
(cl-defmethod jm_isAuthenticationSessionValid_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_methodParams l_method l_methodArgs l_resultBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_methodParams (vector (JR.className (JR.lexicalField this 'f_roles))))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "isAuthenticationSessionValid" l_methodParams))
            (setf l_methodArgs (vector (JR.lexicalField this 'f_roles)))
            (setf l_resultBoolean (jm_invoke_2 l_method l_anyType l_methodArgs))
            (cl-return-from jreturn (jm_booleanValue_0 l_resultBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isAuthenticationSessionValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processIfNewLogin_0) (cl-defgeneric jm_processIfNewLogin_0 (this)))
(cl-defmethod jm_processIfNewLogin_0 ((this AuthenticationTag))
  (let (l_anyType l_helperClass l_methodParams l_method l_methodArgs l_resultBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_methodParams (vector (JR.className (JR.lexicalField this 'f_userName)) (JR.className (JR.lexicalField this 'f_password))))
            (setf l_method (jm_getMethod_2 l_helperClass "processIfNewLogin" l_methodParams))
            (setf l_methodArgs (vector (JR.lexicalField this 'f_userName) (JR.lexicalField this 'f_password)))
            (setf l_resultBoolean (jm_invoke_2 l_method l_anyType l_methodArgs))
            (cl-return-from jreturn (jm_booleanValue_0 l_resultBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processIfNewLogin()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processInvalidation_0) (cl-defgeneric jm_processInvalidation_0 (this)))
(cl-defmethod jm_processInvalidation_0 ((this AuthenticationTag))
  (let (l_anyType l_addressHelperClass l_method l_resultBoolean)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) (JR.lexicalField this 'f_propertiesHashMap) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "processInvalidation" nil))
            (setf l_resultBoolean (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn (jm_booleanValue_0 l_resultBoolean))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isSetToInvalidate()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this AuthenticationTag))
  (let (l_stringUtil l_request l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (setf l_request (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer " Request URI: ")
                (jm_append_1 l_stringBuffer (jm_getRequestURI_0 l_request))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (not (null (JR.lexicalField this 'f_command)))
                (progn
                (setf (JR.lexicalField this 'f_propertiesHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_NEWPASSWORD)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New Password" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (if (not (jm_newPassword_0 this))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "New Password Request Failed.<p/>")
                        (cl-return-from jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "New Password Was Sent.<p/>")
                        (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_CHANGEPASSWORD)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Change Password" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (if (not (jm_changePassword_0 this))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Password Change Attempt Failed.<p/>")
                        (cl-return-from jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Password Changed Successfully.<p/>")
                        (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (WeblisketSessionData.jstatic_INVALIDATESESSION)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "INVALIDATESESSION" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (cl-return-from jreturn (jm_invalidateSession_0 this)))
                    (progn
                    (if (jm_isSessionOld_0 this)
                        (progn
                        (if (jm_processInvalidation_0 this)
                            (progn
                            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing Invalidation" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Please login again.<p>")
                            (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (progn
                                (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))
                                (progn
                                (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))
                            (progn
                            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Preparing session for invalidation" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                            (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (progn
                                (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))
                                (progn
                                (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))))
                    (if (and (and (and (or (null (JR.lexicalField this 'f_userName)) (= (JR.compareTo (JR.lexicalField this 'f_userName) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0)) (or (null (JR.lexicalField this 'f_password)) (= (JR.compareTo (JR.lexicalField this 'f_password) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))) (not (null (JR.lexicalField this 'f_roles)))) (jm_isAuthenticationSessionValid_0 this))
                        (progn
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Authenticated session is valid" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                        (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                            (progn
                            (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))
                            (progn
                            (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY))))))
                    (if (and (and (not (null (JR.lexicalField this 'f_userName))) (not (null (JR.lexicalField this 'f_password)))) (jm_processIfNewLogin_0 this))
                        (progn
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Processing new login." this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                        (if (jm_isRoleValid_0 this)
                            (progn
                            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role is valid - Processing new login" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_validRole_0 this))
                            (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (progn
                                (cl-return-from jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                                (progn
                                (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))))
                            (progn
                            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                                (progn
                                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role is not valid - Processing new login" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (jm_invalidRole_0 this))
                            (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                                (progn
                                (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))
                                (progn
                                (cl-return-from jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))))))
                        (progn
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                            (progn
                            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Invalid Login" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                        (if (and (and (and (not (null (JR.lexicalField this 'f_userName))) (/= (JR.compareTo (JR.lexicalField this 'f_userName) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0)) (not (null (JR.lexicalField this 'f_password)))) (/= (JR.compareTo (JR.lexicalField this 'f_password) (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Sorry your username and/or password is invalid.<p/>")))))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Major authentication error - userName: ") (JR.lexicalField this 'f_userName)) " Password: ") (JR.lexicalField this 'f_password)) " Command: ") (JR.lexicalField this 'f_command))) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                        (progn
                        (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))
                        (progn
                        (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))))))))))
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AuthenticationTag" "CustomTagSupport")


(JR.classPackage "AuthenticationTag" "admin.tags")

