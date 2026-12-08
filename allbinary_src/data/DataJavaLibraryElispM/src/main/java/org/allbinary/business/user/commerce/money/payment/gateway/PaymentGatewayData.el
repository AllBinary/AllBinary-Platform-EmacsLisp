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

(defclass PaymentGatewayData (JObject)
  ((f_key :initform nil)))

(defvar PaymentGatewayData.jcell_CRYPTNUM :jnone)
(defun PaymentGatewayData.jstatic_CRYPTNUM ()
  (when (eq PaymentGatewayData.jcell_CRYPTNUM :jnone) (setq PaymentGatewayData.jcell_CRYPTNUM 0) (setq PaymentGatewayData.jcell_CRYPTNUM 5))
  PaymentGatewayData.jcell_CRYPTNUM)
(defun PaymentGatewayData.jset_CRYPTNUM (value) (setq PaymentGatewayData.jcell_CRYPTNUM value))
(gv-define-simple-setter PaymentGatewayData.jstatic_CRYPTNUM PaymentGatewayData.jset_CRYPTNUM)

(defvar PaymentGatewayData.jcell_ID :jnone)
(defun PaymentGatewayData.jstatic_ID ()
  (when (eq PaymentGatewayData.jcell_ID :jnone) (setq PaymentGatewayData.jcell_ID nil) (setq PaymentGatewayData.jcell_ID (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_ID")))
  PaymentGatewayData.jcell_ID)
(defun PaymentGatewayData.jset_ID (value) (setq PaymentGatewayData.jcell_ID value))
(gv-define-simple-setter PaymentGatewayData.jstatic_ID PaymentGatewayData.jset_ID)

(defvar PaymentGatewayData.jcell_NAME :jnone)
(defun PaymentGatewayData.jstatic_NAME ()
  (when (eq PaymentGatewayData.jcell_NAME :jnone) (setq PaymentGatewayData.jcell_NAME nil) (setq PaymentGatewayData.jcell_NAME (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_NAME")))
  PaymentGatewayData.jcell_NAME)
(defun PaymentGatewayData.jset_NAME (value) (setq PaymentGatewayData.jcell_NAME value))
(gv-define-simple-setter PaymentGatewayData.jstatic_NAME PaymentGatewayData.jset_NAME)

(defvar PaymentGatewayData.jcell_VALUE :jnone)
(defun PaymentGatewayData.jstatic_VALUE ()
  (when (eq PaymentGatewayData.jcell_VALUE :jnone) (setq PaymentGatewayData.jcell_VALUE nil) (setq PaymentGatewayData.jcell_VALUE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_VALUE")))
  PaymentGatewayData.jcell_VALUE)
(defun PaymentGatewayData.jset_VALUE (value) (setq PaymentGatewayData.jcell_VALUE value))
(gv-define-simple-setter PaymentGatewayData.jstatic_VALUE PaymentGatewayData.jset_VALUE)

(defvar PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE :jnone)
(defun PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE ()
  (when (eq PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE :jnone) (setq PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE nil) (setq PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE")))
  PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)
(defun PaymentGatewayData.jset_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE (value) (setq PaymentGatewayData.jcell_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE PaymentGatewayData.jset_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE)

(defvar PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE :jnone)
(defun PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE ()
  (when (eq PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE :jnone) (setq PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE nil) (setq PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE (PaymentGatewayData.jnew_1 "PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE")))
  PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)
(defun PaymentGatewayData.jset_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE (value) (setq PaymentGatewayData.jcell_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE PaymentGatewayData.jset_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE)

(defvar PaymentGatewayData.jcell_MODE :jnone)
(defun PaymentGatewayData.jstatic_MODE ()
  (when (eq PaymentGatewayData.jcell_MODE :jnone) (setq PaymentGatewayData.jcell_MODE nil) (setq PaymentGatewayData.jcell_MODE (PaymentGatewayData.jnew_1 "MODE")))
  PaymentGatewayData.jcell_MODE)
(defun PaymentGatewayData.jset_MODE (value) (setq PaymentGatewayData.jcell_MODE value))
(gv-define-simple-setter PaymentGatewayData.jstatic_MODE PaymentGatewayData.jset_MODE)

(defvar PaymentGatewayData.jcell_SERVERPROTOCOL :jnone)
(defun PaymentGatewayData.jstatic_SERVERPROTOCOL ()
  (when (eq PaymentGatewayData.jcell_SERVERPROTOCOL :jnone) (setq PaymentGatewayData.jcell_SERVERPROTOCOL nil) (setq PaymentGatewayData.jcell_SERVERPROTOCOL (PaymentGatewayData.jnew_1 "SERVERPROTOCOL")))
  PaymentGatewayData.jcell_SERVERPROTOCOL)
(defun PaymentGatewayData.jset_SERVERPROTOCOL (value) (setq PaymentGatewayData.jcell_SERVERPROTOCOL value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SERVERPROTOCOL PaymentGatewayData.jset_SERVERPROTOCOL)

(defvar PaymentGatewayData.jcell_SERVER :jnone)
(defun PaymentGatewayData.jstatic_SERVER ()
  (when (eq PaymentGatewayData.jcell_SERVER :jnone) (setq PaymentGatewayData.jcell_SERVER nil) (setq PaymentGatewayData.jcell_SERVER (PaymentGatewayData.jnew_1 "SERVER")))
  PaymentGatewayData.jcell_SERVER)
(defun PaymentGatewayData.jset_SERVER (value) (setq PaymentGatewayData.jcell_SERVER value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SERVER PaymentGatewayData.jset_SERVER)

(defvar PaymentGatewayData.jcell_SERVERPORT :jnone)
(defun PaymentGatewayData.jstatic_SERVERPORT ()
  (when (eq PaymentGatewayData.jcell_SERVERPORT :jnone) (setq PaymentGatewayData.jcell_SERVERPORT nil) (setq PaymentGatewayData.jcell_SERVERPORT (PaymentGatewayData.jnew_1 "SERVERPORT")))
  PaymentGatewayData.jcell_SERVERPORT)
(defun PaymentGatewayData.jset_SERVERPORT (value) (setq PaymentGatewayData.jcell_SERVERPORT value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SERVERPORT PaymentGatewayData.jset_SERVERPORT)

(defvar PaymentGatewayData.jcell_SERVERPATH :jnone)
(defun PaymentGatewayData.jstatic_SERVERPATH ()
  (when (eq PaymentGatewayData.jcell_SERVERPATH :jnone) (setq PaymentGatewayData.jcell_SERVERPATH nil) (setq PaymentGatewayData.jcell_SERVERPATH (PaymentGatewayData.jnew_1 "SERVERPATH")))
  PaymentGatewayData.jcell_SERVERPATH)
(defun PaymentGatewayData.jset_SERVERPATH (value) (setq PaymentGatewayData.jcell_SERVERPATH value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SERVERPATH PaymentGatewayData.jset_SERVERPATH)

(defvar PaymentGatewayData.jcell_TESTPROTOCOL :jnone)
(defun PaymentGatewayData.jstatic_TESTPROTOCOL ()
  (when (eq PaymentGatewayData.jcell_TESTPROTOCOL :jnone) (setq PaymentGatewayData.jcell_TESTPROTOCOL nil) (setq PaymentGatewayData.jcell_TESTPROTOCOL (PaymentGatewayData.jnew_1 "TESTSERVERPROTOCOL")))
  PaymentGatewayData.jcell_TESTPROTOCOL)
(defun PaymentGatewayData.jset_TESTPROTOCOL (value) (setq PaymentGatewayData.jcell_TESTPROTOCOL value))
(gv-define-simple-setter PaymentGatewayData.jstatic_TESTPROTOCOL PaymentGatewayData.jset_TESTPROTOCOL)

(defvar PaymentGatewayData.jcell_TESTSERVER :jnone)
(defun PaymentGatewayData.jstatic_TESTSERVER ()
  (when (eq PaymentGatewayData.jcell_TESTSERVER :jnone) (setq PaymentGatewayData.jcell_TESTSERVER nil) (setq PaymentGatewayData.jcell_TESTSERVER (PaymentGatewayData.jnew_1 "TESTSERVER")))
  PaymentGatewayData.jcell_TESTSERVER)
(defun PaymentGatewayData.jset_TESTSERVER (value) (setq PaymentGatewayData.jcell_TESTSERVER value))
(gv-define-simple-setter PaymentGatewayData.jstatic_TESTSERVER PaymentGatewayData.jset_TESTSERVER)

(defvar PaymentGatewayData.jcell_TESTPORT :jnone)
(defun PaymentGatewayData.jstatic_TESTPORT ()
  (when (eq PaymentGatewayData.jcell_TESTPORT :jnone) (setq PaymentGatewayData.jcell_TESTPORT nil) (setq PaymentGatewayData.jcell_TESTPORT (PaymentGatewayData.jnew_1 "TESTPORT")))
  PaymentGatewayData.jcell_TESTPORT)
(defun PaymentGatewayData.jset_TESTPORT (value) (setq PaymentGatewayData.jcell_TESTPORT value))
(gv-define-simple-setter PaymentGatewayData.jstatic_TESTPORT PaymentGatewayData.jset_TESTPORT)

(defvar PaymentGatewayData.jcell_TESTPATH :jnone)
(defun PaymentGatewayData.jstatic_TESTPATH ()
  (when (eq PaymentGatewayData.jcell_TESTPATH :jnone) (setq PaymentGatewayData.jcell_TESTPATH nil) (setq PaymentGatewayData.jcell_TESTPATH (PaymentGatewayData.jnew_1 "TESTSERVERPATH")))
  PaymentGatewayData.jcell_TESTPATH)
(defun PaymentGatewayData.jset_TESTPATH (value) (setq PaymentGatewayData.jcell_TESTPATH value))
(gv-define-simple-setter PaymentGatewayData.jstatic_TESTPATH PaymentGatewayData.jset_TESTPATH)

(defvar PaymentGatewayData.jcell_TIMEOUT :jnone)
(defun PaymentGatewayData.jstatic_TIMEOUT ()
  (when (eq PaymentGatewayData.jcell_TIMEOUT :jnone) (setq PaymentGatewayData.jcell_TIMEOUT nil) (setq PaymentGatewayData.jcell_TIMEOUT (PaymentGatewayData.jnew_1 "TIMEOUT")))
  PaymentGatewayData.jcell_TIMEOUT)
(defun PaymentGatewayData.jset_TIMEOUT (value) (setq PaymentGatewayData.jcell_TIMEOUT value))
(gv-define-simple-setter PaymentGatewayData.jstatic_TIMEOUT PaymentGatewayData.jset_TIMEOUT)

(defvar PaymentGatewayData.jcell_PROXYPROTOCOL :jnone)
(defun PaymentGatewayData.jstatic_PROXYPROTOCOL ()
  (when (eq PaymentGatewayData.jcell_PROXYPROTOCOL :jnone) (setq PaymentGatewayData.jcell_PROXYPROTOCOL nil) (setq PaymentGatewayData.jcell_PROXYPROTOCOL (PaymentGatewayData.jnew_1 "PROXYPROTOCOL")))
  PaymentGatewayData.jcell_PROXYPROTOCOL)
(defun PaymentGatewayData.jset_PROXYPROTOCOL (value) (setq PaymentGatewayData.jcell_PROXYPROTOCOL value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYPROTOCOL PaymentGatewayData.jset_PROXYPROTOCOL)

(defvar PaymentGatewayData.jcell_PROXYSERVER :jnone)
(defun PaymentGatewayData.jstatic_PROXYSERVER ()
  (when (eq PaymentGatewayData.jcell_PROXYSERVER :jnone) (setq PaymentGatewayData.jcell_PROXYSERVER nil) (setq PaymentGatewayData.jcell_PROXYSERVER (PaymentGatewayData.jnew_1 "PROXYSERVER")))
  PaymentGatewayData.jcell_PROXYSERVER)
(defun PaymentGatewayData.jset_PROXYSERVER (value) (setq PaymentGatewayData.jcell_PROXYSERVER value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYSERVER PaymentGatewayData.jset_PROXYSERVER)

(defvar PaymentGatewayData.jcell_PROXYPATH :jnone)
(defun PaymentGatewayData.jstatic_PROXYPATH ()
  (when (eq PaymentGatewayData.jcell_PROXYPATH :jnone) (setq PaymentGatewayData.jcell_PROXYPATH nil) (setq PaymentGatewayData.jcell_PROXYPATH (PaymentGatewayData.jnew_1 "PROXYPATH")))
  PaymentGatewayData.jcell_PROXYPATH)
(defun PaymentGatewayData.jset_PROXYPATH (value) (setq PaymentGatewayData.jcell_PROXYPATH value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYPATH PaymentGatewayData.jset_PROXYPATH)

(defvar PaymentGatewayData.jcell_PROXYUSERNAME :jnone)
(defun PaymentGatewayData.jstatic_PROXYUSERNAME ()
  (when (eq PaymentGatewayData.jcell_PROXYUSERNAME :jnone) (setq PaymentGatewayData.jcell_PROXYUSERNAME nil) (setq PaymentGatewayData.jcell_PROXYUSERNAME (PaymentGatewayData.jnew_1 "PROXYUSERNAME")))
  PaymentGatewayData.jcell_PROXYUSERNAME)
(defun PaymentGatewayData.jset_PROXYUSERNAME (value) (setq PaymentGatewayData.jcell_PROXYUSERNAME value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYUSERNAME PaymentGatewayData.jset_PROXYUSERNAME)

(defvar PaymentGatewayData.jcell_PROXYPASSWORD :jnone)
(defun PaymentGatewayData.jstatic_PROXYPASSWORD ()
  (when (eq PaymentGatewayData.jcell_PROXYPASSWORD :jnone) (setq PaymentGatewayData.jcell_PROXYPASSWORD nil) (setq PaymentGatewayData.jcell_PROXYPASSWORD (PaymentGatewayData.jnew_1 "PROXYPASSWORD")))
  PaymentGatewayData.jcell_PROXYPASSWORD)
(defun PaymentGatewayData.jset_PROXYPASSWORD (value) (setq PaymentGatewayData.jcell_PROXYPASSWORD value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYPASSWORD PaymentGatewayData.jset_PROXYPASSWORD)

(defvar PaymentGatewayData.jcell_PROXYPORT :jnone)
(defun PaymentGatewayData.jstatic_PROXYPORT ()
  (when (eq PaymentGatewayData.jcell_PROXYPORT :jnone) (setq PaymentGatewayData.jcell_PROXYPORT nil) (setq PaymentGatewayData.jcell_PROXYPORT (PaymentGatewayData.jnew_1 "PROXYPORT")))
  PaymentGatewayData.jcell_PROXYPORT)
(defun PaymentGatewayData.jset_PROXYPORT (value) (setq PaymentGatewayData.jcell_PROXYPORT value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYPORT PaymentGatewayData.jset_PROXYPORT)

(defvar PaymentGatewayData.jcell_PROXYTIMEOUT :jnone)
(defun PaymentGatewayData.jstatic_PROXYTIMEOUT ()
  (when (eq PaymentGatewayData.jcell_PROXYTIMEOUT :jnone) (setq PaymentGatewayData.jcell_PROXYTIMEOUT nil) (setq PaymentGatewayData.jcell_PROXYTIMEOUT (PaymentGatewayData.jnew_1 "PROXYTIMEOUT")))
  PaymentGatewayData.jcell_PROXYTIMEOUT)
(defun PaymentGatewayData.jset_PROXYTIMEOUT (value) (setq PaymentGatewayData.jcell_PROXYTIMEOUT value))
(gv-define-simple-setter PaymentGatewayData.jstatic_PROXYTIMEOUT PaymentGatewayData.jset_PROXYTIMEOUT)

(defvar PaymentGatewayData.jcell_SPECIAL1 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL1 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL1 :jnone) (setq PaymentGatewayData.jcell_SPECIAL1 nil) (setq PaymentGatewayData.jcell_SPECIAL1 (PaymentGatewayData.jnew_1 "SPECIAL1")))
  PaymentGatewayData.jcell_SPECIAL1)
(defun PaymentGatewayData.jset_SPECIAL1 (value) (setq PaymentGatewayData.jcell_SPECIAL1 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL1 PaymentGatewayData.jset_SPECIAL1)

(defvar PaymentGatewayData.jcell_SPECIAL2 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL2 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL2 :jnone) (setq PaymentGatewayData.jcell_SPECIAL2 nil) (setq PaymentGatewayData.jcell_SPECIAL2 (PaymentGatewayData.jnew_1 "SPECIAL2")))
  PaymentGatewayData.jcell_SPECIAL2)
(defun PaymentGatewayData.jset_SPECIAL2 (value) (setq PaymentGatewayData.jcell_SPECIAL2 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL2 PaymentGatewayData.jset_SPECIAL2)

(defvar PaymentGatewayData.jcell_SPECIAL3 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL3 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL3 :jnone) (setq PaymentGatewayData.jcell_SPECIAL3 nil) (setq PaymentGatewayData.jcell_SPECIAL3 (PaymentGatewayData.jnew_1 "SPECIAL3")))
  PaymentGatewayData.jcell_SPECIAL3)
(defun PaymentGatewayData.jset_SPECIAL3 (value) (setq PaymentGatewayData.jcell_SPECIAL3 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL3 PaymentGatewayData.jset_SPECIAL3)

(defvar PaymentGatewayData.jcell_SPECIAL4 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL4 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL4 :jnone) (setq PaymentGatewayData.jcell_SPECIAL4 nil) (setq PaymentGatewayData.jcell_SPECIAL4 (PaymentGatewayData.jnew_1 "SPECIAL4")))
  PaymentGatewayData.jcell_SPECIAL4)
(defun PaymentGatewayData.jset_SPECIAL4 (value) (setq PaymentGatewayData.jcell_SPECIAL4 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL4 PaymentGatewayData.jset_SPECIAL4)

(defvar PaymentGatewayData.jcell_SPECIAL5 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL5 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL5 :jnone) (setq PaymentGatewayData.jcell_SPECIAL5 nil) (setq PaymentGatewayData.jcell_SPECIAL5 (PaymentGatewayData.jnew_1 "SPECIAL5")))
  PaymentGatewayData.jcell_SPECIAL5)
(defun PaymentGatewayData.jset_SPECIAL5 (value) (setq PaymentGatewayData.jcell_SPECIAL5 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL5 PaymentGatewayData.jset_SPECIAL5)

(defvar PaymentGatewayData.jcell_SPECIAL6 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL6 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL6 :jnone) (setq PaymentGatewayData.jcell_SPECIAL6 nil) (setq PaymentGatewayData.jcell_SPECIAL6 (PaymentGatewayData.jnew_1 "SPECIAL6")))
  PaymentGatewayData.jcell_SPECIAL6)
(defun PaymentGatewayData.jset_SPECIAL6 (value) (setq PaymentGatewayData.jcell_SPECIAL6 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL6 PaymentGatewayData.jset_SPECIAL6)

(defvar PaymentGatewayData.jcell_SPECIAL7 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL7 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL7 :jnone) (setq PaymentGatewayData.jcell_SPECIAL7 nil) (setq PaymentGatewayData.jcell_SPECIAL7 (PaymentGatewayData.jnew_1 "SPECIAL7")))
  PaymentGatewayData.jcell_SPECIAL7)
(defun PaymentGatewayData.jset_SPECIAL7 (value) (setq PaymentGatewayData.jcell_SPECIAL7 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL7 PaymentGatewayData.jset_SPECIAL7)

(defvar PaymentGatewayData.jcell_SPECIAL8 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL8 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL8 :jnone) (setq PaymentGatewayData.jcell_SPECIAL8 nil) (setq PaymentGatewayData.jcell_SPECIAL8 (PaymentGatewayData.jnew_1 "SPECIAL8")))
  PaymentGatewayData.jcell_SPECIAL8)
(defun PaymentGatewayData.jset_SPECIAL8 (value) (setq PaymentGatewayData.jcell_SPECIAL8 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL8 PaymentGatewayData.jset_SPECIAL8)

(defvar PaymentGatewayData.jcell_SPECIAL9 :jnone)
(defun PaymentGatewayData.jstatic_SPECIAL9 ()
  (when (eq PaymentGatewayData.jcell_SPECIAL9 :jnone) (setq PaymentGatewayData.jcell_SPECIAL9 nil) (setq PaymentGatewayData.jcell_SPECIAL9 (PaymentGatewayData.jnew_1 "SPECIAL9")))
  PaymentGatewayData.jcell_SPECIAL9)
(defun PaymentGatewayData.jset_SPECIAL9 (value) (setq PaymentGatewayData.jcell_SPECIAL9 value))
(gv-define-simple-setter PaymentGatewayData.jstatic_SPECIAL9 PaymentGatewayData.jset_SPECIAL9)

    
(defun PaymentGatewayData.jnew_1 (l_value)
  (let ((this (make-instance 'PaymentGatewayData)))
    (PaymentGatewayData.jinit_1 this l_value)
    this))

(defun PaymentGatewayData.jinit_1 (this l_value)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_key) l_value)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this PaymentGatewayData))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))


(JR.classPackage "PaymentGatewayData" "org.allbinary.business.user.commerce.money.payment.gateway")

