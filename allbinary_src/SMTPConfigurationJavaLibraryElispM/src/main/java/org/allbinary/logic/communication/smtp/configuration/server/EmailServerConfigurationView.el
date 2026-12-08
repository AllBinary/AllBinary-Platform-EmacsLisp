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

(defclass EmailServerConfigurationView (JObject)
  ((f_emailServerConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote EmailServerConfigurationView) (quote (DomNodeInterface )))

    
(defun EmailServerConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'EmailServerConfigurationView)))
    (EmailServerConfigurationView.jinit_1 this l_node)
    this))

(defun EmailServerConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function EmailServerConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function EmailServerConfigurationView.jinit_1__2) (list "?" "L:EmailServerConfigurationInterface"))) this l_node))

(defun EmailServerConfigurationView.jinit_1__1 (this l_node)
    
  (let (l_childNodeList l_server l_accountName l_password)
    (cl-block jreturn
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf l_server (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_SERVER) l_childNodeList))
        (setf l_accountName (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_ACCOUNT) l_childNodeList))
        (setf l_password (DomNodeHelper.jm_getTextNodeValue_2 (EmailServerConfigurationData.jstatic_PASSWORD) l_childNodeList))
        (setf (JR.lexicalField this 'f_emailServerConfigurationInterface) (EmailServerConfiguration.jnew_3 l_accountName l_password l_server))))
  this)

    
(defun EmailServerConfigurationView.jinit_1__2 (this l_emailServerConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailServerConfigurationInterface) l_emailServerConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_getEmailConfigurationInterface_0) (cl-defgeneric jm_getEmailConfigurationInterface_0 (this)))
(cl-defmethod jm_getEmailConfigurationInterface_0 ((this EmailServerConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_emailServerConfigurationInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this EmailServerConfigurationView) l_document)
  (let (l_emailConfigurationMapping l_hashMap l_node)
    (cl-block jreturn
        (setf l_emailConfigurationMapping (EmailServerConfigurationMapping.jnew_1 (JR.lexicalField this 'f_emailServerConfigurationInterface)))
        (setf l_hashMap (jm_toHashMap_0 l_emailConfigurationMapping))
        (setf l_node (ModDomHelper.jm_createNodeWithValueNodes_3 l_document (EmailServerConfigurationData.jstatic_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "EmailServerConfigurationView" "DomNodeInterface")


(JR.classPackage "EmailServerConfigurationView" "org.allbinary.logic.communication.smtp.configuration.server")

