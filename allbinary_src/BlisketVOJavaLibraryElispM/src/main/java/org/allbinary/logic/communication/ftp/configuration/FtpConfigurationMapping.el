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
;;;; package org.allbinary.logic.communication.ftp.configuration

(defclass FtpConfigurationMapping (JObject)
  ((f_ftpConfigurationInterface :initform nil)))

(JR.registerInterfaces (quote FtpConfigurationMapping) (quote (TableMappingInterface )))

    
(defun FtpConfigurationMapping.jnew_1 (l_ftpConfigurationInterface)
  (let ((this (make-instance 'FtpConfigurationMapping)))
    (FtpConfigurationMapping.jinit_1 this l_ftpConfigurationInterface)
    this))

(defun FtpConfigurationMapping.jinit_1 (this l_ftpConfigurationInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpConfigurationInterface) l_ftpConfigurationInterface)))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this FtpConfigurationMapping))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (FtpConfigurationData.jstatic_SERVER) (jm_getServer_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_put_2 l_hashMap (FtpConfigurationData.jstatic_USERNAME) (jm_getUserName_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_put_2 l_hashMap (FtpConfigurationData.jstatic_PASSWORD) (jm_getPassword_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_put_2 l_hashMap (FtpConfigurationData.jstatic_PATH) (jm_getPath_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this FtpConfigurationMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FtpConfigurationData.jstatic_NAME)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this FtpConfigurationMapping))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_getServer_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_add_1 l_vector (jm_getUserName_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_add_1 l_vector (jm_getPassword_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (jm_add_1 l_vector (jm_getPath_0 (JR.lexicalField this 'f_ftpConfigurationInterface)))
        (cl-return-from jreturn l_vector))))
(JR.inheritStatics "FtpConfigurationMapping" "TableMappingInterface")


(JR.classPackage "FtpConfigurationMapping" "org.allbinary.logic.communication.ftp.configuration")

