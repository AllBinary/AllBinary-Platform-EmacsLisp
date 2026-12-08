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

(defclass Email (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_msg :initform nil)
   (f_properties :initform nil)
   (f_bs :initform nil)
   (f_isDebug :initform nil)))

(JR.registerInterfaces (quote Email) (quote (EmailInterface )))

(defvar Email.jcell_DEBUG :jnone)
(defun Email.jstatic_DEBUG ()
  (when (eq Email.jcell_DEBUG :jnone) (setq Email.jcell_DEBUG nil) (setq Email.jcell_DEBUG "mail.debug"))
  Email.jcell_DEBUG)
(defun Email.jset_DEBUG (value) (setq Email.jcell_DEBUG value))
(gv-define-simple-setter Email.jstatic_DEBUG Email.jset_DEBUG)

(defvar Email.jcell_SMTP_HOST :jnone)
(defun Email.jstatic_SMTP_HOST ()
  (when (eq Email.jcell_SMTP_HOST :jnone) (setq Email.jcell_SMTP_HOST nil) (setq Email.jcell_SMTP_HOST "mail.smtp.host"))
  Email.jcell_SMTP_HOST)
(defun Email.jset_SMTP_HOST (value) (setq Email.jcell_SMTP_HOST value))
(gv-define-simple-setter Email.jstatic_SMTP_HOST Email.jset_SMTP_HOST)

(defvar Email.jcell_SMTP_PORT :jnone)
(defun Email.jstatic_SMTP_PORT ()
  (when (eq Email.jcell_SMTP_PORT :jnone) (setq Email.jcell_SMTP_PORT nil) (setq Email.jcell_SMTP_PORT "mail.smtp.port"))
  Email.jcell_SMTP_PORT)
(defun Email.jset_SMTP_PORT (value) (setq Email.jcell_SMTP_PORT value))
(gv-define-simple-setter Email.jstatic_SMTP_PORT Email.jset_SMTP_PORT)

(defvar Email.jcell_SMTP_USER :jnone)
(defun Email.jstatic_SMTP_USER ()
  (when (eq Email.jcell_SMTP_USER :jnone) (setq Email.jcell_SMTP_USER nil) (setq Email.jcell_SMTP_USER "mail.smtp.user"))
  Email.jcell_SMTP_USER)
(defun Email.jset_SMTP_USER (value) (setq Email.jcell_SMTP_USER value))
(gv-define-simple-setter Email.jstatic_SMTP_USER Email.jset_SMTP_USER)

(defvar Email.jcell_SMTP_RETURN_ADDRESS :jnone)
(defun Email.jstatic_SMTP_RETURN_ADDRESS ()
  (when (eq Email.jcell_SMTP_RETURN_ADDRESS :jnone) (setq Email.jcell_SMTP_RETURN_ADDRESS nil) (setq Email.jcell_SMTP_RETURN_ADDRESS "mail.from"))
  Email.jcell_SMTP_RETURN_ADDRESS)
(defun Email.jset_SMTP_RETURN_ADDRESS (value) (setq Email.jcell_SMTP_RETURN_ADDRESS value))
(gv-define-simple-setter Email.jstatic_SMTP_RETURN_ADDRESS Email.jset_SMTP_RETURN_ADDRESS)

(defvar Email.jcell_SMTP_LOCAL_HOST :jnone)
(defun Email.jstatic_SMTP_LOCAL_HOST ()
  (when (eq Email.jcell_SMTP_LOCAL_HOST :jnone) (setq Email.jcell_SMTP_LOCAL_HOST nil) (setq Email.jcell_SMTP_LOCAL_HOST "mail.smtp.localhost"))
  Email.jcell_SMTP_LOCAL_HOST)
