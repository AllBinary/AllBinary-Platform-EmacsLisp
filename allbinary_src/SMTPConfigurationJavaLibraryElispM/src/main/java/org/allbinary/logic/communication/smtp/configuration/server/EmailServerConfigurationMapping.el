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

(defclass EmailServerConfigurationMapping (JObject)
  ((f_emailServerConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote EmailServerConfigurationMapping) (quote (TableMappingInterface )))

    
(defun EmailServerConfigurationMapping.jnew_1 (l_emailServerConfigurationInterface)
  (let ((this (make-instance 'EmailServerConfigurationMapping)))
    (EmailServerConfigurationMapping.jinit_1 this l_emailServerConfigurationInterface)
    this))

(defun EmailServerConfigurationMapping.jinit_1 (this l_emailServerConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailServerConfigurationInterface) l_emailServerConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this EmailServerConfigurationMapping))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (EmailServerConfigurationData.jstatic_SERVER) (jm_getSmtpServer_0 (JR.lexicalField this 'f_emailServerConfigurationInterface)))
        (jm_put_2 l_hashMap (EmailServerConfigurationData.jstatic_ACCOUNT) (jm_getAccountName_0 (JR.lexicalField this 'f_emailServerConfigurationInterface)))
        (jm_put_2 l_hashMap (EmailServerConfigurationData.jstatic_PASSWORD) (jm_getPassword_0 (JR.lexicalField this 'f_emailServerConfigurationInterface)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this EmailServerConfigurationMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (EmailServerConfigurationData.jstatic_NAME)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this EmailServerConfigurationMapping))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_getSmtpServer_0 (JR.lexicalField this 'f_emailServerConfigurationInterface)))
        (cl-return-from jreturn l_vector))))
(JR.inheritStatics "EmailServerConfigurationMapping" "TableMappingInterface")


(JR.classPackage "EmailServerConfigurationMapping" "org.allbinary.logic.communication.smtp.configuration.server")

