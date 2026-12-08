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
;;;; package org.allbinary.business.context.modules.storefront

(defclass StoreFrontInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontInterface) (quote (TableMappingInterface )))

(defun StoreFrontInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontInterface)))
    (StoreFrontInterface.jinit_0 this)
    this))

(defun StoreFrontInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isNameValid_0) (cl-defgeneric jm_isNameValid_0 (this)))
(cl-defmethod jm_isNameValid_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isNameValid")))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))

    
(unless (fboundp 'jm_nameValidationInfo_0) (cl-defgeneric jm_nameValidationInfo_0 (this)))
(cl-defmethod jm_nameValidationInfo_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "nameValidationInfo")))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "validationInfo")))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHtmlPath")))

    
(unless (fboundp 'jm_getCurrentHostName_0) (cl-defgeneric jm_getCurrentHostName_0 (this)))
(cl-defmethod jm_getCurrentHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentHostName")))

    
(unless (fboundp 'jm_getCurrentHostNamePath_0) (cl-defgeneric jm_getCurrentHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentHostNamePath")))

    
(unless (fboundp 'jm_getCurrentHomeHostName_0) (cl-defgeneric jm_getCurrentHomeHostName_0 (this)))
(cl-defmethod jm_getCurrentHomeHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentHomeHostName")))

    
(unless (fboundp 'jm_getCurrentHomeHostNamePath_0) (cl-defgeneric jm_getCurrentHomeHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHomeHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentHomeHostNamePath")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getBasketName_0) (cl-defgeneric jm_getBasketName_0 (this)))
(cl-defmethod jm_getBasketName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBasketName")))

    
(unless (fboundp 'jm_getHomeHostName_0) (cl-defgeneric jm_getHomeHostName_0 (this)))
(cl-defmethod jm_getHomeHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHomeHostName")))

    
(unless (fboundp 'jm_getHomeHostNamePath_0) (cl-defgeneric jm_getHomeHostNamePath_0 (this)))
(cl-defmethod jm_getHomeHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHomeHostNamePath")))

    
(unless (fboundp 'jm_getHostName_0) (cl-defgeneric jm_getHostName_0 (this)))
(cl-defmethod jm_getHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHostName")))

    
(unless (fboundp 'jm_getHostNamePath_0) (cl-defgeneric jm_getHostNamePath_0 (this)))
(cl-defmethod jm_getHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHostNamePath")))

    
(unless (fboundp 'jm_getTestHomeHostName_0) (cl-defgeneric jm_getTestHomeHostName_0 (this)))
(cl-defmethod jm_getTestHomeHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHomeHostName")))

    
(unless (fboundp 'jm_getTestHomeHostNamePath_0) (cl-defgeneric jm_getTestHomeHostNamePath_0 (this)))
(cl-defmethod jm_getTestHomeHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHomeHostNamePath")))

    
(unless (fboundp 'jm_getTestHostName_0) (cl-defgeneric jm_getTestHostName_0 (this)))
(cl-defmethod jm_getTestHostName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHostName")))

    
(unless (fboundp 'jm_getTestHostNamePath_0) (cl-defgeneric jm_getTestHostNamePath_0 (this)))
(cl-defmethod jm_getTestHostNamePath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestHostNamePath")))

    
(unless (fboundp 'jm_getStaticPath_0) (cl-defgeneric jm_getStaticPath_0 (this)))
(cl-defmethod jm_getStaticPath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStaticPath")))

    
(unless (fboundp 'jm_getCategoryPath_0) (cl-defgeneric jm_getCategoryPath_0 (this)))
(cl-defmethod jm_getCategoryPath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCategoryPath")))

    
(unless (fboundp 'jm_getSubStores_0) (cl-defgeneric jm_getSubStores_0 (this)))
(cl-defmethod jm_getSubStores_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSubStores")))

    
(unless (fboundp 'jm_getTagLocation_0) (cl-defgeneric jm_getTagLocation_0 (this)))
(cl-defmethod jm_getTagLocation_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTagLocation")))

    
(unless (fboundp 'jm_getPackageLocation_0) (cl-defgeneric jm_getPackageLocation_0 (this)))
(cl-defmethod jm_getPackageLocation_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPackageLocation")))

    
(unless (fboundp 'jm_getInventoryControl_0) (cl-defgeneric jm_getInventoryControl_0 (this)))
(cl-defmethod jm_getInventoryControl_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInventoryControl")))

    
(unless (fboundp 'jm_getContextConfigurationInterface_0) (cl-defgeneric jm_getContextConfigurationInterface_0 (this)))
(cl-defmethod jm_getContextConfigurationInterface_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getContextConfigurationInterface")))

    
(unless (fboundp 'jm_setContextConfigurationInterface_1) (cl-defgeneric jm_setContextConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setContextConfigurationInterface_1 ((this StoreFrontInterface) l_contextConfigurationInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setContextConfigurationInterface")))

    
(unless (fboundp 'jm_getFtp_0) (cl-defgeneric jm_getFtp_0 (this)))
(cl-defmethod jm_getFtp_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFtp")))

    
(unless (fboundp 'jm_getFtpPath_0) (cl-defgeneric jm_getFtpPath_0 (this)))
(cl-defmethod jm_getFtpPath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFtpPath")))

    
(unless (fboundp 'jm_getFtpUserName_0) (cl-defgeneric jm_getFtpUserName_0 (this)))
(cl-defmethod jm_getFtpUserName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFtpUserName")))

    
(unless (fboundp 'jm_getFtpPassword_0) (cl-defgeneric jm_getFtpPassword_0 (this)))
(cl-defmethod jm_getFtpPassword_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFtpPassword")))

    
(unless (fboundp 'jm_getTestFtp_0) (cl-defgeneric jm_getTestFtp_0 (this)))
(cl-defmethod jm_getTestFtp_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestFtp")))

    
(unless (fboundp 'jm_getTestFtpPath_0) (cl-defgeneric jm_getTestFtpPath_0 (this)))
(cl-defmethod jm_getTestFtpPath_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestFtpPath")))

    
(unless (fboundp 'jm_getTestFtpUserName_0) (cl-defgeneric jm_getTestFtpUserName_0 (this)))
(cl-defmethod jm_getTestFtpUserName_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestFtpUserName")))

    
(unless (fboundp 'jm_getTestFtpPassword_0) (cl-defgeneric jm_getTestFtpPassword_0 (this)))
(cl-defmethod jm_getTestFtpPassword_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestFtpPassword")))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeCreated")))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this StoreFrontInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastModified")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setBasketName_1) (cl-defgeneric jm_setBasketName_1 (this p1)))
(cl-defmethod jm_setBasketName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setBasketName")))

    
(unless (fboundp 'jm_setHomeHostName_1) (cl-defgeneric jm_setHomeHostName_1 (this p1)))
(cl-defmethod jm_setHomeHostName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setHomeHostName")))

    
(unless (fboundp 'jm_setHomeHostNamePath_1) (cl-defgeneric jm_setHomeHostNamePath_1 (this p1)))
(cl-defmethod jm_setHomeHostNamePath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setHomeHostNamePath")))

    
(unless (fboundp 'jm_setHostName_1) (cl-defgeneric jm_setHostName_1 (this p1)))
(cl-defmethod jm_setHostName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setHostName")))

    
(unless (fboundp 'jm_setHostNamePath_1) (cl-defgeneric jm_setHostNamePath_1 (this p1)))
(cl-defmethod jm_setHostNamePath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setHostNamePath")))

    
(unless (fboundp 'jm_setTestHomeHostName_1) (cl-defgeneric jm_setTestHomeHostName_1 (this p1)))
(cl-defmethod jm_setTestHomeHostName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestHomeHostName")))

    
(unless (fboundp 'jm_setTestHomeHostNamePath_1) (cl-defgeneric jm_setTestHomeHostNamePath_1 (this p1)))
(cl-defmethod jm_setTestHomeHostNamePath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestHomeHostNamePath")))

    
(unless (fboundp 'jm_setTestHostName_1) (cl-defgeneric jm_setTestHostName_1 (this p1)))
(cl-defmethod jm_setTestHostName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestHostName")))

    
(unless (fboundp 'jm_setTestHostNamePath_1) (cl-defgeneric jm_setTestHostNamePath_1 (this p1)))
(cl-defmethod jm_setTestHostNamePath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestHostNamePath")))

    
(unless (fboundp 'jm_setImagePath_1) (cl-defgeneric jm_setImagePath_1 (this p1)))
(cl-defmethod jm_setImagePath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setImagePath")))

    
(unless (fboundp 'jm_setStaticPath_1) (cl-defgeneric jm_setStaticPath_1 (this p1)))
(cl-defmethod jm_setStaticPath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStaticPath")))

    
(unless (fboundp 'jm_setCategoryPath_1) (cl-defgeneric jm_setCategoryPath_1 (this p1)))
(cl-defmethod jm_setCategoryPath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setCategoryPath")))

    
(unless (fboundp 'jm_setPackageLocation_1) (cl-defgeneric jm_setPackageLocation_1 (this p1)))
(cl-defmethod jm_setPackageLocation_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPackageLocation")))

    
(unless (fboundp 'jm_setInventoryControl_1) (cl-defgeneric jm_setInventoryControl_1 (this p1)))
(cl-defmethod jm_setInventoryControl_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setInventoryControl")))

    
(unless (fboundp 'jm_setFtp_1) (cl-defgeneric jm_setFtp_1 (this p1)))
(cl-defmethod jm_setFtp_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFtp")))

    
(unless (fboundp 'jm_setFtpPath_1) (cl-defgeneric jm_setFtpPath_1 (this p1)))
(cl-defmethod jm_setFtpPath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFtpPath")))

    
(unless (fboundp 'jm_setFtpUserName_1) (cl-defgeneric jm_setFtpUserName_1 (this p1)))
(cl-defmethod jm_setFtpUserName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFtpUserName")))

    
(unless (fboundp 'jm_setFtpPassword_1) (cl-defgeneric jm_setFtpPassword_1 (this p1)))
(cl-defmethod jm_setFtpPassword_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setFtpPassword")))

    
(unless (fboundp 'jm_setTestFtp_1) (cl-defgeneric jm_setTestFtp_1 (this p1)))
(cl-defmethod jm_setTestFtp_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestFtp")))

    
(unless (fboundp 'jm_setTestFtpPath_1) (cl-defgeneric jm_setTestFtpPath_1 (this p1)))
(cl-defmethod jm_setTestFtpPath_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestFtpPath")))

    
(unless (fboundp 'jm_setTestFtpUserName_1) (cl-defgeneric jm_setTestFtpUserName_1 (this p1)))
(cl-defmethod jm_setTestFtpUserName_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestFtpUserName")))

    
(unless (fboundp 'jm_setTestFtpPassword_1) (cl-defgeneric jm_setTestFtpPassword_1 (this p1)))
(cl-defmethod jm_setTestFtpPassword_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestFtpPassword")))

    
(unless (fboundp 'jm_setTimeCreated_1) (cl-defgeneric jm_setTimeCreated_1 (this p1)))
(cl-defmethod jm_setTimeCreated_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeCreated")))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this StoreFrontInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setLastModified")))

    
(unless (fboundp 'jm_install_2) (cl-defgeneric jm_install_2 (this p1 p2)))
(cl-defmethod jm_install_2 ((this StoreFrontInterface) l_current l_total)
  (JR.throw (JR.newException "AbstractMethodError" "install")))
(JR.inheritStatics "StoreFrontInterface" "TableMappingInterface")


(JR.classPackage "StoreFrontInterface" "org.allbinary.business.context.modules.storefront")

