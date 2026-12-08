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
;;;; package org.allbinary.logic.communication.smtp.configuration.user.event

(defclass UserEmailEventConfigurationView (JObject)
  ((f_userEmailEventConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailEventConfigurationView) (quote (DomNodeInterface )))

    
(defun UserEmailEventConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'UserEmailEventConfigurationView)))
    (UserEmailEventConfigurationView.jinit_1 this l_node)
    this))

(defun UserEmailEventConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function UserEmailEventConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function UserEmailEventConfigurationView.jinit_1__2) (list "?" "L:UserEmailEventConfigurationInterface"))) this l_node))

(defun UserEmailEventConfigurationView.jinit_1__1 (this l_node)
    
  (let (l_childNodeList l_hashMap l_name l_eventListenerClassPath)
    (cl-block jreturn
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_name (DomNodeHelper.jm_getTextNodeValue_2 (UserEmailEventConfigurationData.jstatic_NAME) l_childNodeList))
        (jm_put_2 l_hashMap (UserEmailEventConfigurationData.jstatic_NAME) l_name)
        (setf l_eventListenerClassPath (DomNodeHelper.jm_getTextNodeValue_2 (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) l_childNodeList))
        (jm_put_2 l_hashMap (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) l_eventListenerClassPath)
        (jm_setUserEmailEventConfigurationInterface_1 this (UserEmailEventConfiguration.jnew_1 l_hashMap))))
  this)

    
(defun UserEmailEventConfigurationView.jinit_1__2 (this l_userEmailEventConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (jm_setUserEmailEventConfigurationInterface_1 this l_userEmailEventConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserEmailEventConfigurationView) l_document)
  (let (l_userEmailEventConfigurationMapping l_hashMap l_node)
    (cl-block jreturn
        (setf l_userEmailEventConfigurationMapping (UserEmailEventConfigurationMapping.jnew_1 (jm_getUserEmailEventConfigurationInterface_0 this)))
        (setf l_hashMap (jm_toHashMap_0 l_userEmailEventConfigurationMapping))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (UserEmailEventConfigurationData.jstatic_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_getUserEmailEventConfigurationInterface_0) (cl-defgeneric jm_getUserEmailEventConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserEmailEventConfigurationInterface_0 ((this UserEmailEventConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userEmailEventConfigurationInterface)))))

    
(unless (fboundp 'jm_setUserEmailEventConfigurationInterface_1) (cl-defgeneric jm_setUserEmailEventConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserEmailEventConfigurationInterface_1 ((this UserEmailEventConfigurationView) l_userEmailEventConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventConfigurationInterface) l_userEmailEventConfigurationInterface))))
(JR.inheritStatics "UserEmailEventConfigurationView" "DomNodeInterface")


(JR.classPackage "UserEmailEventConfigurationView" "org.allbinary.logic.communication.smtp.configuration.user.event")

