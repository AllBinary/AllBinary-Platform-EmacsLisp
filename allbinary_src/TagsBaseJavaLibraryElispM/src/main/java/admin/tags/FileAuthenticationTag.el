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

(defclass FileAuthenticationTag (CustomTagSupport)
  ((f_logUtil :initform nil)
   (f_attemptsInteger :initform nil)
   (f_weblisketSession :initform nil)
   (f_request :initform nil)
   (f_command :initform nil)
   (f_userName :initform nil)
   (f_password :initform nil)
   (f_newPassword :initform nil)
   (f_authenticated :initform nil)
   (f_sessionUserName :initform nil)
   (f_role :initform nil)
   (f_timeout :initform nil)
   (f_roles :initform nil)))

    
(defun FileAuthenticationTag.jnew_0 ()
  (let ((this (make-instance 'FileAuthenticationTag)))
    (FileAuthenticationTag.jinit_0 this)
    this))

(defun FileAuthenticationTag.jinit_0 (this)
  (JR.superInit "CustomTagSupport" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setCommand_1) (cl-defgeneric jm_setCommand_1 (this p1)))
(cl-defmethod jm_setCommand_1 ((this FileAuthenticationTag) l_command)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_command) l_command))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this FileAuthenticationTag) l_userName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_userName))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this FileAuthenticationTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_value))))

    
(unless (fboundp 'jm_setNewPassword_1) (cl-defgeneric jm_setNewPassword_1 (this p1)))
(cl-defmethod jm_setNewPassword_1 ((this FileAuthenticationTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newPassword) l_value))))

    
(unless (fboundp 'jm_setRoles_1) (cl-defgeneric jm_setRoles_1 (this p1)))
(cl-defmethod jm_setRoles_1 ((this FileAuthenticationTag) l_values)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_roles) l_values))))

    
(unless (fboundp 'jm_makeSessionValid_2) (cl-defgeneric jm_makeSessionValid_2 (this p1 p2)))
(cl-defmethod jm_makeSessionValid_2 ((this FileAuthenticationTag) l_storedRole l_userName)
  (let ()
    (cl-block jreturn
        (jm_setAuthenticated_0 (JR.lexicalField this 'f_weblisketSession))
        (jm_setRole_1 (JR.lexicalField this 'f_weblisketSession) l_storedRole)
        (jm_setUserName_1 (JR.lexicalField this 'f_weblisketSession) l_userName)
        (jm_removeAttribute_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))
        (jm_removeAttribute_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))))

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this FileAuthenticationTag))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_authenticated) (jm_getAuthentication_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_sessionUserName) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_role) (jm_getRole_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_attemptsInteger) (jm_getAttempts_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_timeout) (jm_getTimeout_0 (JR.lexicalField this 'f_weblisketSession))))))

    
(unless (fboundp 'jm_nextAttempt_0) (cl-defgeneric jm_nextAttempt_0 (this)))
(cl-defmethod jm_nextAttempt_0 ((this FileAuthenticationTag))
  (let ()
    (cl-block jreturn
        (if (and (not (null (JR.lexicalField this 'f_attemptsInteger))) (> (jm_intValue_0 (JR.lexicalField this 'f_attemptsInteger)) 0))
            (progn
            (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) (JR.i32 (+ (jm_intValue_0 (JR.lexicalField this 'f_attemptsInteger)) 1))))
            (progn
            (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) 1))))))

    
(unless (fboundp 'jm_changePassword_0) (cl-defgeneric jm_changePassword_0 (this)))
(cl-defmethod jm_changePassword_0 ((this FileAuthenticationTag))
  (let (l_userName l_password l_newPassword l_newReenteredPassword l_installerInfo)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_userName (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (setf l_password (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))
            (setf l_newPassword (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD)))
            (setf l_newReenteredPassword (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD)))
            (if (/= (JR.compareTo l_newPassword l_newReenteredPassword) 0)
                (progn
                (cl-return-from jreturn nil)))
            (setf l_installerInfo (InstallerInfo.jnew_0))
            (if (jm_isValid_2 l_installerInfo l_userName l_password)
                (progn
                (jm_setPassword_1 l_installerInfo l_newPassword)
                (jm_write_0 l_installerInfo)
                (jm_setUserName_1 (JR.lexicalField this 'f_weblisketSession) l_userName)
                (jm_setPassword_1 (JR.lexicalField this 'f_weblisketSession) l_newPassword)
                (cl-return-from jreturn t)))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidateSession()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_invalidateSession_0) (cl-defgeneric jm_invalidateSession_0 (this)))
(cl-defmethod jm_invalidateSession_0 ((this FileAuthenticationTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_clear_0 (JR.lexicalField this 'f_weblisketSession))
            (cl-return-from jreturn (jm_intValue_0 (TagSupport.jstatic_EVAL_BODY_INCLUDE)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidateSession()" l_e)))
            (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isSessionOld_0) (cl-defgeneric jm_isSessionOld_0 (this)))
(cl-defmethod jm_isSessionOld_0 ((this FileAuthenticationTag))
  (let (l_timeCreated l_sessionTimout l_calendar l_timeFirst l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_role)))
                (progn
                (setf l_timeCreated (jm_getCreationTime_0 (JR.lexicalField this 'f_weblisketSession)))
                (setf l_sessionTimout (jm_getSessionTimeout_0 (JR.lexicalField this 'f_role)))
                (setf l_calendar (Calendar.jm_getInstance_0))
                (setf l_timeFirst (JR.i64 (- (jm_getTimeInMillis_0 l_calendar) l_sessionTimout)))
                (if (> l_timeFirst l_timeCreated)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Session Is Old - Timeout: ")
                        (jm_appendlong_1 l_stringBuffer l_sessionTimout)
                        (jm_append_1 l_stringBuffer " Eval: ")
                        (jm_appendlong_1 l_stringBuffer l_timeFirst)
                        (jm_append_1 l_stringBuffer " > ")
                        (jm_appendlong_1 l_stringBuffer l_timeCreated)
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isSessionOld()")))
                    (cl-return-from jreturn (jm_booleanValue_0 t)))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role Is Not In Session" this "isSessionOld()")))))
            (cl-return-from jreturn (jm_booleanValue_0 (jm_isRarelyUsedSession_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isSessionOld()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isRarelyUsedSession_0) (cl-defgeneric jm_isRarelyUsedSession_0 (this)))
(cl-defmethod jm_isRarelyUsedSession_0 ((this FileAuthenticationTag))
  (let (l_timeCreated l_lastAccess l_timePassed l_calendar l_timeFirst l_stringBuffer)
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_role)))
            (progn
            (setf l_timeCreated (jm_getCreationTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_lastAccess (jm_getLastAccessedTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_timePassed (jm_getSessionInactivityTimeout_0 (JR.lexicalField this 'f_role)))
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_timeFirst (JR.i64 (- (jm_getTimeInMillis_0 l_calendar) l_lastAccess)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Session Is Rarely Used - Timeout: ")
                (jm_appendlong_1 l_stringBuffer l_lastAccess)
                (jm_append_1 l_stringBuffer " Eval: ")
                (jm_appendlong_1 l_stringBuffer l_timeFirst)
                (jm_append_1 l_stringBuffer " > ")
                (jm_appendlong_1 l_stringBuffer l_timePassed)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isRarelyUsedSession()"))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role Is Not In Session" this "isRarelyUsedSession()")))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isRoleValid_0) (cl-defgeneric jm_isRoleValid_0 (this)))
(cl-defmethod jm_isRoleValid_0 ((this FileAuthenticationTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_makeSessionValid_2 this (slot-value (BasicUserRoleFactory.jm_getInstance_0) 'f_INSTALLER) (JR.lexicalField this 'f_userName))
            (cl-return-from jreturn (jm_booleanValue_0 t))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isRoleValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validRole_0) (cl-defgeneric jm_validRole_0 (this)))
(cl-defmethod jm_validRole_0 ((this FileAuthenticationTag))
  (let (l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Trying New login<p>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set valid role")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "validRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_invalidRole_0) (cl-defgeneric jm_invalidRole_0 (this)))
(cl-defmethod jm_invalidRole_0 ((this FileAuthenticationTag))
  (let (l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setAuthenticated_1 (JR.lexicalField this 'f_weblisketSession) nil)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Sorry your username and password is invalid on this page.")
            (jm_append_1 l_stringBuffer "Trying New login<p>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set role invalid")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isAuthenticationSessionValid_0) (cl-defgeneric jm_isAuthenticationSessionValid_0 (this)))
(cl-defmethod jm_isAuthenticationSessionValid_0 ((this FileAuthenticationTag))
  (let (l_size l_mustBeOfRole l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_authenticated))
                (progn
                (setf l_size (jm_size_0 (JR.lexicalField this 'f_roles)))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_mustBeOfRole (jm_get_1 (JR.lexicalField this 'f_roles) l_index))
                    (if (and (not (null (JR.lexicalField this 'f_sessionUserName))) (jm_equals_1 (JR.lexicalField this 'f_role) l_mustBeOfRole))
                        (progn
                        (cl-return-from jreturn (jm_booleanValue_0 t)))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (cl-return-from jreturn (jm_booleanValue_0 nil))))
            (cl-return-from jreturn (jm_booleanValue_0 nil))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isAuthenticationSessionValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processIfNewLogin_0) (cl-defgeneric jm_processIfNewLogin_0 (this)))
(cl-defmethod jm_processIfNewLogin_0 ((this FileAuthenticationTag))
  (let (l_login l_installerInfo)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Starting for User: " (JR.lexicalField this 'f_userName)) " Attempt: ") (JR.str (jm_getAttempts_0 (JR.lexicalField this 'f_weblisketSession)))) this "processIfNewLogin()")))
            (if (and (and (and (not (null (JR.lexicalField this 'f_userName))) (/= (JR.compareTo (JR.lexicalField this 'f_userName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0)) (not (null (JR.lexicalField this 'f_password)))) (/= (JR.compareTo (JR.lexicalField this 'f_password) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_login nil)
                (setf l_installerInfo (InstallerInfo.jnew_0))
                (if (jm_isValid_2 l_installerInfo (JR.lexicalField this 'f_userName) (JR.lexicalField this 'f_password))
                    (progn
                    (setf l_login (GLOBALS2.jstatic_LOGINSUCCESS)))
                    (progn
                    (setf l_login (GLOBALS2.jstatic_LOGINFAILED))))
                (if (= (JR.compareTo l_login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                    (progn
                    (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) 0)
                    (cl-return-from jreturn (jm_booleanValue_0 t))))
                (jm_nextAttempt_0 this)
                (cl-return-from jreturn (jm_booleanValue_0 nil))))
            (jm_nextAttempt_0 this)
            (cl-return-from jreturn (jm_booleanValue_0 nil))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processIfNewLogin()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processInvalidation_0) (cl-defgeneric jm_processInvalidation_0 (this)))
(cl-defmethod jm_processInvalidation_0 ((this FileAuthenticationTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_timeout))
                (progn
                (jm_invalidateSession_0 this)
                (cl-return-from jreturn (jm_booleanValue_0 t))))
            (progn
                (jm_setTimeout_1 (JR.lexicalField this 'f_weblisketSession) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE_STRING))
                (cl-return-from jreturn (jm_booleanValue_0 nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isSetToInvalidate()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this FileAuthenticationTag))
  (let (l_stringUtil l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (JR.lexicalField this 'f_pageContext)))
            (setf (JR.lexicalField this 'f_weblisketSession) (BasicWeblisketSession.jnew_1 (JR.lexicalField this 'f_pageContext)))
            (jm_getFormData_0 this)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Started" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
            (if (not (null (JR.lexicalField this 'f_command)))
                (progn
                (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_CHANGEPASSWORD)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Change Password" this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (if (not (jm_changePassword_0 this))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Password Change Attempt Failed.<p>")
                        (cl-return-from jreturn (CustomTagSupport.jstatic_EVAL_BODY_INCLUDE)))
                        (progn
                        (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Password Changed Successfully.<p>")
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
                        (if (and (and (and (not (null (JR.lexicalField this 'f_userName))) (/= (JR.compareTo (JR.lexicalField this 'f_userName) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0)) (not (null (JR.lexicalField this 'f_password)))) (/= (JR.compareTo (JR.lexicalField this 'f_password) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) "Sorry your username and/or password is invalid.<p>")))))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAG))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Major authentication error - userName: ")
                        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_userName))
                        (jm_append_1 l_stringBuffer " Password: ")
                        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_password))
                        (jm_append_1 l_stringBuffer " Command: ")
                        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_command))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_tagStrings) 'f_DO_START_TAG))))
                    (if (= (JR.compareTo (JR.lexicalField this 'f_command) (GLOBALS2.jstatic_PROCESSBODYIFAUTHENTICATED)) 0)
                        (progn
                        (cl-return-from jreturn (TagSupport.jstatic_SKIP_BODY)))
                        (progn
                        (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE)))))))))
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (CustomTagSupport.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "FileAuthenticationTag" "CustomTagSupport")


(JR.classPackage "FileAuthenticationTag" "admin.tags")

