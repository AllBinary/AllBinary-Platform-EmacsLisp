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

(defclass BasicEmail (JObject)
  ((f_email :initform nil)))

(JR.registerInterfaces (quote BasicEmail) (quote (EmailInterface )))

    
(defun BasicEmail.jnew_2 (l_emailInfo l_to)
  (let ((this (make-instance 'BasicEmail)))
    (BasicEmail.jinit_2 this l_emailInfo l_to)
    this))

(defun BasicEmail.jinit_2 (this l_emailInfo l_to)
    
  (let (l_basicEmailInfo)
    (cl-block jreturn
        (setf l_basicEmailInfo (jm_getBasicEmailInfo_0 l_emailInfo))
        (setf (JR.lexicalField this 'f_email) (AbEmail.jnew_7 (jm_getSmtpServer_0 (jm_getEmailServerConfigurationInterface_0 l_basicEmailInfo)) (jm_getAccountName_0 (jm_getEmailServerConfigurationInterface_0 l_basicEmailInfo)) l_to (jm_getSubject_0 l_basicEmailInfo) (jm_getTextBody_0 l_basicEmailInfo) (jm_getHtmlAttachment_0 l_emailInfo) (jm_getContentBase_0 l_emailInfo)))))
  this)

    
(unless (fboundp 'jm_getEmail_0) (cl-defgeneric jm_getEmail_0 (this)))
(cl-defmethod jm_getEmail_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getEmail_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_getMimeMessage_0) (cl-defgeneric jm_getMimeMessage_0 (this)))
(cl-defmethod jm_getMimeMessage_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMimeMessage_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_getDebugInfo_0) (cl-defgeneric jm_getDebugInfo_0 (this)))
(cl-defmethod jm_getDebugInfo_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDebugInfo_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_log_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toHashMap_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicEmail) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toXmlNode_1 (JR.lexicalField this 'f_email) l_document)))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this BasicEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toXmlDoc_0 (JR.lexicalField this 'f_email))))))
(JR.inheritStatics "BasicEmail" "EmailInterface")


(JR.classPackage "BasicEmail" "org.allbinary.logic.communication.smtp")

