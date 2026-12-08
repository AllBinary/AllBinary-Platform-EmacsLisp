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
;;;; package org.allbinary.data.tables.user

(defclass UserEntityInterface (JObject)
  ())

(JR.registerInterfaces (quote UserEntityInterface) (quote (BasicDataTableInterface )))

(defun UserEntityInterface.jnew_0 ()
  (let ((this (make-instance 'UserEntityInterface)))
    (UserEntityInterface.jinit_0 this)
    this))

(defun UserEntityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getAdministrators_0) (cl-defgeneric jm_getAdministrators_0 (this)))
(cl-defmethod jm_getAdministrators_0 ((this UserEntityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getAdministrators")))

    
(unless (fboundp 'jm_getStoreManagers_1) (cl-defgeneric jm_getStoreManagers_1 (this p1)))
(cl-defmethod jm_getStoreManagers_1 ((this UserEntityInterface) l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getStoreManagers")))

    
(unless (fboundp 'jm_getCustomers_0) (cl-defgeneric jm_getCustomers_0 (this)))
(cl-defmethod jm_getCustomers_0 ((this UserEntityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCustomers")))

    
(unless (fboundp 'jm_getUsersWithRole_1) (cl-defgeneric jm_getUsersWithRole_1 (this p1)))
(cl-defmethod jm_getUsersWithRole_1 ((this UserEntityInterface) l_userRole)
  (JR.throw (JR.newException "AbstractMethodError" "getUsersWithRole")))

    
(unless (fboundp 'jm_getUsers_1) (cl-defgeneric jm_getUsers_1 (this p1)))
(cl-defmethod jm_getUsers_1 ((this UserEntityInterface) l_storeFrontInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getUsers")))

    
(unless (fboundp 'jm_getUser_1) (cl-defgeneric jm_getUser_1 (this p1)))
(cl-defmethod jm_getUser_1 ((this UserEntityInterface) l_userName)
  (JR.throw (JR.newException "AbstractMethodError" "getUser")))

    
(unless (fboundp 'jm_login_2) (cl-defgeneric jm_login_2 (this p1 p2)))
(cl-defmethod jm_login_2 ((this UserEntityInterface) l_userName l_password)
  (JR.throw (JR.newException "AbstractMethodError" "login")))

    
(unless (fboundp 'jm_deleteWhere_2) (cl-defgeneric jm_deleteWhere_2 (this p1 p2)))
(cl-defmethod jm_deleteWhere_2 ((this UserEntityInterface) l_key l_value)
  (JR.throw (JR.newException "AbstractMethodError" "deleteWhere")))

    
(unless (fboundp 'jm_insert_1) (cl-defgeneric jm_insert_1 (this p1)))
(cl-defmethod jm_insert_1 ((this UserEntityInterface) l_values)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this UserEntityInterface) l_userName l_updatedValues)
  (JR.throw (JR.newException "AbstractMethodError" "update")))
(JR.inheritStatics "UserEntityInterface" "BasicDataTableInterface")


(JR.classPackage "UserEntityInterface" "org.allbinary.data.tables.user")