(defun Email.jset_SMTP_LOCAL_HOST (value) (setq Email.jcell_SMTP_LOCAL_HOST value))
(gv-define-simple-setter Email.jstatic_SMTP_LOCAL_HOST Email.jset_SMTP_LOCAL_HOST)

    
(defun Email.jnew_7 (l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)
  (let ((this (make-instance 'Email)))
    (Email.jinit_7 this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)
    this))

(defun Email.jinit_7 (this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isDebug) nil)
        (jm_init_7 this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)))
  this)

    
(defun Email.jnew_8 (l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase l_isDebug)
  (let ((this (make-instance 'Email)))
    (Email.jinit_8 this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase l_isDebug)
    this))

(defun Email.jinit_8 (this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase l_isDebug)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isDebug) l_isDebug)
        (jm_init_7 this l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)))
  this)

    
(unless (fboundp 'jm_init_7) (cl-defgeneric jm_init_7 (this p1 p2 p3 p4 p5 p6 p7)))
(cl-defmethod jm_init_7 ((this Email) l_from l_to l_subject l_server l_textBody l_htmlAttachment l_contentBase)
  (let (l_stringValidationUtil l_mimeBodyParts l_internetHeaders l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (setf l_mimeBodyParts (JR.newArray nil (if (not (jm_isEmpty_1 l_stringValidationUtil l_htmlAttachment)) 2 1)))
            (setf (aref l_mimeBodyParts 0) (MimeBodyPart.jnew_0))
            (jm_setText_1 (aref l_mimeBodyParts 0) l_textBody)
            (if (not (jm_isEmpty_1 l_stringValidationUtil l_htmlAttachment))
                (progn
                (setf l_internetHeaders (InternetHeaders.jnew_0))
                (jm_addHeader_2 l_internetHeaders "Content-Type" "text/html")
                (if (not (jm_isEmpty_1 l_stringValidationUtil l_contentBase))
                    (progn
                    (jm_addHeader_2 l_internetHeaders "Content-Base" l_contentBase)))
                (setf (aref l_mimeBodyParts 1) (MimeBodyPart.jnew_2 l_internetHeaders (JR.getBytes l_htmlAttachment)))))
            (jm_init_8 this l_server nil (vector (InternetAddress.jnew_1 l_from)) (vector (InternetAddress.jnew_1 l_to)) nil nil l_subject l_mimeBodyParts)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "emailConstructor" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_init_8) (cl-defgeneric jm_init_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_init_8 ((this Email) l_server l_authenticator l_addresses_from l_addresses_to l_addresses_cc l_addresses_bcc l_subject l_mimeBodyParts)
  (let (l_hostName l_session l_printStream l_mimeMultipart l_i)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_properties) (Properties.jnew_0))
        (jm_put_2 (JR.lexicalField this 'f_properties) (Email.jstatic_SMTP_HOST) l_server)
        (condition-case jcaught (progn
            (setf l_hostName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_hostName)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Unable to get HostName so using fake" this "init()")))
                (jm_put_2 (JR.lexicalField this 'f_properties) (Email.jstatic_SMTP_LOCAL_HOST) "FakeHostName")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Continuing on Exception: Unable to get HostName" this "init()" l_e)))
            (jm_put_2 (JR.lexicalField this 'f_properties) (Email.jstatic_SMTP_LOCAL_HOST) "FakeHostName"))) (t (signal (car jcaught) (cdr jcaught))))))
        (if (JR.lexicalField this 'f_isDebug)
            (progn
            (jm_put_2 (JR.lexicalField this 'f_properties) (Email.jstatic_DEBUG) "true")))
        (setf l_session (Session.jm_getInstance_2 (JR.lexicalField this 'f_properties) l_authenticator))
        (if (JR.lexicalField this 'f_isDebug)
            (progn
            (jm_setDebug_1 l_session t)
            (setf (JR.lexicalField this 'f_bs) (ByteArrayOutputStream.jnew_0))
            (setf l_printStream (PrintStream.jnew_1 (JR.lexicalField this 'f_bs)))
            (jm_setDebugOut_1 l_session l_printStream)))
        (setf (JR.lexicalField this 'f_msg) (MimeMessage.jnew_1 l_session))
        (jm_addFrom_1 (JR.lexicalField this 'f_msg) l_addresses_from)
        (jm_setRecipients_2 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_TO) l_addresses_to)
        (jm_setRecipients_2 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_CC) l_addresses_cc)
        (jm_setRecipients_2 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_BCC) l_addresses_bcc)
        (jm_setSubject_1 (JR.lexicalField this 'f_msg) l_subject)
        (setf l_mimeMultipart (MimeMultipart.jnew_0))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i (length l_mimeBodyParts))
                (cl-block jcontinue
            (jm_addBodyPart_1 l_mimeMultipart (aref l_mimeBodyParts l_i)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (jm_setContent_1 (JR.lexicalField this 'f_msg) l_mimeMultipart))))

    
(unless (fboundp 'jm_getMimeMessage_0) (cl-defgeneric jm_getMimeMessage_0 (this)))
(cl-defmethod jm_getMimeMessage_0 ((this Email))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_msg)))))

    
(unless (fboundp 'jm_getDebugInfo_0) (cl-defgeneric jm_getDebugInfo_0 (this)))
(cl-defmethod jm_getDebugInfo_0 ((this Email))
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_isDebug)
            (progn
            (cl-return-from jreturn (JR.concat "More Logging Before This To Standard Out: " (JR.str (JR.newString (jm_toString_0 (JR.lexicalField this 'f_bs)))))))
            (progn
            (cl-return-from jreturn "Debugging Is Off"))))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this Email))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.unescape "\\nHashMap: ") (jm_toString_0 (jm_toHashMap_0 this)))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this Email))
  (let (l_hashMap l_addresses l_index l_mimeMultipart l_content)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (jm_put_2 l_hashMap (EmailData.jstatic_SERVER) (jm_get_1 (JR.lexicalField this 'f_properties) (Email.jstatic_SMTP_HOST)))
            (setf l_addresses (jm_getFrom_0 (JR.lexicalField this 'f_msg)))
            (if (not (null l_addresses))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length l_addresses))
                        (cl-block jcontinue
                    (jm_put_2 l_hashMap (EmailData.jstatic_FROM) (JR.toString (aref l_addresses l_index))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (setf l_addresses (jm_getRecipients_1 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_TO)))
            (if (not (null l_addresses))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length l_addresses))
                        (cl-block jcontinue
                    (jm_put_2 l_hashMap (EmailData.jstatic_TO) (JR.toString (aref l_addresses l_index))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (setf l_addresses (jm_getRecipients_1 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_CC)))
            (if (not (null l_addresses))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length l_addresses))
                        (cl-block jcontinue
                    (jm_put_2 l_hashMap (EmailData.jstatic_CC) (JR.toString (aref l_addresses l_index))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (setf l_addresses (jm_getRecipients_1 (JR.lexicalField this 'f_msg) (slot-value (Message.jstatic_RecipientType) 'f_BCC)))
            (if (not (null l_addresses))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (length l_addresses))
                        (cl-block jcontinue
                    (jm_put_2 l_hashMap (EmailData.jstatic_BCC) (JR.toString (aref l_addresses l_index))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (jm_put_2 l_hashMap (EmailData.jstatic_SUBJECT) (jm_getSubject_0 (JR.lexicalField this 'f_msg)))
            (setf l_mimeMultipart (jm_getContent_0 (JR.lexicalField this 'f_msg)))
            (if (not (null l_mimeMultipart))
                (progn
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index (jm_getCount_0 l_mimeMultipart))
                        (cl-block jcontinue
                    (setf l_content (jm_getContent_0 (jm_getBodyPart_1 l_mimeMultipart l_index)))
                    (jm_put_2 l_hashMap (EmailData.jstatic_CONTENT) l_content))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (cl-return-from jreturn l_hashMap)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toHashMap()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this Email) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (EmailData.jstatic_NAME) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this Email))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "Email" "EmailInterface")


(JR.classPackage "Email" "org.allbinary.logic.communication.smtp")

