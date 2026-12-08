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
;;;; package org.allbinary.business.context.configuration

(defclass ContextConfigurationView (JObject)
  ((f_contextConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote ContextConfigurationView) (quote (DomNodeInterface )))

    
(defun ContextConfigurationView.jnew_1 (l_node)
  (let ((this (make-instance 'ContextConfigurationView)))
    (ContextConfigurationView.jinit_1 this l_node)
    this))

(defun ContextConfigurationView.jinit_1 (this l_node)
  (JR.overload (list
    (list (function ContextConfigurationView.jinit_1__1) (list "?" "L:Node"))
    (list (function ContextConfigurationView.jinit_1__2) (list "?" "L:ContextConfigurationInterface"))) this l_node))

(defun ContextConfigurationView.jinit_1__1 (this l_node)
    
  (let (l_childNodeList l_emailConfigurationNode l_emailServerConfigurationView)
    (cl-block jreturn
        (setf l_childNodeList (jm_getChildNodes_0 l_node))
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) (ContextConfiguration.jnew_0))
        (setf l_emailConfigurationNode (DomSearchHelper.jm_getNode_2 (EmailServerConfigurationData.jstatic_NAME) l_childNodeList))
        (setf l_emailServerConfigurationView (EmailServerConfigurationView.jnew_1 l_emailConfigurationNode))
        (jm_setEmailServerConfigurationInterface_1 (JR.lexicalField this 'f_contextConfigurationInterface) (jm_getEmailConfigurationInterface_0 l_emailServerConfigurationView))))
  this)

    
(defun ContextConfigurationView.jinit_1__2 (this l_contextConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) l_contextConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_getContextConfigurationInterface_0) (cl-defgeneric jm_getContextConfigurationInterface_0 (this)))
(cl-defmethod jm_getContextConfigurationInterface_0 ((this ContextConfigurationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contextConfigurationInterface)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ContextConfigurationView) l_document)
  (let (l_node l_emailServerConfigurationView)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (ContextConfigurationData.jm_getInstance_0) 'f_NAME)))
        (setf l_emailServerConfigurationView (EmailServerConfigurationView.jnew_1 (jm_getEmailServerConfigurationInterface_0 (jm_getContextConfigurationInterface_0 this))))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_emailServerConfigurationView l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "ContextConfigurationView" "DomNodeInterface")


(JR.classPackage "ContextConfigurationView" "org.allbinary.business.context.configuration")

