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
;;;; package org.allbinary.business.user.modules

(defclass User (JObject)
  ((f_logUtil :initform nil)
   (f_userName :initform nil)
   (f_prefixName :initform nil)
   (f_firstName :initform nil)
   (f_lastName :initform nil)
   (f_middleName :initform nil)
   (f_suffixName :initform nil)
   (f_company :initform nil)
   (f_positionAtCompany :initform nil)
   (f_mainEmail :initform nil)
   (f_secondaryEmail :initform nil)
   (f_homePhone :initform nil)
   (f_cellPhone :initform nil)
   (f_workPhone :initform nil)
   (f_otherContact :initform nil)
   (f_electronicDevice :initform nil)
   (f_fax :initform nil)
   (f_role :initform nil)
   (f_encryption :initform nil)
   (f_secret :initform nil)
   (f_password :initform nil)
   (f_enable :initform nil)
   (f_permissions :initform nil)
   (f_userConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote User) (quote (UserInterface )))

    
(defun User.jnew_0 ()
  (let ((this (make-instance 'User)))
    (User.jinit_0 this)
    this))

(defun User.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userConfigurationInterface) (UserConfigurationInterfaceFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_password) (Password.jnew_1 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
  this)

    
(defun User.jnew_1 (l_request)
  (let ((this (make-instance 'User)))
    (User.jinit_1 this l_request)
    this))

(defun User.jinit_1 (this l_request)
  (JR.overload (list
    (list (function User.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function User.jinit_1__2) (list "?" "L:HashMap"))) this l_request))

(defun User.jinit_1__1 (this l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this (jm_toHashMap_0 (RequestParams.jnew_1 l_request)))
        (setf (JR.lexicalField this 'f_userConfigurationInterface) (UserConfigurationInterfaceFactory.jm_getInstance_1 (jm_getRole_0 this)))))
  this)

    
(defun User.jinit_1__2 (this l_userHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this l_userHashMap)
        (setf (JR.lexicalField this 'f_userConfigurationInterface) (UserConfigurationInterfaceFactory.jm_getInstance_1 (jm_getRole_0 this)))))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this User) l_userHashMap)
  (let (l_stringUtil l_passwordString l_stringValidationUtil l_encryption l_secret)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) (jm_get_0 (UserName.jnew_1 l_userHashMap)))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_passwordString (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_PASSWORD))))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (and (jm_isEmpty_1 l_stringValidationUtil (JR.lexicalField this 'f_userName)) (jm_isEmpty_1 l_stringValidationUtil l_passwordString))
            (progn
            (setf (JR.lexicalField this 'f_userName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (WeblisketSessionData.jstatic_REMOVABLEUSERNAME))))
            (setf l_passwordString (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (WeblisketSessionData.jstatic_REMOVABLEPASSWORD))))))
        (setf l_encryption (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION))))
        (setf l_secret (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_SECRET))))
        (setf (JR.lexicalField this 'f_password) (Password.jnew_1 l_passwordString))
        (setf (JR.lexicalField this 'f_prefixName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_PREFIXNAME))))
        (setf (JR.lexicalField this 'f_firstName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_FIRSTNAME))))
        (setf (JR.lexicalField this 'f_lastName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_LASTNAME))))
        (setf (JR.lexicalField this 'f_middleName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_MIDDLENAME))))
        (setf (JR.lexicalField this 'f_suffixName) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_SUFFIXNAME))))
        (setf (JR.lexicalField this 'f_company) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_COMPANY))))
        (setf (JR.lexicalField this 'f_positionAtCompany) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_POSITIONATCOMPANY))))
        (setf (JR.lexicalField this 'f_mainEmail) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_MAINEMAIL))))
        (setf (JR.lexicalField this 'f_secondaryEmail) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_SECONDARYEMAIL))))
        (setf (JR.lexicalField this 'f_homePhone) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_HOMEPHONE))))
        (setf (JR.lexicalField this 'f_cellPhone) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_CELLPHONE))))
        (setf (JR.lexicalField this 'f_workPhone) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_WORKPHONE))))
        (setf (JR.lexicalField this 'f_otherContact) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_OTHERCONTACT))))
        (setf (JR.lexicalField this 'f_electronicDevice) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_ELECTRONICDEVICE))))
        (setf (JR.lexicalField this 'f_fax) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_FAX))))
        (setf (JR.lexicalField this 'f_role) (UserRoleB.jm_getRole_1 (jm_get_1 l_userHashMap (JR.toString (UserRoleData.jstatic_NAME)))))
        (setf (JR.lexicalField this 'f_permissions) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (UserData.jstatic_PERMISSIONS))))
        (if (and (not (jm_isEmpty_1 l_stringValidationUtil (JR.lexicalField this 'f_permissions))) (= (JR.compareTo (JR.lexicalField this 'f_permissions) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) 0))
            (progn
            (setf (JR.lexicalField this 'f_permissions) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))))
            (if (null (JR.lexicalField this 'f_permissions))
            (progn
            (setf (JR.lexicalField this 'f_permissions) "No Permissions"))))
        (setf (JR.lexicalField this 'f_enable) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_userHashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this User))
  (let (l_valid l_stringValidationUtil l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (if (not (jm_booleanValue_0 (jm_isValid_1 (UserName.jm_getInstance_0) (JR.lexicalField this 'f_userName))))
                (progn
                (setf l_valid nil)))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_password))))
                (progn
                (setf l_valid nil)))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_firstName) 1 (UserData.jstatic_MAXLEN)))
                (progn
                (setf l_valid nil)))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_lastName) 1 (UserData.jstatic_MAXLEN)))
                (progn
                (setf l_valid nil)))
            (if (or (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_mainEmail) 1 (UserData.jstatic_MAXLEN))) (= (JR.indexOf (JR.lexicalField this 'f_mainEmail) "@") (JR.i32 (- 1))))
                (progn
                (setf l_valid nil)))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VALIDATIONERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value l_commonStrings 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this User))
  (let (l_stringValidationUtil l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (UserName.jm_getValidationInfo_1 (JR.lexicalField this 'f_userName)))
            (jm_append_1 l_stringBuffer (jm_getValidationInfo_0 (JR.lexicalField this 'f_password)))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_firstName) 1 (UserData.jstatic_MAXLEN)))
                (progn
                (jm_append_1 l_stringBuffer "Please enter a valid First Name.<br />")))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_lastName) 1 (UserData.jstatic_MAXLEN)))
                (progn
                (jm_append_1 l_stringBuffer "Please enter a valid Last Name.<br />")))
            (if (or (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_mainEmail) 1 (UserData.jstatic_MAXLEN))) (= (JR.indexOf (JR.lexicalField this 'f_mainEmail) "@") (JR.i32 (- 1))))
                (progn
                (jm_append_1 l_stringBuffer "Please enter a valid email address.<br />")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_value))))

    
(unless (fboundp 'jm_setPrefixName_1) (cl-defgeneric jm_setPrefixName_1 (this p1)))
(cl-defmethod jm_setPrefixName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_prefixName) l_value))))

    
(unless (fboundp 'jm_setFirstName_1) (cl-defgeneric jm_setFirstName_1 (this p1)))
(cl-defmethod jm_setFirstName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_firstName) l_value))))

    
(unless (fboundp 'jm_setLastName_1) (cl-defgeneric jm_setLastName_1 (this p1)))
(cl-defmethod jm_setLastName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastName) l_value))))

    
(unless (fboundp 'jm_setMiddleName_1) (cl-defgeneric jm_setMiddleName_1 (this p1)))
(cl-defmethod jm_setMiddleName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_middleName) l_value))))

    
(unless (fboundp 'jm_setSuffixName_1) (cl-defgeneric jm_setSuffixName_1 (this p1)))
(cl-defmethod jm_setSuffixName_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_suffixName) l_value))))

    
(unless (fboundp 'jm_setCompany_1) (cl-defgeneric jm_setCompany_1 (this p1)))
(cl-defmethod jm_setCompany_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_company) l_value))))

    
(unless (fboundp 'jm_setPositionAtCompany_1) (cl-defgeneric jm_setPositionAtCompany_1 (this p1)))
(cl-defmethod jm_setPositionAtCompany_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_positionAtCompany) l_value))))

    
(unless (fboundp 'jm_setMainEmail_1) (cl-defgeneric jm_setMainEmail_1 (this p1)))
(cl-defmethod jm_setMainEmail_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mainEmail) l_value))))

    
(unless (fboundp 'jm_setSecondaryEmail_1) (cl-defgeneric jm_setSecondaryEmail_1 (this p1)))
(cl-defmethod jm_setSecondaryEmail_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_secondaryEmail) l_value))))

    
(unless (fboundp 'jm_setHomePhone_1) (cl-defgeneric jm_setHomePhone_1 (this p1)))
(cl-defmethod jm_setHomePhone_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_homePhone) l_value))))

    
(unless (fboundp 'jm_setCellPhone_1) (cl-defgeneric jm_setCellPhone_1 (this p1)))
(cl-defmethod jm_setCellPhone_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cellPhone) l_value))))

    
(unless (fboundp 'jm_setWorkPhone_1) (cl-defgeneric jm_setWorkPhone_1 (this p1)))
(cl-defmethod jm_setWorkPhone_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workPhone) l_value))))

    
(unless (fboundp 'jm_setOtherContact_1) (cl-defgeneric jm_setOtherContact_1 (this p1)))
(cl-defmethod jm_setOtherContact_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_otherContact) l_value))))

    
(unless (fboundp 'jm_setElectronicContact_1) (cl-defgeneric jm_setElectronicContact_1 (this p1)))
(cl-defmethod jm_setElectronicContact_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_electronicDevice) l_value))))

    
(unless (fboundp 'jm_setFax_1) (cl-defgeneric jm_setFax_1 (this p1)))
(cl-defmethod jm_setFax_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fax) l_value))))

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this User) l_role)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_role) l_role))))

    
(unless (fboundp 'jm_setPermissions_1) (cl-defgeneric jm_setPermissions_1 (this p1)))
(cl-defmethod jm_setPermissions_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_permissions) l_value))))

    
(unless (fboundp 'jm_setEncryption_1) (cl-defgeneric jm_setEncryption_1 (this p1)))
(cl-defmethod jm_setEncryption_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_encryption) l_value))))

    
(unless (fboundp 'jm_setSecret_1) (cl-defgeneric jm_setSecret_1 (this p1)))
(cl-defmethod jm_setSecret_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_secret) l_value))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this User) l_value)
  (let ()
    (cl-block jreturn
        (jm_set_1 (JR.lexicalField this 'f_password) l_value))))

    
(unless (fboundp 'jm_enable_0) (cl-defgeneric jm_enable_0 (this)))
(cl-defmethod jm_enable_0 ((this User))
  (let ()
    (cl-block jreturn
        (jm_setEnable_1 this "Yes"))))

    
(unless (fboundp 'jm_disable_0) (cl-defgeneric jm_disable_0 (this)))
(cl-defmethod jm_disable_0 ((this User))
  (let ()
    (cl-block jreturn
        (jm_setEnable_1 this "No"))))

    
(unless (fboundp 'jm_setEnable_1) (cl-defgeneric jm_setEnable_1 (this p1)))
(cl-defmethod jm_setEnable_1 ((this User) l_enable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enable) l_enable))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getPrefixName_0) (cl-defgeneric jm_getPrefixName_0 (this)))
(cl-defmethod jm_getPrefixName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_prefixName)))))

    
(unless (fboundp 'jm_getFirstName_0) (cl-defgeneric jm_getFirstName_0 (this)))
(cl-defmethod jm_getFirstName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_firstName)))))

    
(unless (fboundp 'jm_getLastName_0) (cl-defgeneric jm_getLastName_0 (this)))
(cl-defmethod jm_getLastName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastName)))))

    
(unless (fboundp 'jm_getMiddleName_0) (cl-defgeneric jm_getMiddleName_0 (this)))
(cl-defmethod jm_getMiddleName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_middleName)))))

    
(unless (fboundp 'jm_getSuffixName_0) (cl-defgeneric jm_getSuffixName_0 (this)))
(cl-defmethod jm_getSuffixName_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_suffixName)))))

    
(unless (fboundp 'jm_getCompany_0) (cl-defgeneric jm_getCompany_0 (this)))
(cl-defmethod jm_getCompany_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_company)))))

    
(unless (fboundp 'jm_getPositionAtCompany_0) (cl-defgeneric jm_getPositionAtCompany_0 (this)))
(cl-defmethod jm_getPositionAtCompany_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_positionAtCompany)))))

    
(unless (fboundp 'jm_getMainEmail_0) (cl-defgeneric jm_getMainEmail_0 (this)))
(cl-defmethod jm_getMainEmail_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mainEmail)))))

    
(unless (fboundp 'jm_getSecondaryEmail_0) (cl-defgeneric jm_getSecondaryEmail_0 (this)))
(cl-defmethod jm_getSecondaryEmail_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_secondaryEmail)))))

    
(unless (fboundp 'jm_getHomePhone_0) (cl-defgeneric jm_getHomePhone_0 (this)))
(cl-defmethod jm_getHomePhone_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_homePhone)))))

    
(unless (fboundp 'jm_getCellPhone_0) (cl-defgeneric jm_getCellPhone_0 (this)))
(cl-defmethod jm_getCellPhone_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cellPhone)))))

    
(unless (fboundp 'jm_getWorkPhone_0) (cl-defgeneric jm_getWorkPhone_0 (this)))
(cl-defmethod jm_getWorkPhone_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_workPhone)))))

    
(unless (fboundp 'jm_getOtherContact_0) (cl-defgeneric jm_getOtherContact_0 (this)))
(cl-defmethod jm_getOtherContact_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_otherContact)))))

    
(unless (fboundp 'jm_getElectronicContact_0) (cl-defgeneric jm_getElectronicContact_0 (this)))
(cl-defmethod jm_getElectronicContact_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_electronicDevice)))))

    
(unless (fboundp 'jm_getFax_0) (cl-defgeneric jm_getFax_0 (this)))
(cl-defmethod jm_getFax_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fax)))))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_role)))))

    
(unless (fboundp 'jm_getPermissions_0) (cl-defgeneric jm_getPermissions_0 (this)))
(cl-defmethod jm_getPermissions_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_permissions)))))

    
(unless (fboundp 'jm_getEncryption_0) (cl-defgeneric jm_getEncryption_0 (this)))
(cl-defmethod jm_getEncryption_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_encryption)))))

    
(unless (fboundp 'jm_getSecret_0) (cl-defgeneric jm_getSecret_0 (this)))
(cl-defmethod jm_getSecret_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_secret)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_0 (JR.lexicalField this 'f_password))))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this User))
  (let (l_values l_userConfigurationDomDocumentMapping l_calendar l_time)
    (cl-block jreturn
        (setf l_values (BasicArrayListD.jnew_0))
        (jm_add_1 l_values (JR.lexicalField this 'f_userName))
        (jm_add_1 l_values (JR.lexicalField this 'f_prefixName))
        (jm_add_1 l_values (JR.lexicalField this 'f_firstName))
        (jm_add_1 l_values (JR.lexicalField this 'f_lastName))
        (jm_add_1 l_values (JR.lexicalField this 'f_middleName))
        (jm_add_1 l_values (JR.lexicalField this 'f_suffixName))
        (jm_add_1 l_values (JR.lexicalField this 'f_company))
        (jm_add_1 l_values (JR.lexicalField this 'f_positionAtCompany))
        (jm_add_1 l_values (JR.lexicalField this 'f_mainEmail))
        (jm_add_1 l_values (JR.lexicalField this 'f_secondaryEmail))
        (jm_add_1 l_values (JR.lexicalField this 'f_homePhone))
        (jm_add_1 l_values (JR.lexicalField this 'f_cellPhone))
        (jm_add_1 l_values (JR.lexicalField this 'f_workPhone))
        (jm_add_1 l_values (JR.lexicalField this 'f_otherContact))
        (jm_add_1 l_values (JR.lexicalField this 'f_electronicDevice))
        (jm_add_1 l_values (JR.lexicalField this 'f_fax))
        (jm_add_1 l_values (jm_toString_0 (jm_getRole_0 this)))
        (setf l_userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.jnew_1 (jm_getUserConfigurationInterface_0 this)))
        (jm_add_1 l_values (jm_toDomDocumentString_0 l_userConfigurationDomDocumentMapping))
        (jm_add_1 l_values (JR.lexicalField this 'f_permissions))
        (jm_addAllList_1 l_values (jm_toVector_1 (JR.lexicalField this 'f_password) (JR.lexicalField this 'f_secret)))
        (jm_add_1 l_values (JR.lexicalField this 'f_enable))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_add_1 l_values l_time)
        (jm_add_1 l_values l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this User))
  (let (l_values l_userConfigurationDomDocumentMapping l_calendar l_time)
    (cl-block jreturn
        (setf l_values (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_values (UserData.jstatic_USERNAME) (JR.lexicalField this 'f_userName))
        (jm_put_2 l_values (UserData.jstatic_PREFIXNAME) (JR.lexicalField this 'f_prefixName))
        (jm_put_2 l_values (UserData.jstatic_FIRSTNAME) (JR.lexicalField this 'f_firstName))
        (jm_put_2 l_values (UserData.jstatic_LASTNAME) (JR.lexicalField this 'f_lastName))
        (jm_put_2 l_values (UserData.jstatic_MIDDLENAME) (JR.lexicalField this 'f_middleName))
        (jm_put_2 l_values (UserData.jstatic_SUFFIXNAME) (JR.lexicalField this 'f_suffixName))
        (jm_put_2 l_values (UserData.jstatic_COMPANY) (JR.lexicalField this 'f_company))
        (jm_put_2 l_values (UserData.jstatic_POSITIONATCOMPANY) (JR.lexicalField this 'f_positionAtCompany))
        (jm_put_2 l_values (UserData.jstatic_MAINEMAIL) (JR.lexicalField this 'f_mainEmail))
        (jm_put_2 l_values (UserData.jstatic_SECONDARYEMAIL) (JR.lexicalField this 'f_secondaryEmail))
        (jm_put_2 l_values (UserData.jstatic_HOMEPHONE) (JR.lexicalField this 'f_homePhone))
        (jm_put_2 l_values (UserData.jstatic_CELLPHONE) (JR.lexicalField this 'f_cellPhone))
        (jm_put_2 l_values (UserData.jstatic_WORKPHONE) (JR.lexicalField this 'f_workPhone))
        (jm_put_2 l_values (UserData.jstatic_OTHERCONTACT) (JR.lexicalField this 'f_otherContact))
        (jm_put_2 l_values (UserData.jstatic_ELECTRONICDEVICE) (JR.lexicalField this 'f_electronicDevice))
        (jm_put_2 l_values (UserData.jstatic_FAX) (JR.lexicalField this 'f_fax))
        (if (not (null (jm_getRole_0 this)))
            (progn
            (jm_put_2 l_values (JR.toString (UserRoleData.jstatic_NAME)) (jm_toString_0 (jm_getRole_0 this)))))
        (setf l_userConfigurationDomDocumentMapping (UserConfigurationDomDocumentMapping.jnew_1 (jm_getUserConfigurationInterface_0 this)))
        (jm_put_2 l_values (UserData.jstatic_CONFIGURATION) (jm_toDomDocumentString_0 l_userConfigurationDomDocumentMapping))
        (jm_put_2 l_values (UserData.jstatic_PERMISSIONS) (JR.lexicalField this 'f_permissions))
        (jm_putAll_1 l_values (jm_toHashMap_1 (JR.lexicalField this 'f_password) (JR.lexicalField this 'f_secret)))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enable))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_values (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_values))))

    
(unless (fboundp 'jm_toPasswordHashMap_0) (cl-defgeneric jm_toPasswordHashMap_0 (this)))
(cl-defmethod jm_toPasswordHashMap_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toHashMap_1 (JR.lexicalField this 'f_password) (JR.lexicalField this 'f_secret))))))

    
(unless (fboundp 'jm_validateSession_1) (cl-defgeneric jm_validateSession_1 (this p1)))
(cl-defmethod jm_validateSession_1 ((this User) l_weblisketSession)
  (let ()
    (cl-block jreturn
        (jm_setAuthenticated_0 l_weblisketSession)
        (jm_setRole_1 l_weblisketSession (jm_getRole_0 this))
        (jm_setUserName_1 l_weblisketSession (jm_getUserName_0 this)))))

    
(unless (fboundp 'jm_updateSession_1) (cl-defgeneric jm_updateSession_1 (this p1)))
(cl-defmethod jm_updateSession_1 ((this User) l_weblisketSession)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isSessionValid_0) (cl-defgeneric jm_isSessionValid_0 (this)))
(cl-defmethod jm_isSessionValid_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this User) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getUserConfigurationInterface_0) (cl-defgeneric jm_getUserConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserConfigurationInterface_0 ((this User))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userConfigurationInterface)))))

    
(unless (fboundp 'jm_setUserConfigurationInterface_1) (cl-defgeneric jm_setUserConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserConfigurationInterface_1 ((this User) l_userConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userConfigurationInterface) l_userConfigurationInterface))))
(JR.inheritStatics "User" "UserInterface")


(JR.classPackage "User" "org.allbinary.business.user.modules")

