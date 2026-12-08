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
;;;; package org.allbinary.business.init.db

(defclass DatabaseConnectionInfoInterface (JObject)
  ())

(defun DatabaseConnectionInfoInterface.jnew_0 ()
  (let ((this (make-instance 'DatabaseConnectionInfoInterface)))
    (DatabaseConnectionInfoInterface.jinit_0 this)
    this))

(defun DatabaseConnectionInfoInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUrl")))

    
(unless (fboundp 'jm_getJdbcDriver_0) (cl-defgeneric jm_getJdbcDriver_0 (this)))
(cl-defmethod jm_getJdbcDriver_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getJdbcDriver")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPassword")))

    
(unless (fboundp 'jm_getHost_0) (cl-defgeneric jm_getHost_0 (this)))
(cl-defmethod jm_getHost_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHost")))

    
(unless (fboundp 'jm_getSchema_0) (cl-defgeneric jm_getSchema_0 (this)))
(cl-defmethod jm_getSchema_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSchema")))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServer")))

    
(unless (fboundp 'jm_getPort_0) (cl-defgeneric jm_getPort_0 (this)))
(cl-defmethod jm_getPort_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPort")))

    
(unless (fboundp 'jm_setJdbcDriver_1) (cl-defgeneric jm_setJdbcDriver_1 (this p1)))
(cl-defmethod jm_setJdbcDriver_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setJdbcDriver")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserName")))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPassword")))

    
(unless (fboundp 'jm_setSchema_1) (cl-defgeneric jm_setSchema_1 (this p1)))
(cl-defmethod jm_setSchema_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSchema")))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServer")))

    
(unless (fboundp 'jm_setPort_1) (cl-defgeneric jm_setPort_1 (this p1)))
(cl-defmethod jm_setPort_1 ((this DatabaseConnectionInfoInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPort")))

    
(unless (fboundp 'jm_getUserNameKey_0) (cl-defgeneric jm_getUserNameKey_0 (this)))
(cl-defmethod jm_getUserNameKey_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserNameKey")))

    
(unless (fboundp 'jm_getPasswordKey_0) (cl-defgeneric jm_getPasswordKey_0 (this)))
(cl-defmethod jm_getPasswordKey_0 ((this DatabaseConnectionInfoInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPasswordKey")))


(JR.classPackage "DatabaseConnectionInfoInterface" "org.allbinary.business.init.db")

