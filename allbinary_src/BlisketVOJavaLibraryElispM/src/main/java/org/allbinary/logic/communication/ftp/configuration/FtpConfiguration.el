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
;;;; package org.allbinary.logic.communication.ftp.configuration

(defclass FtpConfiguration (JObject)
  ((f_ftpServer :initform nil)
   (f_ftpPath :initform nil)
   (f_ftpUserName :initform nil)
   (f_ftpPassword :initform nil)))

(JR.registerInterfaces (quote FtpConfiguration) (quote (FtpConfigurationInterface )))

    
(defun FtpConfiguration.jnew_0 ()
  (let ((this (make-instance 'FtpConfiguration)))
    (FtpConfiguration.jinit_0 this)
    this))

(defun FtpConfiguration.jinit_0 (this)
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FtpConfiguration.jnew_1 (l_hashMap)
  (let ((this (make-instance 'FtpConfiguration)))
    (FtpConfiguration.jinit_1 this l_hashMap)
    this))

(defun FtpConfiguration.jinit_1 (this l_hashMap)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpServer) (jm_get_1 l_hashMap (FtpConfigurationData.jstatic_SERVER)))
        (setf (JR.lexicalField this 'f_ftpPath) (jm_get_1 l_hashMap (FtpConfigurationData.jstatic_PATH)))
        (setf (JR.lexicalField this 'f_ftpUserName) (jm_get_1 l_hashMap (FtpConfigurationData.jstatic_USERNAME)))
        (setf (JR.lexicalField this 'f_ftpPassword) (jm_get_1 l_hashMap (FtpConfigurationData.jstatic_PASSWORD)))))
  this)

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this FtpConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpServer)))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this FtpConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpPath)))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this FtpConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpUserName)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this FtpConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpPassword)))))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this FtpConfiguration) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpServer) l_value))))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this FtpConfiguration) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpPath) l_value))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this FtpConfiguration) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpUserName) l_value))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this FtpConfiguration) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpPassword) l_value))))
(JR.inheritStatics "FtpConfiguration" "FtpConfigurationInterface")


(JR.classPackage "FtpConfiguration" "org.allbinary.logic.communication.ftp.configuration")

