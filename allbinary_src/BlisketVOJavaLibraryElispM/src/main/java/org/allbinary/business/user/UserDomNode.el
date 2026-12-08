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
;;;; package org.allbinary.business.user

(defclass UserDomNode (JObject)
  ((f_dataMappingInterface :initform nil)))

(JR.registerInterfaces (quote UserDomNode) (quote (DomNodeInterface )))

    
(defun UserDomNode.jnew_1 (l_dataMappingInterface)
  (let ((this (make-instance 'UserDomNode)))
    (UserDomNode.jinit_1 this l_dataMappingInterface)
    this))

(defun UserDomNode.jinit_1 (this l_dataMappingInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_dataMappingInterface) l_dataMappingInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this UserDomNode) l_document)
  (let (l_EMPTY_STRING l_hashMap)
    (cl-block jreturn
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_dataMappingInterface)))
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_EMPTY_STRING)
        (jm_put_2 l_hashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENCRYPTION) l_EMPTY_STRING)
        (jm_put_2 l_hashMap (UserData.jstatic_PASSWORD) l_EMPTY_STRING)
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (UserData.jstatic_NAME) l_hashMap)))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this UserDomNode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this UserDomNode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "UserDomNode" "DomNodeInterface")


(JR.classPackage "UserDomNode" "org.allbinary.business.user")

