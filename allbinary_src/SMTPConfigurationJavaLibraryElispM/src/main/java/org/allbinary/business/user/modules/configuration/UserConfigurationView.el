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
;;;; package org.allbinary.business.user.modules.configuration

(defclass UserConfigurationView (JObject)
  ((f_userConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserConfigurationView) (quote (DomNodeInterface )))

    
(defun UserConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'UserConfigurationView)))
    (UserConfigurationView.jinit_1 this l_node)
    this))

(defun UserConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function UserConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function UserConfigurationView.jinit_1__2) (list "?" "L:UserConfigurationInterface"))) this l_node))

(defun UserConfigurationView.jinit_1__1 (this l_node)
    
  (let (l_childNodeList l_emailConfigurationNode l_userEmailConfigurationView l_userEmailConfigurationInterface l_timeCreatedNode l_timeCreatedView l_timeLastModifiedNode l_timeLastModifiedView)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userConfigurationInterface) (UserConfiguration.jnew_0))
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf l_emailConfigurationNode (DomSearchHelper.jm_getNode_2 (UserEmailConfigurationData.jstatic_NAME) l_childNodeList))
        (setf l_userEmailConfigurationView (UserEmailConfigurationView.jnew_1 l_emailConfigurationNode))
        (setf l_userEmailConfigurationInterface (jm_getEmailConfigurationInterface_0 l_userEmailConfigurationView))
        (jm_setUserEmailConfigurationInterface_1 (JR.lexicalField this 'f_userConfigurationInterface) l_userEmailConfigurationInterface)
        (setf l_timeCreatedNode (DomSearchHelper.jm_getNode_2 (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED) l_childNodeList))
        (setf l_timeCreatedView (TimeCreatedView.jnew_1 l_timeCreatedNode))
        (jm_setTimeCreated_1 (JR.lexicalField this 'f_userConfigurationInterface) (jm_getTimeCreated_0 l_timeCreatedView))
        (setf l_timeLastModifiedNode (DomSearchHelper.jm_getNode_2 (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_childNodeList))
        (setf l_timeLastModifiedView (TimeLastModifiedView.jnew_1 l_timeLastModifiedNode))
        (jm_setTimeLastModified_1 (JR.lexicalField this 'f_userConfigurationInterface) (jm_getTimeLastModified_0 l_timeLastModifiedView))))
  this)

    
(defun UserConfigurationView.jinit_1__2 (this l_userConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userConfigurationInterface) l_userConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_getUserConfigurationInterface_0) (cl-defgeneric jm_getUserConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserConfigurationInterface_0 ((this UserConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userConfigurationInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserConfigurationView) l_document)
  (let (l_node l_userEmailConfigurationView l_timeCreatedView l_timeLastModifiedView)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (UserConfigurationData.jstatic_NAME)))
        (setf l_userEmailConfigurationView (UserEmailConfigurationView.jnew_1 (jm_getUserEmailConfigurationInterface_0 (JR.lexicalField this 'f_userConfigurationInterface))))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_userEmailConfigurationView l_document))
        (setf l_timeCreatedView (TimeCreatedView.jnew_1 (jm_getTimeCreated_0 (JR.lexicalField this 'f_userConfigurationInterface))))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_timeCreatedView l_document))
        (setf l_timeLastModifiedView (TimeLastModifiedView.jnew_1 (jm_getTimeLastModified_0 (JR.lexicalField this 'f_userConfigurationInterface))))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_timeLastModifiedView l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "UserConfigurationView" "DomNodeInterface")


(JR.classPackage "UserConfigurationView" "org.allbinary.business.user.modules.configuration")

