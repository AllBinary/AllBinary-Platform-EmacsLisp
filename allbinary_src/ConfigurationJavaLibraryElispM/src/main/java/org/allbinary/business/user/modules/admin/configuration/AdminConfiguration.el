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
;;;; package org.allbinary.business.user.modules.admin.configuration

(defclass AdminConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_contextConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote AdminConfiguration) (quote (AdminConfigurationInterface )))

    
(defun AdminConfiguration.jnew_0 ()
  (let ((this (make-instance 'AdminConfiguration)))
    (AdminConfiguration.jinit_0 this)
    this))

(defun AdminConfiguration.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) (jm_getInstance_1 (ContextConfigurationInterfaceFactory.jm_getInstance_0) (AdminConfigurationData.jstatic_CONTEXTNAME)))))
  this)

    
(defun AdminConfiguration.jnew_1 (l_request)
  (let ((this (make-instance 'AdminConfiguration)))
    (AdminConfiguration.jinit_1 this l_request)
    this))

(defun AdminConfiguration.jinit_1 (this l_request)
  (JR.overload (list
    (list (function AdminConfiguration.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function AdminConfiguration.jinit_1__2) (list "?" "L:HashMap"))) this l_request))

(defun AdminConfiguration.jinit_1__1 (this l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_getFormData_1 this (jm_toHashMap_0 (RequestParams.jnew_1 l_request)))))
  this)

    
(defun AdminConfiguration.jinit_1__2 (this l_storeHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_getFormData_1 this l_storeHashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this AdminConfiguration) l_storeHashMap)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getFormData")
        (jm_setContextConfigurationInterface_1 this (ContextConfiguration.jnew_1 l_storeHashMap)))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this AdminConfiguration))
  (let (l_contextConfigurationDomDocumentMapping l_cryptFileWriter)
    (cl-block jreturn
        (setf l_contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (jm_getContextConfigurationInterface_0 this)))
        (setf l_cryptFileWriter (CryptFileWriter.jnew_2 (slot-value (ContextConfigurationData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (ContextConfigurationData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))
        (jm_write_2 l_cryptFileWriter (ContextConfigurationPathUtil.jm_getAbPath_1 (AdminConfigurationData.jstatic_CONTEXTNAME)) (jm_toXmlDoc_0 l_contextConfigurationDomDocumentMapping)))))

    
(unless (fboundp 'jm_getContextConfigurationInterface_0) (cl-defgeneric jm_getContextConfigurationInterface_0 (this)))
(cl-defmethod jm_getContextConfigurationInterface_0 ((this AdminConfiguration))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contextConfigurationInterface)))))

    
(unless (fboundp 'jm_setContextConfigurationInterface_1) (cl-defgeneric jm_setContextConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setContextConfigurationInterface_1 ((this AdminConfiguration) l_contextConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) l_contextConfigurationInterface))))
(JR.inheritStatics "AdminConfiguration" "AdminConfigurationInterface")


(JR.classPackage "AdminConfiguration" "org.allbinary.business.user.modules.admin.configuration")

