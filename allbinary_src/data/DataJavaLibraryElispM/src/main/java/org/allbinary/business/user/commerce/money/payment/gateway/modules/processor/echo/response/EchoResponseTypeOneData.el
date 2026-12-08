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
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

(defclass EchoResponseTypeOneData (JObject)
  ())

(defvar EchoResponseTypeOneData.jcell_NAME :jnone)
(defun EchoResponseTypeOneData.jstatic_NAME ()
  (when (eq EchoResponseTypeOneData.jcell_NAME :jnone) (setq EchoResponseTypeOneData.jcell_NAME nil) (setq EchoResponseTypeOneData.jcell_NAME "ECHOTYPE1"))
  EchoResponseTypeOneData.jcell_NAME)
(defun EchoResponseTypeOneData.jset_NAME (value) (setq EchoResponseTypeOneData.jcell_NAME value))
(gv-define-simple-setter EchoResponseTypeOneData.jstatic_NAME EchoResponseTypeOneData.jset_NAME)

    
(defun EchoResponseTypeOneData.jnew_0 ()
  (let ((this (make-instance 'EchoResponseTypeOneData)))
    (EchoResponseTypeOneData.jinit_0 this)
    this))

(defun EchoResponseTypeOneData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EchoResponseTypeOneData" "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response")

