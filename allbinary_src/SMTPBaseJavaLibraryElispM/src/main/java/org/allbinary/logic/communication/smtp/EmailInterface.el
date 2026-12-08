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
;;;; package org.allbinary.logic.communication.smtp

(defclass EmailInterface (JObject)
  ())

(JR.registerInterfaces (quote EmailInterface) (quote (DomNodeInterface DomDocumentMappingInterface )))

(defun EmailInterface.jnew_0 ()
  (let ((this (make-instance 'EmailInterface)))
    (EmailInterface.jinit_0 this)
    this))

(defun EmailInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDebugInfo_0) (cl-defgeneric jm_getDebugInfo_0 (this)))
(cl-defmethod jm_getDebugInfo_0 ((this EmailInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDebugInfo")))

    
(unless (fboundp 'jm_getMimeMessage_0) (cl-defgeneric jm_getMimeMessage_0 (this)))
(cl-defmethod jm_getMimeMessage_0 ((this EmailInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMimeMessage")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this EmailInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))
(JR.inheritStatics "EmailInterface" "DomNodeInterface")
(JR.inheritStatics "EmailInterface" "DomDocumentMappingInterface")


(JR.classPackage "EmailInterface" "org.allbinary.logic.communication.smtp")

