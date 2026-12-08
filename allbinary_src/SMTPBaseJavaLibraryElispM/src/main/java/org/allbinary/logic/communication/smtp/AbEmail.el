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

(defclass AbEmail (JObject)
  ((f_email :initform nil)))

(JR.registerInterfaces (quote AbEmail) (quote (EmailInterface )))

    
(defun AbEmail.jnew_7 (l_server l_from l_to l_subject l_textBody l_htmlAttachment l_contentBase)
  (let ((this (make-instance 'AbEmail)))
    (AbEmail.jinit_7 this l_server l_from l_to l_subject l_textBody l_htmlAttachment l_contentBase)
    this))

(defun AbEmail.jinit_7 (this l_server l_from l_to l_subject l_textBody l_htmlAttachment l_contentBase)
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
            (progn
            (setf (JR.lexicalField this 'f_email) (Email.jnew_8 l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase t)))
            (progn
            (setf (JR.lexicalField this 'f_email) (Email.jnew_7 l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase))))))
  this)

    
(unless (fboundp 'jm_getMimeMessage_0) (cl-defgeneric jm_getMimeMessage_0 (this)))
(cl-defmethod jm_getMimeMessage_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMimeMessage_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_getDebugInfo_0) (cl-defgeneric jm_getDebugInfo_0 (this)))
(cl-defmethod jm_getDebugInfo_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getDebugInfo_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_log_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toHashMap_0 (JR.lexicalField this 'f_email))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this AbEmail) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toXmlNode_1 (JR.lexicalField this 'f_email) l_document)))))

    
(unless (fboundp 'jm_getEmail_0) (cl-defgeneric jm_getEmail_0 (this)))
(cl-defmethod jm_getEmail_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_email)))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this AbEmail))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toXmlDoc_0 (JR.lexicalField this 'f_email))))))
(JR.inheritStatics "AbEmail" "EmailInterface")


(JR.classPackage "AbEmail" "org.allbinary.logic.communication.smtp")

