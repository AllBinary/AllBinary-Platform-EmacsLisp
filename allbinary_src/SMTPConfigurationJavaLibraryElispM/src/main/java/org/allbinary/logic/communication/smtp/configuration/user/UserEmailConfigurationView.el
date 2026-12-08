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
;;;; package org.allbinary.logic.communication.smtp.configuration.user

(defclass UserEmailConfigurationView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_userEmailConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailConfigurationView) (quote (DomNodeInterface )))

    
(defun UserEmailConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'UserEmailConfigurationView)))
    (UserEmailConfigurationView.jinit_1 this l_node)
    this))

(defun UserEmailConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function UserEmailConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function UserEmailConfigurationView.jinit_1__2) (list "?" "L:UserEmailConfigurationInterface"))) this l_node))

(defun UserEmailConfigurationView.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let (l_childNodeList l_userEmailEventsConfigurationNode l_userEmailEventsConfigurationView)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_userEmailConfigurationInterface) (UserEmailConfiguration.jnew_0))
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf l_userEmailEventsConfigurationNode (DomSearchHelper.jm_getNodeNoThrow_2 (UserEmailEventsConfigurationData.jstatic_NAME) l_childNodeList))
        (setf l_userEmailEventsConfigurationView (UserEmailEventsConfigurationView.jnew_1 l_userEmailEventsConfigurationNode))
        (jm_setUserEmailEventsConfigurationInterface_1 (JR.lexicalField this 'f_userEmailConfigurationInterface) (jm_getUserEmailEventsConfigurationInterface_0 l_userEmailEventsConfigurationView))))
  this)

    
(defun UserEmailConfigurationView.jinit_1__2 (this l_userEmailConfigurationInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailConfigurationInterface) l_userEmailConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_getEmailConfigurationInterface_0) (cl-defgeneric jm_getEmailConfigurationInterface_0 (this)))
(cl-defmethod jm_getEmailConfigurationInterface_0 ((this UserEmailConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userEmailConfigurationInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserEmailConfigurationView) l_document)
  (let (l_emailConfigurationMapping l_hashMap l_node l_userEmailConfigurationInterface l_userEmailEventsConfigurationInterface l_userEmailEventsConfigurationView)
    (cl-block jreturn
        (setf l_emailConfigurationMapping (UserEmailConfigurationMapping.jnew_1 (JR.lexicalField this 'f_userEmailConfigurationInterface)))
        (setf l_hashMap (jm_toHashMap_0 l_emailConfigurationMapping))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (UserEmailConfigurationData.jstatic_NAME) l_hashMap))
        (setf l_userEmailConfigurationInterface (jm_getEmailConfigurationInterface_0 this))
        (setf l_userEmailEventsConfigurationInterface (jm_getUserEmailEventsConfigurationInterface_0 l_userEmailConfigurationInterface))
        (setf l_userEmailEventsConfigurationView (UserEmailEventsConfigurationView.jnew_1 l_userEmailEventsConfigurationInterface))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_userEmailEventsConfigurationView l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "UserEmailConfigurationView" "DomNodeInterface")


(JR.classPackage "UserEmailConfigurationView" "org.allbinary.logic.communication.smtp.configuration.user")

