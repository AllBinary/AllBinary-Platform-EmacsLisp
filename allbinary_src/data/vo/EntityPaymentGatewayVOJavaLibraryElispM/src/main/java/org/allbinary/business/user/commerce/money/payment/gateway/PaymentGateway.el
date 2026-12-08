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

(defclass PaymentGateway (JObject)
  ((f_storeName :initform nil)
   (f_name :initform nil)
   (f_enable :initform nil)
   (f_paymentMethod :initform nil)
   (f_mode :initform nil)
   (f_testProtocol :initform nil)
   (f_testServer :initform nil)
   (f_testPort :initform nil)
   (f_testPath :initform nil)
   (f_serverProtocol :initform nil)
   (f_server :initform nil)
   (f_serverPort :initform nil)
   (f_serverPath :initform nil)
   (f_timeout :initform nil)
   (f_userName :initform nil)
   (f_password :initform nil)
   (f_proxyProtocol :initform nil)
   (f_proxyServer :initform nil)
   (f_proxyPort :initform nil)
   (f_proxyPath :initform nil)
   (f_proxyUserName :initform nil)
   (f_proxyPassword :initform nil)
   (f_proxyTimeout :initform nil)
   (f_special1 :initform nil)
   (f_special2 :initform nil)
   (f_special3 :initform nil)
   (f_special4 :initform nil)
   (f_special5 :initform nil)
   (f_special6 :initform nil)
   (f_special7 :initform nil)
   (f_special8 :initform nil)
   (f_special9 :initform nil)
   (f_lastModified :initform nil)
   (f_timeEntered :initform nil)))

