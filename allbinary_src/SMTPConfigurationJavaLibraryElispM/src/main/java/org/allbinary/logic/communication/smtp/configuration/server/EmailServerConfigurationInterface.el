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

(defclass EmailServerConfigurationInterface (JObject)
  ())

(defun EmailServerConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'EmailServerConfigurationInterface)))
    (EmailServerConfigurationInterface.jinit_0 this)
    this))

(defun EmailServerConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setSmtpServer_1) (cl-defgeneric jm_setSmtpServer_1 (this p1)))
(cl-defmethod jm_setSmtpServer_1 ((this EmailServerConfigurationInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSmtpServer")))

    
(unless (fboundp 'jm_getSmtpServer_0) (cl-defgeneric jm_getSmtpServer_0 (this)))
(cl-defmethod jm_getSmtpServer_0 ((this EmailServerConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSmtpServer")))

    
(unless (fboundp 'jm_getAccountName_0) (cl-defgeneric jm_getAccountName_0 (this)))
(cl-defmethod jm_getAccountName_0 ((this EmailServerConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAccountName")))

    
(unless (fboundp 'jm_setAccountName_1) (cl-defgeneric jm_setAccountName_1 (this p1)))
(cl-defmethod jm_setAccountName_1 ((this EmailServerConfigurationInterface) l_accountName)
  (JR.throw (JR.newException "AbstractMethodError" "setAccountName")))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this EmailServerConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPassword")))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this EmailServerConfigurationInterface) l_password)
  (JR.throw (JR.newException "AbstractMethodError" "setPassword")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this EmailServerConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this EmailServerConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))


(JR.classPackage "EmailServerConfigurationInterface" "org.allbinary.logic.communication.smtp.configuration.server")

