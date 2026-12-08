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

(defclass UserInterface (JObject)
  ())

(JR.registerInterfaces (quote UserInterface) (quote (TableMappingInterface ValidationInterface )))

(defun UserInterface.jnew_0 ()
  (let ((this (make-instance 'UserInterface)))
    (UserInterface.jinit_0 this)
    this))

(defun UserInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserName")))

    
(unless (fboundp 'jm_setPrefixName_1) (cl-defgeneric jm_setPrefixName_1 (this p1)))
(cl-defmethod jm_setPrefixName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPrefixName")))

    
(unless (fboundp 'jm_setFirstName_1) (cl-defgeneric jm_setFirstName_1 (this p1)))
(cl-defmethod jm_setFirstName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFirstName")))

    
(unless (fboundp 'jm_setLastName_1) (cl-defgeneric jm_setLastName_1 (this p1)))
(cl-defmethod jm_setLastName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setLastName")))

    
(unless (fboundp 'jm_setMiddleName_1) (cl-defgeneric jm_setMiddleName_1 (this p1)))
(cl-defmethod jm_setMiddleName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setMiddleName")))

    
(unless (fboundp 'jm_setSuffixName_1) (cl-defgeneric jm_setSuffixName_1 (this p1)))
(cl-defmethod jm_setSuffixName_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSuffixName")))

    
(unless (fboundp 'jm_setCompany_1) (cl-defgeneric jm_setCompany_1 (this p1)))
(cl-defmethod jm_setCompany_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCompany")))

    
(unless (fboundp 'jm_setPositionAtCompany_1) (cl-defgeneric jm_setPositionAtCompany_1 (this p1)))
(cl-defmethod jm_setPositionAtCompany_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPositionAtCompany")))

    
(unless (fboundp 'jm_setMainEmail_1) (cl-defgeneric jm_setMainEmail_1 (this p1)))
(cl-defmethod jm_setMainEmail_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setMainEmail")))

    
(unless (fboundp 'jm_setSecondaryEmail_1) (cl-defgeneric jm_setSecondaryEmail_1 (this p1)))
(cl-defmethod jm_setSecondaryEmail_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSecondaryEmail")))

    
(unless (fboundp 'jm_setHomePhone_1) (cl-defgeneric jm_setHomePhone_1 (this p1)))
(cl-defmethod jm_setHomePhone_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setHomePhone")))

    
(unless (fboundp 'jm_setCellPhone_1) (cl-defgeneric jm_setCellPhone_1 (this p1)))
(cl-defmethod jm_setCellPhone_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCellPhone")))

    
(unless (fboundp 'jm_setWorkPhone_1) (cl-defgeneric jm_setWorkPhone_1 (this p1)))
(cl-defmethod jm_setWorkPhone_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setWorkPhone")))

    
(unless (fboundp 'jm_setOtherContact_1) (cl-defgeneric jm_setOtherContact_1 (this p1)))
(cl-defmethod jm_setOtherContact_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setOtherContact")))

    
(unless (fboundp 'jm_setElectronicContact_1) (cl-defgeneric jm_setElectronicContact_1 (this p1)))
(cl-defmethod jm_setElectronicContact_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setElectronicContact")))

    
(unless (fboundp 'jm_setFax_1) (cl-defgeneric jm_setFax_1 (this p1)))
(cl-defmethod jm_setFax_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFax")))

    
(unless (fboundp 'jm_setRole_1) (cl-defgeneric jm_setRole_1 (this p1)))
(cl-defmethod jm_setRole_1 ((this UserInterface) l_aRole)
  (JR.throw (JR.newException "AbstractMethodError" "setRole")))

    
(unless (fboundp 'jm_setEncryption_1) (cl-defgeneric jm_setEncryption_1 (this p1)))
(cl-defmethod jm_setEncryption_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setEncryption")))

    
(unless (fboundp 'jm_setSecret_1) (cl-defgeneric jm_setSecret_1 (this p1)))
(cl-defmethod jm_setSecret_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSecret")))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPassword")))

    
(unless (fboundp 'jm_setPermissions_1) (cl-defgeneric jm_setPermissions_1 (this p1)))
(cl-defmethod jm_setPermissions_1 ((this UserInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPermissions")))

    
(unless (fboundp 'jm_enable_0) (cl-defgeneric jm_enable_0 (this)))
(cl-defmethod jm_enable_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "enable")))

    
(unless (fboundp 'jm_setEnable_1) (cl-defgeneric jm_setEnable_1 (this p1)))
(cl-defmethod jm_setEnable_1 ((this UserInterface) l_enable)
  (JR.throw (JR.newException "AbstractMethodError" "setEnable")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_getPrefixName_0) (cl-defgeneric jm_getPrefixName_0 (this)))
(cl-defmethod jm_getPrefixName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPrefixName")))

    
(unless (fboundp 'jm_getFirstName_0) (cl-defgeneric jm_getFirstName_0 (this)))
(cl-defmethod jm_getFirstName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFirstName")))

    
(unless (fboundp 'jm_getLastName_0) (cl-defgeneric jm_getLastName_0 (this)))
(cl-defmethod jm_getLastName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastName")))

    
(unless (fboundp 'jm_getMiddleName_0) (cl-defgeneric jm_getMiddleName_0 (this)))
(cl-defmethod jm_getMiddleName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMiddleName")))

    
(unless (fboundp 'jm_getSuffixName_0) (cl-defgeneric jm_getSuffixName_0 (this)))
(cl-defmethod jm_getSuffixName_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSuffixName")))

    
(unless (fboundp 'jm_getCompany_0) (cl-defgeneric jm_getCompany_0 (this)))
(cl-defmethod jm_getCompany_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCompany")))

    
(unless (fboundp 'jm_getPositionAtCompany_0) (cl-defgeneric jm_getPositionAtCompany_0 (this)))
(cl-defmethod jm_getPositionAtCompany_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPositionAtCompany")))

    
(unless (fboundp 'jm_getMainEmail_0) (cl-defgeneric jm_getMainEmail_0 (this)))
(cl-defmethod jm_getMainEmail_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMainEmail")))

    
(unless (fboundp 'jm_getSecondaryEmail_0) (cl-defgeneric jm_getSecondaryEmail_0 (this)))
(cl-defmethod jm_getSecondaryEmail_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSecondaryEmail")))

    
(unless (fboundp 'jm_getHomePhone_0) (cl-defgeneric jm_getHomePhone_0 (this)))
(cl-defmethod jm_getHomePhone_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHomePhone")))

    
(unless (fboundp 'jm_getCellPhone_0) (cl-defgeneric jm_getCellPhone_0 (this)))
(cl-defmethod jm_getCellPhone_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCellPhone")))

    
(unless (fboundp 'jm_getWorkPhone_0) (cl-defgeneric jm_getWorkPhone_0 (this)))
(cl-defmethod jm_getWorkPhone_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWorkPhone")))

    
(unless (fboundp 'jm_getOtherContact_0) (cl-defgeneric jm_getOtherContact_0 (this)))
(cl-defmethod jm_getOtherContact_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOtherContact")))

    
(unless (fboundp 'jm_getElectronicContact_0) (cl-defgeneric jm_getElectronicContact_0 (this)))
(cl-defmethod jm_getElectronicContact_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getElectronicContact")))

    
(unless (fboundp 'jm_getFax_0) (cl-defgeneric jm_getFax_0 (this)))
(cl-defmethod jm_getFax_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFax")))

    
(unless (fboundp 'jm_getRole_0) (cl-defgeneric jm_getRole_0 (this)))
(cl-defmethod jm_getRole_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRole")))

    
(unless (fboundp 'jm_getEncryption_0) (cl-defgeneric jm_getEncryption_0 (this)))
(cl-defmethod jm_getEncryption_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEncryption")))

    
(unless (fboundp 'jm_getSecret_0) (cl-defgeneric jm_getSecret_0 (this)))
(cl-defmethod jm_getSecret_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSecret")))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPassword")))

    
(unless (fboundp 'jm_getPermissions_0) (cl-defgeneric jm_getPermissions_0 (this)))
(cl-defmethod jm_getPermissions_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPermissions")))

    
(unless (fboundp 'jm_getUserConfigurationInterface_0) (cl-defgeneric jm_getUserConfigurationInterface_0 (this)))
(cl-defmethod jm_getUserConfigurationInterface_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserConfigurationInterface")))

    
(unless (fboundp 'jm_setUserConfigurationInterface_1) (cl-defgeneric jm_setUserConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setUserConfigurationInterface_1 ((this UserInterface) l_userConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setUserConfigurationInterface")))

    
(unless (fboundp 'jm_toPasswordHashMap_0) (cl-defgeneric jm_toPasswordHashMap_0 (this)))
(cl-defmethod jm_toPasswordHashMap_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toPasswordHashMap")))

    
(unless (fboundp 'jm_validateSession_1) (cl-defgeneric jm_validateSession_1 (this p1)))
(cl-defmethod jm_validateSession_1 ((this UserInterface) l_weblisketSession)
  (JR.throw (JR.newException "AbstractMethodError" "validateSession")))

    
(unless (fboundp 'jm_updateSession_1) (cl-defgeneric jm_updateSession_1 (this p1)))
(cl-defmethod jm_updateSession_1 ((this UserInterface) l_weblisketSession)
  (JR.throw (JR.newException "AbstractMethodError" "updateSession")))

    
(unless (fboundp 'jm_isSessionValid_0) (cl-defgeneric jm_isSessionValid_0 (this)))
(cl-defmethod jm_isSessionValid_0 ((this UserInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isSessionValid")))
(JR.inheritStatics "UserInterface" "TableMappingInterface")
(JR.inheritStatics "UserInterface" "ValidationInterface")


(JR.classPackage "UserInterface" "org.allbinary.business.user")

