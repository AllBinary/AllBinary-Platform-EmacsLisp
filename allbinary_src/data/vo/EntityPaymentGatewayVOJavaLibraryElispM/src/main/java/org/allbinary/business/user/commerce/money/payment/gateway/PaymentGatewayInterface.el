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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway

(defclass PaymentGatewayInterface (JObject)
  ())

(JR.registerInterfaces (quote PaymentGatewayInterface) (quote (TableMappingInterface )))

(defun PaymentGatewayInterface.jnew_0 ()
  (let ((this (make-instance 'PaymentGatewayInterface)))
    (PaymentGatewayInterface.jinit_0 this)
    this))

(defun PaymentGatewayInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getEnable_0) (cl-defgeneric jm_getEnable_0 (this)))
(cl-defmethod jm_getEnable_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getEnable")))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreName")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPaymentMethod")))

    
(unless (fboundp 'jm_getMode_0) (cl-defgeneric jm_getMode_0 (this)))
(cl-defmethod jm_getMode_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMode")))

    
(unless (fboundp 'jm_getTestProtocol_0) (cl-defgeneric jm_getTestProtocol_0 (this)))
(cl-defmethod jm_getTestProtocol_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestProtocol")))

    
(unless (fboundp 'jm_getTestServer_0) (cl-defgeneric jm_getTestServer_0 (this)))
(cl-defmethod jm_getTestServer_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestServer")))

    
(unless (fboundp 'jm_getTestPort_0) (cl-defgeneric jm_getTestPort_0 (this)))
(cl-defmethod jm_getTestPort_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestPort")))

    
(unless (fboundp 'jm_getTestPath_0) (cl-defgeneric jm_getTestPath_0 (this)))
(cl-defmethod jm_getTestPath_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTestPath")))

    
(unless (fboundp 'jm_getServerProtocol_0) (cl-defgeneric jm_getServerProtocol_0 (this)))
(cl-defmethod jm_getServerProtocol_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServerProtocol")))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServer")))

    
(unless (fboundp 'jm_getServerPort_0) (cl-defgeneric jm_getServerPort_0 (this)))
(cl-defmethod jm_getServerPort_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServerPort")))

    
(unless (fboundp 'jm_getServerPath_0) (cl-defgeneric jm_getServerPath_0 (this)))
(cl-defmethod jm_getServerPath_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getServerPath")))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getUserName")))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPassword")))

    
(unless (fboundp 'jm_getProxyProtocol_0) (cl-defgeneric jm_getProxyProtocol_0 (this)))
(cl-defmethod jm_getProxyProtocol_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyProtocol")))

    
(unless (fboundp 'jm_getProxyServer_0) (cl-defgeneric jm_getProxyServer_0 (this)))
(cl-defmethod jm_getProxyServer_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyServer")))

    
(unless (fboundp 'jm_getProxyPath_0) (cl-defgeneric jm_getProxyPath_0 (this)))
(cl-defmethod jm_getProxyPath_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyPath")))

    
(unless (fboundp 'jm_getProxyPort_0) (cl-defgeneric jm_getProxyPort_0 (this)))
(cl-defmethod jm_getProxyPort_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyPort")))

    
(unless (fboundp 'jm_getProxyUserName_0) (cl-defgeneric jm_getProxyUserName_0 (this)))
(cl-defmethod jm_getProxyUserName_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyUserName")))

    
(unless (fboundp 'jm_getProxyPassword_0) (cl-defgeneric jm_getProxyPassword_0 (this)))
(cl-defmethod jm_getProxyPassword_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyPassword")))

    
(unless (fboundp 'jm_getTimeout_0) (cl-defgeneric jm_getTimeout_0 (this)))
(cl-defmethod jm_getTimeout_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeout")))

    
(unless (fboundp 'jm_getProxyTimeout_0) (cl-defgeneric jm_getProxyTimeout_0 (this)))
(cl-defmethod jm_getProxyTimeout_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProxyTimeout")))

    
(unless (fboundp 'jm_getSpecial1_0) (cl-defgeneric jm_getSpecial1_0 (this)))
(cl-defmethod jm_getSpecial1_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial1")))

    
(unless (fboundp 'jm_getSpecial2_0) (cl-defgeneric jm_getSpecial2_0 (this)))
(cl-defmethod jm_getSpecial2_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial2")))

    
(unless (fboundp 'jm_getSpecial3_0) (cl-defgeneric jm_getSpecial3_0 (this)))
(cl-defmethod jm_getSpecial3_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial3")))

    
(unless (fboundp 'jm_getSpecial4_0) (cl-defgeneric jm_getSpecial4_0 (this)))
(cl-defmethod jm_getSpecial4_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial4")))

    
(unless (fboundp 'jm_getSpecial5_0) (cl-defgeneric jm_getSpecial5_0 (this)))
(cl-defmethod jm_getSpecial5_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial5")))

    
(unless (fboundp 'jm_getSpecial6_0) (cl-defgeneric jm_getSpecial6_0 (this)))
(cl-defmethod jm_getSpecial6_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial6")))

    
(unless (fboundp 'jm_getSpecial7_0) (cl-defgeneric jm_getSpecial7_0 (this)))
(cl-defmethod jm_getSpecial7_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial7")))

    
(unless (fboundp 'jm_getSpecial8_0) (cl-defgeneric jm_getSpecial8_0 (this)))
(cl-defmethod jm_getSpecial8_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial8")))

    
(unless (fboundp 'jm_getSpecial9_0) (cl-defgeneric jm_getSpecial9_0 (this)))
(cl-defmethod jm_getSpecial9_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getSpecial9")))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLastModified")))

    
(unless (fboundp 'jm_getTimeEntered_0) (cl-defgeneric jm_getTimeEntered_0 (this)))
(cl-defmethod jm_getTimeEntered_0 ((this PaymentGatewayInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTimeEntered")))

    
(unless (fboundp 'jm_setEnable_1) (cl-defgeneric jm_setEnable_1 (this p1)))
(cl-defmethod jm_setEnable_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setEnable")))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreName")))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setName")))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPaymentMethod")))

    
(unless (fboundp 'jm_setMode_1) (cl-defgeneric jm_setMode_1 (this p1)))
(cl-defmethod jm_setMode_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setMode")))

    
(unless (fboundp 'jm_setTestProtocol_1) (cl-defgeneric jm_setTestProtocol_1 (this p1)))
(cl-defmethod jm_setTestProtocol_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestProtocol")))

    
(unless (fboundp 'jm_setTestServer_1) (cl-defgeneric jm_setTestServer_1 (this p1)))
(cl-defmethod jm_setTestServer_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestServer")))

    
(unless (fboundp 'jm_setTestPort_1) (cl-defgeneric jm_setTestPort_1 (this p1)))
(cl-defmethod jm_setTestPort_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestPort")))

    
(unless (fboundp 'jm_setTestPath_1) (cl-defgeneric jm_setTestPath_1 (this p1)))
(cl-defmethod jm_setTestPath_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTestPath")))

    
(unless (fboundp 'jm_setServerProtocol_1) (cl-defgeneric jm_setServerProtocol_1 (this p1)))
(cl-defmethod jm_setServerProtocol_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServerProtocol")))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServer")))

    
(unless (fboundp 'jm_setServerPort_1) (cl-defgeneric jm_setServerPort_1 (this p1)))
(cl-defmethod jm_setServerPort_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServerPort")))

    
(unless (fboundp 'jm_setServerPath_1) (cl-defgeneric jm_setServerPath_1 (this p1)))
(cl-defmethod jm_setServerPath_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setServerPath")))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setUserName")))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setPassword")))

    
(unless (fboundp 'jm_setProxyProtocol_1) (cl-defgeneric jm_setProxyProtocol_1 (this p1)))
(cl-defmethod jm_setProxyProtocol_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyProtocol")))

    
(unless (fboundp 'jm_setProxyServer_1) (cl-defgeneric jm_setProxyServer_1 (this p1)))
(cl-defmethod jm_setProxyServer_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyServer")))

    
(unless (fboundp 'jm_setProxyPath_1) (cl-defgeneric jm_setProxyPath_1 (this p1)))
(cl-defmethod jm_setProxyPath_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyPath")))

    
(unless (fboundp 'jm_setProxyPort_1) (cl-defgeneric jm_setProxyPort_1 (this p1)))
(cl-defmethod jm_setProxyPort_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyPort")))

    
(unless (fboundp 'jm_setProxyUserName_1) (cl-defgeneric jm_setProxyUserName_1 (this p1)))
(cl-defmethod jm_setProxyUserName_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyUserName")))

    
(unless (fboundp 'jm_setProxyPassword_1) (cl-defgeneric jm_setProxyPassword_1 (this p1)))
(cl-defmethod jm_setProxyPassword_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyPassword")))

    
(unless (fboundp 'jm_setTimeout_1) (cl-defgeneric jm_setTimeout_1 (this p1)))
(cl-defmethod jm_setTimeout_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeout")))

    
(unless (fboundp 'jm_setProxyTimeout_1) (cl-defgeneric jm_setProxyTimeout_1 (this p1)))
(cl-defmethod jm_setProxyTimeout_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setProxyTimeout")))

    
(unless (fboundp 'jm_setSpecial1_1) (cl-defgeneric jm_setSpecial1_1 (this p1)))
(cl-defmethod jm_setSpecial1_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial1")))

    
(unless (fboundp 'jm_setSpecial2_1) (cl-defgeneric jm_setSpecial2_1 (this p1)))
(cl-defmethod jm_setSpecial2_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial2")))

    
(unless (fboundp 'jm_setSpecial3_1) (cl-defgeneric jm_setSpecial3_1 (this p1)))
(cl-defmethod jm_setSpecial3_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial3")))

    
(unless (fboundp 'jm_setSpecial4_1) (cl-defgeneric jm_setSpecial4_1 (this p1)))
(cl-defmethod jm_setSpecial4_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial4")))

    
(unless (fboundp 'jm_setSpecial5_1) (cl-defgeneric jm_setSpecial5_1 (this p1)))
(cl-defmethod jm_setSpecial5_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial5")))

    
(unless (fboundp 'jm_setSpecial6_1) (cl-defgeneric jm_setSpecial6_1 (this p1)))
(cl-defmethod jm_setSpecial6_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial6")))

    
(unless (fboundp 'jm_setSpecial7_1) (cl-defgeneric jm_setSpecial7_1 (this p1)))
(cl-defmethod jm_setSpecial7_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial7")))

    
(unless (fboundp 'jm_setSpecial8_1) (cl-defgeneric jm_setSpecial8_1 (this p1)))
(cl-defmethod jm_setSpecial8_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial8")))

    
(unless (fboundp 'jm_setSpecial9_1) (cl-defgeneric jm_setSpecial9_1 (this p1)))
(cl-defmethod jm_setSpecial9_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setSpecial9")))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setLastModified")))

    
(unless (fboundp 'jm_setTimeEntered_1) (cl-defgeneric jm_setTimeEntered_1 (this p1)))
(cl-defmethod jm_setTimeEntered_1 ((this PaymentGatewayInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setTimeEntered")))

    
(unless (fboundp 'jm_toHashMap_1) (cl-defgeneric jm_toHashMap_1 (this p1)))
(cl-defmethod jm_toHashMap_1 ((this PaymentGatewayInterface) l_isEncrypted)
  (JR.throw (JR.newException "AbstractMethodError" "toHashMap")))

    
(unless (fboundp 'jm_toVector_1) (cl-defgeneric jm_toVector_1 (this p1)))
(cl-defmethod jm_toVector_1 ((this PaymentGatewayInterface) l_isEncrypted)
  (JR.throw (JR.newException "AbstractMethodError" "toVector")))
(JR.inheritStatics "PaymentGatewayInterface" "TableMappingInterface")


(JR.classPackage "PaymentGatewayInterface" "org.allbinary.business.user.commerce.money.payment.gateway")

