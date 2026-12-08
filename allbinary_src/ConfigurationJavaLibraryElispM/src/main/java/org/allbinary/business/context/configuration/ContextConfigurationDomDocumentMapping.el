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

(defclass ContextConfigurationDomDocumentMapping (JObject)
  ((f_contextConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote ContextConfigurationDomDocumentMapping) (quote (DomDocumentMappingInterface )))

    
(defun ContextConfigurationDomDocumentMapping.jnew_1 (l_contextConfigurationInterface)
  (let ((this (make-instance 'ContextConfigurationDomDocumentMapping)))
    (ContextConfigurationDomDocumentMapping.jinit_1 this l_contextConfigurationInterface)
    this))

(defun ContextConfigurationDomDocumentMapping.jinit_1 (this l_contextConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) l_contextConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this ContextConfigurationDomDocumentMapping))
  (let (l_document l_node)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (setf l_node (jm_toXmlNode_1 (ContextConfigurationView.jnew_1 (JR.lexicalField this 'f_contextConfigurationInterface)) l_document))
        (jm_appendChild_1 l_document l_node)
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_toDomDocumentString_0) (cl-defgeneric jm_toDomDocumentString_0 (this)))
(cl-defmethod jm_toDomDocumentString_0 ((this ContextConfigurationDomDocumentMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (XmlDocumentHelper.jm_toString_1 (jm_toXmlDoc_0 this))))))
(JR.inheritStatics "ContextConfigurationDomDocumentMapping" "DomDocumentMappingInterface")


(JR.classPackage "ContextConfigurationDomDocumentMapping" "org.allbinary.business.context.configuration")

