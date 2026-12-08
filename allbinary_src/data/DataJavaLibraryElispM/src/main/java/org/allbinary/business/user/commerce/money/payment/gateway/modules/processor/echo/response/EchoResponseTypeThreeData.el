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

(defclass EchoResponseTypeThreeData (JObject)
  ())

(defvar EchoResponseTypeThreeData.jcell_NAME :jnone)
(defun EchoResponseTypeThreeData.jstatic_NAME ()
  (when (eq EchoResponseTypeThreeData.jcell_NAME :jnone) (setq EchoResponseTypeThreeData.jcell_NAME nil) (setq EchoResponseTypeThreeData.jcell_NAME "ECHOTYPE3"))
  EchoResponseTypeThreeData.jcell_NAME)
(defun EchoResponseTypeThreeData.jset_NAME (value) (setq EchoResponseTypeThreeData.jcell_NAME value))
(gv-define-simple-setter EchoResponseTypeThreeData.jstatic_NAME EchoResponseTypeThreeData.jset_NAME)

    
(defun EchoResponseTypeThreeData.jnew_0 ()
  (let ((this (make-instance 'EchoResponseTypeThreeData)))
    (EchoResponseTypeThreeData.jinit_0 this)
    this))

(defun EchoResponseTypeThreeData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "EchoResponseTypeThreeData" "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response")