(JR.registerInterfaces (quote PaymentGateway) (quote (PaymentGatewayInterface )))

    
(defun PaymentGateway.jnew_1 (l_hashMap)
  (let ((this (make-instance 'PaymentGateway)))
    (PaymentGateway.jinit_1 this l_hashMap)
    this))

(defun PaymentGateway.jinit_1 (this l_hashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this PaymentGateway) l_hashMap)
  (let (l_stringUtil l_empty)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_empty (slot-value l_stringUtil 'f_EMPTY_STRING))
        (setf (JR.lexicalField this 'f_storeName) (jm_get_1 l_hashMap (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME))))
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_NAME))))
        (setf (JR.lexicalField this 'f_enable) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE)))))
        (setf (JR.lexicalField this 'f_paymentMethod) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (PaymentData.jstatic_METHOD)))))
        (setf (JR.lexicalField this 'f_mode) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_MODE)))))
        (setf (JR.lexicalField this 'f_testProtocol) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)))))
        (setf (JR.lexicalField this 'f_testServer) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)))))
        (setf (JR.lexicalField this 'f_testPort) (jm_getNonNull_1 l_stringUtil (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_TESTPORT)))))
        (setf (JR.lexicalField this 'f_testPath) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_TESTPATH))))
        (if (null (JR.lexicalField this 'f_testPath))
            (progn
            (setf (JR.lexicalField this 'f_testPath) l_empty)))
        (setf (JR.lexicalField this 'f_serverProtocol) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL))))
        (if (null (JR.lexicalField this 'f_serverProtocol))
            (progn
            (setf (JR.lexicalField this 'f_serverProtocol) l_empty)))
        (setf (JR.lexicalField this 'f_server) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SERVER))))
        (if (null (JR.lexicalField this 'f_server))
            (progn
            (setf (JR.lexicalField this 'f_server) l_empty)))
        (setf (JR.lexicalField this 'f_serverPort) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPORT))))
        (if (null (JR.lexicalField this 'f_serverPort))
            (progn
            (setf (JR.lexicalField this 'f_serverPort) l_empty)))
        (setf (JR.lexicalField this 'f_serverPath) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPATH))))
        (if (null (JR.lexicalField this 'f_serverPath))
            (progn
            (setf (JR.lexicalField this 'f_serverPath) l_empty)))
        (setf (JR.lexicalField this 'f_userName) (jm_get_1 l_hashMap (JR.toString (UserData.jstatic_USERNAME))))
        (if (null (JR.lexicalField this 'f_userName))
            (progn
            (setf (JR.lexicalField this 'f_userName) l_empty)))
        (setf (JR.lexicalField this 'f_password) (jm_get_1 l_hashMap (JR.toString (UserData.jstatic_PASSWORD))))
        (if (null (JR.lexicalField this 'f_password))
            (progn
            (setf (JR.lexicalField this 'f_password) l_empty)))
        (setf (JR.lexicalField this 'f_timeout) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_TIMEOUT))))
        (if (null (JR.lexicalField this 'f_timeout))
            (progn
            (setf (JR.lexicalField this 'f_timeout) l_empty)))
        (setf (JR.lexicalField this 'f_proxyProtocol) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL))))
        (if (null (JR.lexicalField this 'f_proxyProtocol))
            (progn
            (setf (JR.lexicalField this 'f_proxyProtocol) l_empty)))
        (setf (JR.lexicalField this 'f_proxyServer) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER))))
        (if (null (JR.lexicalField this 'f_proxyServer))
            (progn
            (setf (JR.lexicalField this 'f_proxyServer) l_empty)))
        (setf (JR.lexicalField this 'f_proxyPort) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPORT))))
        (if (null (JR.lexicalField this 'f_proxyPort))
            (progn
            (setf (JR.lexicalField this 'f_proxyPort) l_empty)))
        (setf (JR.lexicalField this 'f_proxyPath) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPATH))))
        (if (null (JR.lexicalField this 'f_proxyPath))
            (progn
            (setf (JR.lexicalField this 'f_proxyPath) l_empty)))
        (setf (JR.lexicalField this 'f_proxyUserName) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME))))
        (if (null (JR.lexicalField this 'f_proxyUserName))
            (progn
            (setf (JR.lexicalField this 'f_proxyUserName) l_empty)))
        (setf (JR.lexicalField this 'f_proxyPassword) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD))))
        (if (null (JR.lexicalField this 'f_proxyPassword))
            (progn
            (setf (JR.lexicalField this 'f_proxyPassword) l_empty)))
        (setf (JR.lexicalField this 'f_proxyTimeout) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT))))
        (if (null (JR.lexicalField this 'f_proxyTimeout))
            (progn
            (setf (JR.lexicalField this 'f_proxyTimeout) l_empty)))
        (setf (JR.lexicalField this 'f_special1) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL1))))
        (if (null (JR.lexicalField this 'f_special1))
            (progn
            (setf (JR.lexicalField this 'f_special1) l_empty)))
        (setf (JR.lexicalField this 'f_special2) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL2))))
        (if (null (JR.lexicalField this 'f_special2))
            (progn
            (setf (JR.lexicalField this 'f_special2) l_empty)))
        (setf (JR.lexicalField this 'f_special3) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL3))))
        (if (null (JR.lexicalField this 'f_special3))
            (progn
            (setf (JR.lexicalField this 'f_special3) l_empty)))
        (setf (JR.lexicalField this 'f_special4) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL4))))
        (if (null (JR.lexicalField this 'f_special4))
            (progn
            (setf (JR.lexicalField this 'f_special4) l_empty)))
        (setf (JR.lexicalField this 'f_special5) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL5))))
        (if (null (JR.lexicalField this 'f_special5))
            (progn
            (setf (JR.lexicalField this 'f_special5) l_empty)))
        (setf (JR.lexicalField this 'f_special6) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL6))))
        (if (null (JR.lexicalField this 'f_special6))
            (progn
            (setf (JR.lexicalField this 'f_special6) l_empty)))
        (setf (JR.lexicalField this 'f_special7) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL7))))
        (if (null (JR.lexicalField this 'f_special7))
            (progn
            (setf (JR.lexicalField this 'f_special7) l_empty)))
        (setf (JR.lexicalField this 'f_special8) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL8))))
        (if (null (JR.lexicalField this 'f_special8))
            (progn
            (setf (JR.lexicalField this 'f_special8) l_empty)))
        (setf (JR.lexicalField this 'f_special9) (jm_get_1 l_hashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL9))))
        (if (null (JR.lexicalField this 'f_special9))
            (progn
            (setf (JR.lexicalField this 'f_special9) l_empty)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_get_1 l_hashMap (JR.toString (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))
        (if (null (JR.lexicalField this 'f_lastModified))
            (progn
            (setf (JR.lexicalField this 'f_lastModified) l_empty)))
        (setf (JR.lexicalField this 'f_timeEntered) (jm_get_1 l_hashMap (JR.toString (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED))))
        (if (null (JR.lexicalField this 'f_timeEntered))
            (progn
            (setf (JR.lexicalField this 'f_timeEntered) l_empty))))))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeName)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getEnable_0) (cl-defgeneric jm_getEnable_0 (this)))
(cl-defmethod jm_getEnable_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_enable)))))

    
(unless (fboundp 'jm_getPaymentMethod_0) (cl-defgeneric jm_getPaymentMethod_0 (this)))
(cl-defmethod jm_getPaymentMethod_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paymentMethod)))))

    
(unless (fboundp 'jm_getMode_0) (cl-defgeneric jm_getMode_0 (this)))
(cl-defmethod jm_getMode_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mode)))))

    
(unless (fboundp 'jm_getTestProtocol_0) (cl-defgeneric jm_getTestProtocol_0 (this)))
(cl-defmethod jm_getTestProtocol_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testProtocol)))))

    
(unless (fboundp 'jm_getTestServer_0) (cl-defgeneric jm_getTestServer_0 (this)))
(cl-defmethod jm_getTestServer_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testServer)))))

    
(unless (fboundp 'jm_getTestPort_0) (cl-defgeneric jm_getTestPort_0 (this)))
(cl-defmethod jm_getTestPort_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testPort)))))

    
(unless (fboundp 'jm_getTestPath_0) (cl-defgeneric jm_getTestPath_0 (this)))
(cl-defmethod jm_getTestPath_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testPath)))))

    
(unless (fboundp 'jm_getServerProtocol_0) (cl-defgeneric jm_getServerProtocol_0 (this)))
(cl-defmethod jm_getServerProtocol_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serverProtocol)))))

    
(unless (fboundp 'jm_getServer_0) (cl-defgeneric jm_getServer_0 (this)))
(cl-defmethod jm_getServer_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_server)))))

    
(unless (fboundp 'jm_getServerPort_0) (cl-defgeneric jm_getServerPort_0 (this)))
(cl-defmethod jm_getServerPort_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serverPort)))))

    
(unless (fboundp 'jm_getServerPath_0) (cl-defgeneric jm_getServerPath_0 (this)))
(cl-defmethod jm_getServerPath_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_serverPath)))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getPassword_0) (cl-defgeneric jm_getPassword_0 (this)))
(cl-defmethod jm_getPassword_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_password)))))

    
(unless (fboundp 'jm_getProxyProtocol_0) (cl-defgeneric jm_getProxyProtocol_0 (this)))
(cl-defmethod jm_getProxyProtocol_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyProtocol)))))

    
(unless (fboundp 'jm_getProxyServer_0) (cl-defgeneric jm_getProxyServer_0 (this)))
(cl-defmethod jm_getProxyServer_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyServer)))))

    
(unless (fboundp 'jm_getProxyPath_0) (cl-defgeneric jm_getProxyPath_0 (this)))
(cl-defmethod jm_getProxyPath_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyPath)))))

    
(unless (fboundp 'jm_getProxyPort_0) (cl-defgeneric jm_getProxyPort_0 (this)))
(cl-defmethod jm_getProxyPort_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyPort)))))

    
(unless (fboundp 'jm_getProxyUserName_0) (cl-defgeneric jm_getProxyUserName_0 (this)))
(cl-defmethod jm_getProxyUserName_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyUserName)))))

    
(unless (fboundp 'jm_getProxyPassword_0) (cl-defgeneric jm_getProxyPassword_0 (this)))
(cl-defmethod jm_getProxyPassword_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyPassword)))))

    
(unless (fboundp 'jm_getTimeout_0) (cl-defgeneric jm_getTimeout_0 (this)))
(cl-defmethod jm_getTimeout_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeout)))))

    
(unless (fboundp 'jm_getProxyTimeout_0) (cl-defgeneric jm_getProxyTimeout_0 (this)))
(cl-defmethod jm_getProxyTimeout_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_proxyTimeout)))))

    
(unless (fboundp 'jm_getSpecial1_0) (cl-defgeneric jm_getSpecial1_0 (this)))
(cl-defmethod jm_getSpecial1_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special1)))))

    
(unless (fboundp 'jm_getSpecial2_0) (cl-defgeneric jm_getSpecial2_0 (this)))
(cl-defmethod jm_getSpecial2_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special2)))))

    
(unless (fboundp 'jm_getSpecial3_0) (cl-defgeneric jm_getSpecial3_0 (this)))
(cl-defmethod jm_getSpecial3_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special3)))))

    
(unless (fboundp 'jm_getSpecial4_0) (cl-defgeneric jm_getSpecial4_0 (this)))
(cl-defmethod jm_getSpecial4_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special4)))))

    
(unless (fboundp 'jm_getSpecial5_0) (cl-defgeneric jm_getSpecial5_0 (this)))
(cl-defmethod jm_getSpecial5_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special5)))))

    
(unless (fboundp 'jm_getSpecial6_0) (cl-defgeneric jm_getSpecial6_0 (this)))
(cl-defmethod jm_getSpecial6_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special6)))))

    
(unless (fboundp 'jm_getSpecial7_0) (cl-defgeneric jm_getSpecial7_0 (this)))
(cl-defmethod jm_getSpecial7_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special7)))))

    
(unless (fboundp 'jm_getSpecial8_0) (cl-defgeneric jm_getSpecial8_0 (this)))
(cl-defmethod jm_getSpecial8_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special8)))))

    
(unless (fboundp 'jm_getSpecial9_0) (cl-defgeneric jm_getSpecial9_0 (this)))
(cl-defmethod jm_getSpecial9_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_special9)))))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastModified)))))

    
(unless (fboundp 'jm_getTimeEntered_0) (cl-defgeneric jm_getTimeEntered_0 (this)))
(cl-defmethod jm_getTimeEntered_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeEntered)))))

    
(unless (fboundp 'jm_setEnable_1) (cl-defgeneric jm_setEnable_1 (this p1)))
(cl-defmethod jm_setEnable_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_enable) l_value))))

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) l_value))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setPaymentMethod_1) (cl-defgeneric jm_setPaymentMethod_1 (this p1)))
(cl-defmethod jm_setPaymentMethod_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paymentMethod) l_value))))

    
(unless (fboundp 'jm_setMode_1) (cl-defgeneric jm_setMode_1 (this p1)))
(cl-defmethod jm_setMode_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mode) l_value))))

    
(unless (fboundp 'jm_setTestProtocol_1) (cl-defgeneric jm_setTestProtocol_1 (this p1)))
(cl-defmethod jm_setTestProtocol_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testProtocol) l_value))))

    
(unless (fboundp 'jm_setTestServer_1) (cl-defgeneric jm_setTestServer_1 (this p1)))
(cl-defmethod jm_setTestServer_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testServer) l_value))))

    
(unless (fboundp 'jm_setTestPort_1) (cl-defgeneric jm_setTestPort_1 (this p1)))
(cl-defmethod jm_setTestPort_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testPort) l_value))))

    
(unless (fboundp 'jm_setTestPath_1) (cl-defgeneric jm_setTestPath_1 (this p1)))
(cl-defmethod jm_setTestPath_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testPath) l_value))))

    
(unless (fboundp 'jm_setServerProtocol_1) (cl-defgeneric jm_setServerProtocol_1 (this p1)))
(cl-defmethod jm_setServerProtocol_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serverProtocol) l_value))))

    
(unless (fboundp 'jm_setServer_1) (cl-defgeneric jm_setServer_1 (this p1)))
(cl-defmethod jm_setServer_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_server) l_value))))

    
(unless (fboundp 'jm_setServerPort_1) (cl-defgeneric jm_setServerPort_1 (this p1)))
(cl-defmethod jm_setServerPort_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serverPort) l_value))))

    
(unless (fboundp 'jm_setServerPath_1) (cl-defgeneric jm_setServerPath_1 (this p1)))
(cl-defmethod jm_setServerPath_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_serverPath) l_value))))

    
(unless (fboundp 'jm_setTimeout_1) (cl-defgeneric jm_setTimeout_1 (this p1)))
(cl-defmethod jm_setTimeout_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeout) l_value))))

    
(unless (fboundp 'jm_setUserName_1) (cl-defgeneric jm_setUserName_1 (this p1)))
(cl-defmethod jm_setUserName_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_userName) l_value))))

    
(unless (fboundp 'jm_setPassword_1) (cl-defgeneric jm_setPassword_1 (this p1)))
(cl-defmethod jm_setPassword_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_password) l_value))))

    
(unless (fboundp 'jm_setProxyProtocol_1) (cl-defgeneric jm_setProxyProtocol_1 (this p1)))
(cl-defmethod jm_setProxyProtocol_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyProtocol) l_value))))

    
(unless (fboundp 'jm_setProxyServer_1) (cl-defgeneric jm_setProxyServer_1 (this p1)))
(cl-defmethod jm_setProxyServer_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyServer) l_value))))

    
(unless (fboundp 'jm_setProxyPort_1) (cl-defgeneric jm_setProxyPort_1 (this p1)))
(cl-defmethod jm_setProxyPort_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyPort) l_value))))

    
(unless (fboundp 'jm_setProxyPath_1) (cl-defgeneric jm_setProxyPath_1 (this p1)))
(cl-defmethod jm_setProxyPath_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyPath) l_value))))

    
(unless (fboundp 'jm_setProxyUserName_1) (cl-defgeneric jm_setProxyUserName_1 (this p1)))
(cl-defmethod jm_setProxyUserName_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyUserName) l_value))))

    
(unless (fboundp 'jm_setProxyPassword_1) (cl-defgeneric jm_setProxyPassword_1 (this p1)))
(cl-defmethod jm_setProxyPassword_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyPassword) l_value))))

    
(unless (fboundp 'jm_setProxyTimeout_1) (cl-defgeneric jm_setProxyTimeout_1 (this p1)))
(cl-defmethod jm_setProxyTimeout_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_proxyTimeout) l_value))))

    
(unless (fboundp 'jm_setSpecial1_1) (cl-defgeneric jm_setSpecial1_1 (this p1)))
(cl-defmethod jm_setSpecial1_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special1) l_value))))

    
(unless (fboundp 'jm_setSpecial2_1) (cl-defgeneric jm_setSpecial2_1 (this p1)))
(cl-defmethod jm_setSpecial2_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special2) l_value))))

    
(unless (fboundp 'jm_setSpecial3_1) (cl-defgeneric jm_setSpecial3_1 (this p1)))
(cl-defmethod jm_setSpecial3_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special3) l_value))))

    
(unless (fboundp 'jm_setSpecial4_1) (cl-defgeneric jm_setSpecial4_1 (this p1)))
(cl-defmethod jm_setSpecial4_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special4) l_value))))

    
(unless (fboundp 'jm_setSpecial5_1) (cl-defgeneric jm_setSpecial5_1 (this p1)))
(cl-defmethod jm_setSpecial5_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special5) l_value))))

    
(unless (fboundp 'jm_setSpecial6_1) (cl-defgeneric jm_setSpecial6_1 (this p1)))
(cl-defmethod jm_setSpecial6_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special6) l_value))))

    
(unless (fboundp 'jm_setSpecial7_1) (cl-defgeneric jm_setSpecial7_1 (this p1)))
(cl-defmethod jm_setSpecial7_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special7) l_value))))

    
(unless (fboundp 'jm_setSpecial8_1) (cl-defgeneric jm_setSpecial8_1 (this p1)))
(cl-defmethod jm_setSpecial8_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special8) l_value))))

    
(unless (fboundp 'jm_setSpecial9_1) (cl-defgeneric jm_setSpecial9_1 (this p1)))
(cl-defmethod jm_setSpecial9_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special9) l_value))))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastModified) l_value))))

    
(unless (fboundp 'jm_setTimeEntered_1) (cl-defgeneric jm_setTimeEntered_1 (this p1)))
(cl-defmethod jm_setTimeEntered_1 ((this PaymentGateway) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeEntered) l_value))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toHashMap_1 this t)))))

    
(unless (fboundp 'jm_toHashMap_1) (cl-defgeneric jm_toHashMap_1 (this p1)))
(cl-defmethod jm_toHashMap_1 ((this PaymentGateway) l_isEncrypted)
  (let (l_paymentGatewayHashMap l_superCrypt)
    (cl-block jreturn
        (setf l_paymentGatewayHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_paymentGatewayHashMap (slot-value (EntryData.jm_getInstance_0) 'f_ENABLE) (JR.lexicalField this 'f_enable))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) (JR.lexicalField this 'f_storeName))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_NAME)) (jm_getName_0 this))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentData.jstatic_METHOD)) (JR.lexicalField this 'f_paymentMethod))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_MODE)) (JR.lexicalField this 'f_mode))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_TESTPROTOCOL)) (JR.lexicalField this 'f_testProtocol))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_TESTSERVER)) (JR.lexicalField this 'f_testServer))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_TESTPORT)) (JR.lexicalField this 'f_testPort))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_TESTPATH)) (JR.lexicalField this 'f_testPath))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPROTOCOL)) (JR.lexicalField this 'f_serverProtocol))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SERVER)) (JR.lexicalField this 'f_server))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPORT)) (JR.lexicalField this 'f_serverPort))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SERVERPATH)) (JR.lexicalField this 'f_serverPath))
        (if l_isEncrypted
            (progn
            (setf l_superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_USERNAME)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_userName)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_PASSWORD)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_password))))
            (progn
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_USERNAME)) (JR.lexicalField this 'f_userName))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (UserData.jstatic_PASSWORD)) (JR.lexicalField this 'f_password))))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_TIMEOUT)) (JR.lexicalField this 'f_timeout))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPROTOCOL)) (JR.lexicalField this 'f_proxyProtocol))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYSERVER)) (JR.lexicalField this 'f_proxyServer))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPORT)) (JR.lexicalField this 'f_proxyPort))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPATH)) (JR.lexicalField this 'f_proxyPath))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYUSERNAME)) (JR.lexicalField this 'f_proxyUserName))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYPASSWORD)) (JR.lexicalField this 'f_proxyPassword))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_PROXYTIMEOUT)) (JR.lexicalField this 'f_proxyTimeout))
        (if l_isEncrypted
            (progn
            (setf l_superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special1)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special2)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special3)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special4)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special5)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special6)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special7)))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special8))))
            (progn
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL1)) (JR.lexicalField this 'f_special1))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL2)) (JR.lexicalField this 'f_special2))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL3)) (JR.lexicalField this 'f_special3))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL4)) (JR.lexicalField this 'f_special4))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL5)) (JR.lexicalField this 'f_special5))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL6)) (JR.lexicalField this 'f_special6))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL7)) (JR.lexicalField this 'f_special7))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL8)) (JR.lexicalField this 'f_special8))
            (jm_put_2 l_paymentGatewayHashMap (JR.toString (PaymentGatewayData.jstatic_SPECIAL9)) (JR.lexicalField this 'f_special9))))
        (jm_put_2 l_paymentGatewayHashMap (JR.toString (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)) (JR.lexicalField this 'f_lastModified))
        (cl-return-from jreturn l_paymentGatewayHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toVector_1 this t)))))

    
(unless (fboundp 'jm_toVector_1) (cl-defgeneric jm_toVector_1 (this p1)))
(cl-defmethod jm_toVector_1 ((this PaymentGateway) l_isEncrypted)
  (let (l_updateVector l_superCrypt)
    (cl-block jreturn
        (setf l_updateVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_enable))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_storeName))
        (jm_add_1 l_updateVector (jm_getName_0 this))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_paymentMethod))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_mode))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_testProtocol))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_testServer))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_testPort))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_testPath))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_serverProtocol))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_server))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_serverPort))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_serverPath))
        (if l_isEncrypted
            (progn
            (setf l_superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_userName)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_password))))
            (progn
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_userName))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_password))))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_timeout))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyProtocol))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyServer))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyPort))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyPath))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyUserName))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyPassword))
        (jm_add_1 l_updateVector (JR.lexicalField this 'f_proxyTimeout))
        (if l_isEncrypted
            (progn
            (setf l_superCrypt (SuperCrypt.jnew_1 (PaymentGatewayData.jstatic_CRYPTNUM)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special1)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special2)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special3)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special4)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special5)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special6)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special7)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special8)))
            (jm_add_1 l_updateVector (jm_encrypt_1 l_superCrypt (JR.lexicalField this 'f_special9))))
            (progn
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special1))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special2))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special3))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special4))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special5))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special6))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special7))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special8))
            (jm_add_1 l_updateVector (JR.lexicalField this 'f_special9))))
        (cl-return-from jreturn l_updateVector))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this PaymentGateway))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PaymentGatewayPrimaryKey.jnew_2 (jm_getStoreName_0 this) (jm_getName_0 this))))))
(JR.inheritStatics "PaymentGateway" "PaymentGatewayInterface")


(JR.classPackage "PaymentGateway" "org.allbinary.business.user.commerce.money.payment.gateway")

