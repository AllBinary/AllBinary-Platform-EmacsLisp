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
;;;; package org.allbinary.logic.communication.smtp.info

(defclass BasicEmailInfo (JObject)
  ((f_logUtil :initform nil)
   (f_subject :initform nil)
   (f_textBody :initform nil)
   (f_emailServerConfigurationInterface :initform nil)))

    
(defun BasicEmailInfo.jnew_2 (l_subject l_textBody)
  (let ((this (make-instance 'BasicEmailInfo)))
    (BasicEmailInfo.jinit_2 this l_subject l_textBody)
    this))

(defun BasicEmailInfo.jinit_2 (this l_subject l_textBody)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
        (setf (JR.lexicalField this 'f_subject) l_subject)
        (setf (JR.lexicalField this 'f_textBody) l_textBody)))
  this)

    
(unless (fboundp 'jm_getSubject_0) (cl-defgeneric jm_getSubject_0 (this)))
(cl-defmethod jm_getSubject_0 ((this BasicEmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_subject)))))

    
(unless (fboundp 'jm_getTextBody_0) (cl-defgeneric jm_getTextBody_0 (this)))
(cl-defmethod jm_getTextBody_0 ((this BasicEmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_textBody)))))

    
(unless (fboundp 'jm_getEmailServerConfigurationInterface_0) (cl-defgeneric jm_getEmailServerConfigurationInterface_0 (this)))
(cl-defmethod jm_getEmailServerConfigurationInterface_0 ((this BasicEmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_emailServerConfigurationInterface)))))

    
(unless (fboundp 'jm_setEmailServerConfigurationInterface_1) (cl-defgeneric jm_setEmailServerConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setEmailServerConfigurationInterface_1 ((this BasicEmailInfo) l_emailServerConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_emailServerConfigurationInterface) l_emailServerConfigurationInterface))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicEmailInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getEmailServerConfigurationInterface_0 this)))
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer (JR.unescape "Subject: \\n"))
        (jm_append_1 l_stringBuffer (jm_getSubject_0 this))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nText Body: \\n"))
        (jm_append_1 l_stringBuffer (jm_getTextBody_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this BasicEmailInfo))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "BasicEmailInfo" "org.allbinary.logic.communication.smtp.info")

