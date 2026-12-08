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

(defclass UserEmailEventConfigurationMapping (JObject)
  ((f_userEmailEventConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote UserEmailEventConfigurationMapping) (quote (TableMappingInterface )))

    
(defun UserEmailEventConfigurationMapping.jnew_1 (l_userEmailEventConfigurationInterface)
  (let ((this (make-instance 'UserEmailEventConfigurationMapping)))
    (UserEmailEventConfigurationMapping.jinit_1 this l_userEmailEventConfigurationInterface)
    this))

(defun UserEmailEventConfigurationMapping.jinit_1 (this l_userEmailEventConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userEmailEventConfigurationInterface) l_userEmailEventConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this UserEmailEventConfigurationMapping))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (UserEmailEventConfigurationData.jstatic_NAME) (jm_getName_0 (JR.lexicalField this 'f_userEmailEventConfigurationInterface)))
        (jm_put_2 l_hashMap (UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH) (jm_getEventListenerClassPath_0 (JR.lexicalField this 'f_userEmailEventConfigurationInterface)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this UserEmailEventConfigurationMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UserEmailEventConfigurationData.jstatic_NAME)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this UserEmailEventConfigurationMapping))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_getName_0 (JR.lexicalField this 'f_userEmailEventConfigurationInterface)))
        (jm_add_1 l_vector (jm_getEventListenerClassPath_0 (JR.lexicalField this 'f_userEmailEventConfigurationInterface)))
        (cl-return-from jreturn l_vector))))
(JR.inheritStatics "UserEmailEventConfigurationMapping" "TableMappingInterface")


(JR.classPackage "UserEmailEventConfigurationMapping" "org.allbinary.logic.communication.smtp.configuration.user.event")

