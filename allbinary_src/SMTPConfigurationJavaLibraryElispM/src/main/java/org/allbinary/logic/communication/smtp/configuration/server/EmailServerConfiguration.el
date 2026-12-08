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
;;;; package org.allbinary.logic.communication.smtp.configuration.server

(defclass EmailServerConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_accountName :initform nil)
   (f_password :initform nil)
   (f_smtpServer :initform nil)))

(JR.registerInterfaces (quote EmailServerConfiguration) (quote (EmailServerConfigurationInterface )))

    
(defun EmailServerConfiguration.jnew_0 ()
  (let ((this (make-instance 'EmailServerConfiguration)))
    (EmailServerConfiguration.jinit_0 this)
    this))

(defun EmailServerConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
        (jm_setSmtpServer_1 this (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  this)

    
(defun EmailServerConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'EmailServerConfiguration)))
    (EmailServerConfiguration.jinit_1 this l_hashMap)
    this))

(defun EmailServerConfiguration.jinit_1 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this "EmailServerConfiguration(HashMap)")))
        (jm_setAccountName_1 this (jm_get_1 l_hashMap (EmailServerConfigurationData.jstatic_ACCOUNT)))
        (jm_setPassword_1 this (jm_get_1 l_hashMap (EmailServerConfigurationData.jstatic_PASSWORD)))
        (jm_setSmtpServer_1 this (jm_get_1 l_hashMap (EmailServerConfigurationData.jstatic_SERVER)))
        (jm_log_0 this)))
  this)

    
(defun EmailServerConfiguration.jnew_3 (l_account l_password l_server)
  (let ((this (make-instance 'EmailServerConfiguration)))
    (EmailServerConfiguration.jinit_3 this l_account l_password l_server)
    this))

(defun EmailServerConfiguration.jinit_3 (this l_account l_password l_server)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this "EmailServerConfiguration(HashMap)")))
        (jm_setAccountName_1 this l_account)
        (jm_setPassword_1 this l_password)
        (jm_setSmtpServer_1 this l_server)
        (jm_log_0 this)))
  this)

    
(unless (fboundp 'jm_setSmtpServer_1) (cl-defgeneric jm_setSmtpServer_1 (this p1)))
(cl-defmethod jm_setSmtpServer_1 ((this EmailServerConfiguration) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_smtpServer) l_value))))

    
(unless (fboundp 'jm_getSmtpServer_0) (cl-defgeneric jm_getSmtpServer_0 (this)))
(cl-defmethod jm_getSmtpServer_0 ((this EmailServerConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_smtpServer)))))

    
(unless (fboundp 'jm_getAccountName_0) (cl-defgeneric jm_getAccountName_0 (this)))
(cl-defmethod jm_getAccountName_0 ((this EmailServerConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_accountName)))))

    
(unless (fboundp 'jm_setAccountName_1) (cl-defgeneric jm_setAccountName_1 (this p1)))
(cl-defmethod jm_setAccountName_1 ((this EmailServerConfiguration) l_accountName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_accountName) l_accountName))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this EmailServerConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_password)))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this EmailServerConfiguration) l_password)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_password))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this EmailServerConfiguration))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 this) this "EmailServerConfiguration"))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this EmailServerConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "Email Server Configuration:\\n") (JR.unescape "Smtp Server: \\n")) (JR.str (jm_getSmtpServer_0 this))) (JR.unescape "\\nAccount Name: ")) (JR.str (jm_getAccountName_0 this))) (JR.unescape "\\nPassword: ")) (JR.str (jm_getPassword_0 this)))))))
(JR.inheritStatics "EmailServerConfiguration" "EmailServerConfigurationInterface")


(JR.classPackage "EmailServerConfiguration" "org.allbinary.logic.communication.smtp.configuration.server")

