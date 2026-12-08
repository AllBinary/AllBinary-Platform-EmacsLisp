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

(defclass AuthenticationHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_weblisketSession :initform nil)
   (f_authenticated :initform nil)
   (f_sessionUserName :initform nil)
   (f_role :initform nil)
   (f_timeout :initform nil)
   (f_attemptsInteger :initform nil)))

    
(defun AuthenticationHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'AuthenticationHelper)))
    (AuthenticationHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun AuthenticationHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.overload (list
    (list (function AuthenticationHelper.jinit_2__1) (list "?" "L:HashMap" "L:PageContext"))
    (list (function AuthenticationHelper.jinit_2__2) (list "?" "L:HashMap" "L:HttpServletRequest"))) this l_hashMap l_pageContext))

(defun AuthenticationHelper.jinit_2__1 (this l_hashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (AuthenticationHelper.jinit_2 this l_hashMap (jm_getRequest_0 l_pageContext))))
  this)

    
(defun AuthenticationHelper.jinit_2__2 (this l_hashMap l_httpServletRequest)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_httpServletRequest))
        (jm_getFormData_0 this)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_outputSessionInfo_0 this) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_authenticated) (jm_getAuthentication_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_sessionUserName) (jm_getUserName_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_role) (jm_getRole_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_attemptsInteger) (jm_getAttempts_0 (JR.lexicalField this 'f_weblisketSession)))
        (setf (JR.lexicalField this 'f_timeout) (jm_getTimeout_0 (JR.lexicalField this 'f_weblisketSession))))))

    
