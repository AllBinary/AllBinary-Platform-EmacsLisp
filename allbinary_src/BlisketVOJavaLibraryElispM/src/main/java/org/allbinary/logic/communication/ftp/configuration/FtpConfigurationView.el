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

(defclass FtpConfigurationView (JObject)
  ((f_ftpConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote FtpConfigurationView) (quote (DomNodeInterface )))

    
(defun FtpConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'FtpConfigurationView)))
    (FtpConfigurationView.jinit_1 this l_node)
    this))

(defun FtpConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function FtpConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function FtpConfigurationView.jinit_1__2) (list "?" "L:FtpConfigurationInterface"))) this l_node))

(defun FtpConfigurationView.jinit_1__1 (this l_node)
    
  (let (l_chileNodeList l_server l_userName l_password l_path)
    (cl-block jreturn
        (jm_setFtpConfigurationInterface_1 this (FtpConfiguration.jnew_0))
        (setf l_chileNodeList (jm_getChildNodes_0 l_node))
        (setf l_server (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_SERVER) l_chileNodeList))
        (jm_setServer_1 (jm_getFtpConfigurationInterface_0 this) l_server)
        (setf l_userName (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_USERNAME) l_chileNodeList))
        (jm_setUserName_1 (jm_getFtpConfigurationInterface_0 this) l_userName)
        (setf l_password (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_PASSWORD) l_chileNodeList))
        (jm_setPassword_1 (jm_getFtpConfigurationInterface_0 this) l_password)
        (setf l_path (DomNodeHelper.jm_getTextNodeValue_2 (FtpConfigurationData.jstatic_PATH) l_chileNodeList))
        (jm_setPath_1 (jm_getFtpConfigurationInterface_0 this) l_path)))
  this)

    
(defun FtpConfigurationView.jinit_1__2 (this l_ftpConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (jm_setFtpConfigurationInterface_1 this l_ftpConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this FtpConfigurationView) l_document)
  (let (l_ftpConfigurationMapping l_hashMap l_node)
    (cl-block jreturn
        (setf l_ftpConfigurationMapping (FtpConfigurationMapping.jnew_1 (jm_getFtpConfigurationInterface_0 this)))
        (setf l_hashMap (jm_toHashMap_0 l_ftpConfigurationMapping))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (FtpConfigurationData.jstatic_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getFtpConfigurationInterface_0) (cl-defgeneric jm_getFtpConfigurationInterface_0 (this)))
(cl-defmethod jm_getFtpConfigurationInterface_0 ((this FtpConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpConfigurationInterface)))))

    
(unless (fboundp 'jm_setFtpConfigurationInterface_1) (cl-defgeneric jm_setFtpConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setFtpConfigurationInterface_1 ((this FtpConfigurationView) l_ftpConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpConfigurationInterface) l_ftpConfigurationInterface))))
(JR.inheritStatics "FtpConfigurationView" "DomNodeInterface")


(JR.classPackage "FtpConfigurationView" "org.allbinary.logic.communication.ftp.configuration")

