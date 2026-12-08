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

(defclass ContextConfigurationTableMapping (JObject)
  ((f_contextConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote ContextConfigurationTableMapping) (quote (TableMappingInterface )))

    
(defun ContextConfigurationTableMapping.jnew_1 (l_contextConfigurationInterface)
  (let ((this (make-instance 'ContextConfigurationTableMapping)))
    (ContextConfigurationTableMapping.jinit_1 this l_contextConfigurationInterface)
    this))

(defun ContextConfigurationTableMapping.jinit_1 (this l_contextConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) l_contextConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this ContextConfigurationTableMapping))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ContextConfigurationTableMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (ContextConfigurationData.jm_getInstance_0) 'f_NAME)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this ContextConfigurationTableMapping))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (cl-return-from jreturn l_vector))))
(JR.inheritStatics "ContextConfigurationTableMapping" "TableMappingInterface")


(JR.classPackage "ContextConfigurationTableMapping" "org.allbinary.business.context.configuration")

