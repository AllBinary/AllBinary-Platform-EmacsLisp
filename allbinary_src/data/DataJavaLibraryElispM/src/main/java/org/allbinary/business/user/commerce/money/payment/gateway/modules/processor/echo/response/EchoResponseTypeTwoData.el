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

(defclass EchoResponseTypeTwoData (JObject)
  ())

(defvar EchoResponseTypeTwoData.jcell_NAME :jnone)
(defun EchoResponseTypeTwoData.jstatic_NAME ()
  (when (eq EchoResponseTypeTwoData.jcell_NAME :jnone) (setq EchoResponseTypeTwoData.jcell_NAME nil) (setq EchoResponseTypeTwoData.jcell_NAME "ECHOTYPE2"))
  EchoResponseTypeTwoData.jcell_NAME)
(defun EchoResponseTypeTwoData.jset_NAME (value) (setq EchoResponseTypeTwoData.jcell_NAME value))
(gv-define-simple-setter EchoResponseTypeTwoData.jstatic_NAME EchoResponseTypeTwoData.jset_NAME)

    
(defun EchoResponseTypeTwoData.jnew_0 ()
  (let ((this (make-instance 'EchoResponseTypeTwoData)))
    (EchoResponseTypeTwoData.jinit_0 this)
    this))

(defun EchoResponseTypeTwoData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EchoResponseTypeTwoData" "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response")