(unless (fboundp 'jm_invalidateSession_0) (cl-defgeneric jm_invalidateSession_0 (this)))
(cl-defmethod jm_invalidateSession_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_clear_0 (JR.lexicalField this 'f_weblisketSession))
            (cl-return-from jreturn (TagSupport.jstatic_EVAL_BODY_INCLUDE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidateSession()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isSessionOld_0) (cl-defgeneric jm_isSessionOld_0 (this)))
(cl-defmethod jm_isSessionOld_0 ((this AuthenticationHelper))
  (let (l_timeCreated l_sessionTimout l_calendar l_timeFirst l_stringBuffer)
    (cl-block jreturn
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
                (cl-return-from jreturn t))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role Is Not In Session" this "isSessionOld()")))))
        (cl-return-from jreturn (jm_isRarelyUsedSession_0 this)))))

    
(unless (fboundp 'jm_isRarelyUsedSession_0) (cl-defgeneric jm_isRarelyUsedSession_0 (this)))
(cl-defmethod jm_isRarelyUsedSession_0 ((this AuthenticationHelper))
  (let (l_timeCreated l_lastAccess l_inactivityAllowed l_calendar l_timeFirst l_stringBuffer)
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_role)))
            (progn
            (setf l_timeCreated (jm_getCreationTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_lastAccess (jm_getLastAccessedTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_inactivityAllowed (jm_getSessionInactivityTimeout_0 (JR.lexicalField this 'f_role)))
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
                (jm_appendlong_1 l_stringBuffer l_inactivityAllowed)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isRarelyUsedSession()"))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role Is Not In Session" this "isRarelyUsedSession()")))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validRole_0) (cl-defgeneric jm_validRole_0 (this)))
(cl-defmethod jm_validRole_0 ((this AuthenticationHelper))
  (let (l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Trying New login<p/>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set valid role")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "validRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_invalidRole_0) (cl-defgeneric jm_invalidRole_0 (this)))
(cl-defmethod jm_invalidRole_0 ((this AuthenticationHelper))
  (let (l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setAuthenticated_1 (JR.lexicalField this 'f_weblisketSession) nil)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Sorry your username and password is invalid on this page. ")
            (jm_append_1 l_stringBuffer "Trying New login<p/>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to set role invalid")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "invalidRole()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isAuthenticated_0) (cl-defgeneric jm_isAuthenticated_0 (this)))
(cl-defmethod jm_isAuthenticated_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (if (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_authenticated))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isAuthenticationSessionValid_1) (cl-defgeneric jm_isAuthenticationSessionValid_1 (this p1)))
(cl-defmethod jm_isAuthenticationSessionValid_1 ((this AuthenticationHelper) l_roles)
  (let (l_basicUserRole l_basicUserRoleArray l_size l_mustBeOfRole l_userEntityInterface l_userInterface l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_role)))
                (progn
                (if (jm_isAuthenticated_0 this)
                    (progn
                    (if (not (null (JR.lexicalField this 'f_sessionUserName)))
                        (progn
                        (setf l_basicUserRole (jm_getBasicUserRole_0 (JR.lexicalField this 'f_role)))
                        (setf l_basicUserRoleArray (jm_toArray_0 l_roles))
                        (setf l_size (length l_basicUserRoleArray))
                        (progn
                            (setf l_index 0)
                            (cl-block jbreak (while (< l_index l_size)
                                (cl-block jcontinue
                            (setf l_mustBeOfRole (aref l_basicUserRoleArray l_index))
                            (if (jm_equals_1 l_basicUserRole l_mustBeOfRole)
                                (progn
                                (if (jm_equals_1 l_basicUserRole (slot-value (UserRoleFactory.jm_getInstance_0) 'f_CUSTOMER))
                                    (progn
                                    (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
                                    (setf l_userInterface (jm_getUser_1 l_userEntityInterface (JR.lexicalField this 'f_sessionUserName)))
                                    (if (not (jm_booleanValue_0 (jm_isSessionValid_0 l_userInterface)))
                                        (progn
                                        (cl-return-from jreturn nil)))))
                                (cl-return-from jreturn t))))
                                (setf l_index (JR.i32 (+ l_index 1))))))))
                    (cl-return-from jreturn nil))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATION))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Role Is Not In Session" this "isAuthenticationSessionValid()")))))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isAuthenticatedSessionValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_nextAttempt_0) (cl-defgeneric jm_nextAttempt_0 (this)))
(cl-defmethod jm_nextAttempt_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (if (and (not (null (JR.lexicalField this 'f_attemptsInteger))) (> (jm_intValue_0 (JR.lexicalField this 'f_attemptsInteger)) 0))
            (progn
            (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) (JR.i32 (+ (jm_intValue_0 (JR.lexicalField this 'f_attemptsInteger)) 1))))
            (progn
            (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) 1))))))

    
(unless (fboundp 'jm_processIfNewLogin_2) (cl-defgeneric jm_processIfNewLogin_2 (this p1 p2)))
(cl-defmethod jm_processIfNewLogin_2 ((this AuthenticationHelper) l_userName l_password)
  (let (l_login l_userEntityInterface l_userInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Starting: " l_userName) this "processIfNewLogin()")))
            (if (and (and (and (not (null l_userName)) (/= (JR.compareTo l_userName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0)) (not (null l_password))) (/= (JR.compareTo l_password (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_login nil)
                (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
                (setf l_login (jm_login_2 l_userEntityInterface l_userName l_password))
                (if (= (JR.compareTo l_login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                    (progn
                    (setf l_userInterface (jm_getUser_1 l_userEntityInterface l_userName))
                    (if (jm_booleanValue_0 (jm_isSessionValid_0 l_userInterface))
                        (progn
                        (jm_setAttempts_1 (JR.lexicalField this 'f_weblisketSession) 0)
                        (cl-return-from jreturn t)))))
                (jm_nextAttempt_0 this)
                (cl-return-from jreturn nil)))
            (jm_nextAttempt_0 this)
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processIfNewLogin()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processInvalidation_0) (cl-defgeneric jm_processInvalidation_0 (this)))
(cl-defmethod jm_processInvalidation_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_getFromString_1 (BooleanUtil.jm_getInstance_0) (JR.lexicalField this 'f_timeout))
                (progn
                (jm_invalidateSession_0 this)
                (cl-return-from jreturn t)))
            (progn
                (jm_setTimeout_1 (JR.lexicalField this 'f_weblisketSession) (slot-value (BooleanFactory.jm_getInstance_0) 'f_TRUE_STRING))
                (cl-return-from jreturn nil))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_AUTHENTICATIONERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processInvalidation()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_outputSessionInfo_0) (cl-defgeneric jm_outputSessionInfo_0 (this)))
(cl-defmethod jm_outputSessionInfo_0 ((this AuthenticationHelper))
  (let (l_calendar l_timeCreated l_stringBuffer l_lastAccess)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_calendar (Calendar.jm_getInstance_0))
            (setf l_timeCreated (jm_getCreationTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_lastAccess (jm_getLastAccessedTime_0 (JR.lexicalField this 'f_weblisketSession)))
            (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Time Since Last Access: " (JR.str (JR.i64 (- (jm_getTimeInMillis_0 l_calendar) l_lastAccess)))) (JR.unescape "<br/>\\n")))
            (if (not (null (JR.lexicalField this 'f_role)))
                (progn
                (jm_append_1 l_stringBuffer "Auth: ")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_authenticated))
                (jm_append_1 l_stringBuffer " UserName: ")
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_sessionUserName))
                (jm_append_1 l_stringBuffer " Role: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_role)))
                (jm_append_1 l_stringBuffer (JR.unescape "<br/>\\n"))
                (jm_append_1 l_stringBuffer "Time Left: ")
                (jm_appendlong_1 l_stringBuffer (JR.i64 (- (jm_getSessionTimeout_0 (JR.lexicalField this 'f_role)) (JR.i64 (- (jm_getTimeInMillis_0 l_calendar) l_timeCreated)))))
                (jm_append_1 l_stringBuffer (JR.unescape "<br/>\\n"))
                (jm_append_1 l_stringBuffer "Inactivity Time Allowed: ")
                (jm_appendlong_1 l_stringBuffer (jm_getSessionTimeout_0 (JR.lexicalField this 'f_role)))
                (jm_append_1 l_stringBuffer (JR.unescape "<br/>\\n"))
                (jm_append_1 l_stringBuffer "Inactivity Time Allowed: ")
                (jm_appendlong_1 l_stringBuffer (jm_getSessionInactivityTimeout_0 (JR.lexicalField this 'f_role)))
                (jm_append_1 l_stringBuffer (JR.unescape "<br/>\\n")))
                (progn
                (jm_append_1 l_stringBuffer (JR.unescape "Role Is Not Set<br/>\\n"))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this AuthenticationHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_role)))))
(JR.inheritStatics "AuthenticationHelper" "TagHelper")


(JR.classPackage "AuthenticationHelper" "admin.taghelpers")

