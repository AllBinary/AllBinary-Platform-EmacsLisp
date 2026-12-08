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

(defclass AuthenticationRequestHelper (TagHelper)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_weblisketSession :initform nil)
   (f_request :initform nil)))

    
(defun AuthenticationRequestHelper.jnew_2 (l_hashMap l_pageContext)
  (let ((this (make-instance 'AuthenticationRequestHelper)))
    (AuthenticationRequestHelper.jinit_2 this l_hashMap l_pageContext)
    this))

(defun AuthenticationRequestHelper.jinit_2 (this l_hashMap l_pageContext)
  (JR.overload (list
    (list (function AuthenticationRequestHelper.jinit_2__1) (list "?" "L:HashMap" "L:PageContext"))
    (list (function AuthenticationRequestHelper.jinit_2__2) (list "?" "L:HashMap" "L:HttpServletRequest"))) this l_hashMap l_pageContext))

(defun AuthenticationRequestHelper.jinit_2__1 (this l_hashMap l_pageContext)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))))
  this)

    
(defun AuthenticationRequestHelper.jinit_2__2 (this l_hashMap l_httpServletRequest)
  (JR.superInit "TagHelper" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_weblisketSession) (WeblisketSession.jnew_2 l_hashMap l_httpServletRequest))
        (setf (JR.lexicalField this 'f_request) l_httpServletRequest)))
  this)

    
(unless (fboundp 'jm_generateNewPassword_0) (cl-defgeneric jm_generateNewPassword_0 (this)))
(cl-defmethod jm_generateNewPassword_0 ((this AuthenticationRequestHelper))
  (let (l_startIndex)
    (cl-block jreturn
        (if (and (not (null (JR.lexicalField this 'f_weblisketSession))) (not (null (jm_getId_0 (JR.lexicalField this 'f_weblisketSession)))))
            (progn
            (setf l_startIndex (jm_length_0 (jm_getId_0 (JR.lexicalField this 'f_weblisketSession))))
            (if (>= l_startIndex 8)
                (progn
                (cl-return-from jreturn (jm_substring_1 (jm_getId_0 (JR.lexicalField this 'f_weblisketSession)) (JR.i32 (- l_startIndex 8)))))
                (progn
                (JR.throw (JR.newException "Exception" "Error Generating New Password")))))
            (progn
            (JR.throw (JR.newException "Exception" "No Session Available For Generating New Password")))))))

    
(unless (fboundp 'jm_newPassword_0) (cl-defgeneric jm_newPassword_0 (this)))
(cl-defmethod jm_newPassword_0 ((this AuthenticationRequestHelper))
  (let (l_userName l_email l_userEntityInterface l_userInterface l_newPassword l_newPasswordHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_userName (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (setf l_email (jm_getParameter_1 (JR.lexicalField this 'f_request) (UserData.jstatic_MAINEMAIL)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Generating New Password For: " l_userName) this "newPassword()")))
            (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (setf l_userInterface (jm_getUser_1 l_userEntityInterface l_userName))
            (if (/= (jm_compareTo_1 (jm_getMainEmail_0 l_userInterface) l_email) 0)
                (progn
                (if (and (not (null (jm_getSecondaryEmail_0 l_userInterface))) (/= (jm_compareTo_1 (jm_getSecondaryEmail_0 l_userInterface) l_email) 0))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Requested Email Is Not In User Profile" this "newPassword()")))
                    (cl-return-from jreturn nil)))))
            (setf l_newPassword (jm_generateNewPassword_0 this))
            (jm_setPassword_1 l_userInterface l_newPassword)
            (setf l_newPasswordHashMap (jm_toPasswordHashMap_0 l_userInterface))
            (jm_update_2 (UserEntityFactory.jm_getInstance_0) l_userName l_newPasswordHashMap)
            (jm_process_0 (NewPasswordEmail.jnew_3 (JR.lexicalField this 'f_abeClientInformation) l_userInterface l_newPassword))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Generated New Password For: " l_userName) this "newPassword()")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "newPassword()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_changePassword_0) (cl-defgeneric jm_changePassword_0 (this)))
(cl-defmethod jm_changePassword_0 ((this AuthenticationRequestHelper))
  (let (l_userName l_passwordString l_newPassword l_newReenteredPassword l_password l_sessionPassword l_userEntityInterface l_userInterface l_login l_newPasswordHashMap)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_userName (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME)))
            (setf l_passwordString (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEPASSWORD)))
            (setf l_newPassword (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLENEWPASSWORD)))
            (setf l_newReenteredPassword (jm_getParameter_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEREENTERNEWPASSWORD)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Changing Password For User: " l_userName) this "changePassword()")))
            (setf l_password (Password.jnew_1 l_newPassword))
            (if (not (jm_booleanValue_0 (jm_isValid_0 l_password)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New Password Is Not Valid" this "changePassword()")))
                (cl-return-from jreturn nil)))
            (if (/= (JR.compareTo l_newPassword l_newReenteredPassword) 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New Password Fields Do Not Match" this "changePassword()")))
                (cl-return-from jreturn nil)))
            (setf l_sessionPassword (jm_getPassword_0 (JR.lexicalField this 'f_weblisketSession)))
            (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (setf l_userInterface (jm_getUser_1 l_userEntityInterface l_userName))
            (setf l_login (jm_login_2 l_userEntityInterface l_userName l_passwordString))
            (if (= (JR.compareTo l_login (GLOBALS2.jstatic_LOGINSUCCESS)) 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Authentication Successful" this "changePassword()")))
                (setf l_newPasswordHashMap (jm_toHashMap_1 l_password nil))
                (jm_update_2 (UserEntityFactory.jm_getInstance_0) l_userName l_newPasswordHashMap)
                (jm_process_0 (NewPasswordEmail.jnew_3 (JR.lexicalField this 'f_abeClientInformation) l_userInterface l_newPassword))
                (cl-return-from jreturn t)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Authentication Failed" this "changePassword()")))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Authentication Failed" this "changePassword()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isRoleValid_3) (cl-defgeneric jm_isRoleValid_3 (this p1 p2 p3)))
(cl-defmethod jm_isRoleValid_3 ((this AuthenticationRequestHelper) l_userName l_password l_roles)
  (let (l_userEntityInterface l_userInterface l_basicUserRoleArray l_size l_nextRole l_index l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_userEntityInterface (UserEntityFactory.jm_getInstance_0))
            (setf l_userInterface (jm_getUser_1 l_userEntityInterface l_userName))
            (if (null (jm_getRole_0 l_userInterface))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Role is null: " (JR.str (jm_getRole_0 l_userInterface))) " Valid Roles: ") (jm_toString_0 l_roles)) this "isRoleValid()")))
                (cl-return-from jreturn nil)))
            (setf l_basicUserRoleArray (jm_toArray_0 l_roles))
            (setf l_size (length l_basicUserRoleArray))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_nextRole (aref l_basicUserRoleArray l_index))
                (if (jm_equals_1 (jm_getBasicUserRole_0 (jm_getRole_0 l_userInterface)) l_nextRole)
                    (progn
                    (jm_validateSession_1 l_userInterface (JR.lexicalField this 'f_weblisketSession))
                    (jm_removeAttribute_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))
                    (jm_removeAttribute_1 (JR.lexicalField this 'f_request) (WeblisketSessionData.jstatic_REMOVABLEPASSWORD))
                    (cl-return-from jreturn t))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPER))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Role is not valid: ")
                (jm_append_1 l_stringBuffer (JR.toString (jm_getRole_0 l_userInterface)))
                (jm_append_1 l_stringBuffer " Valid Roles: ")
                (jm_append_1 l_stringBuffer (jm_toString_0 l_roles))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "isRoleValid()")))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "isRoleValid()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "AuthenticationRequestHelper" "TagHelper")


(JR.classPackage "AuthenticationRequestHelper" "admin.taghelpers")

