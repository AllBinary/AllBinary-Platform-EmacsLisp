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

(defclass FtpConfigurationInterface (JObject)
  ())

(defun FtpConfigurationInterface.jnew_0 ()
  (let ((this (make-instance 'FtpConfigurationInterface)))
    (FtpConfigurationInterface.jinit_0 this)
    this))

(defun FtpConfigurationInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this FtpConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServer")))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this FtpConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPath")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this FtpConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this FtpConfigurationInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPassword")))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this FtpConfigurationInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServer")))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this FtpConfigurationInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPath")))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this FtpConfigurationInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserName")))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this FtpConfigurationInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPassword")))


(JR.classPackage "FtpConfigurationInterface" "org.allbinary.logic.communication.ftp.configuration")

