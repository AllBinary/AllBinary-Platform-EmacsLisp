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

(defclass EmailInfo (JObject)
  ((f_logUtil :initform nil)
   (f_basicEmailInfo :initform nil)
   (f_htmlAttachment :initform nil)
   (f_contentBase :initform nil)))

    
(defun EmailInfo.jnew_1 (l_basicEmailInfo)
  (let ((this (make-instance 'EmailInfo)))
    (EmailInfo.jinit_1 this l_basicEmailInfo)
    this))

(defun EmailInfo.jinit_1 (this l_basicEmailInfo)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
        (jm_init_3 this l_basicEmailInfo nil nil)))
  this)

    
(defun EmailInfo.jnew_3 (l_basicEmailInfo l_htmlAttachment l_contentBase)
  (let ((this (make-instance 'EmailInfo)))
    (EmailInfo.jinit_3 this l_basicEmailInfo l_htmlAttachment l_contentBase)
    this))

(defun EmailInfo.jinit_3 (this l_basicEmailInfo l_htmlAttachment l_contentBase)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (l_commonStrings)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_START) this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
        (jm_init_3 this l_basicEmailInfo nil nil)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this EmailInfo) l_basicEmailInfo l_htmlAttachment l_contentBase)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicEmailInfo) l_basicEmailInfo)
        (setf (JR.lexicalField this 'f_htmlAttachment) l_htmlAttachment)
        (setf (JR.lexicalField this 'f_contentBase) l_contentBase))))

    
(unless (fboundp 'jm_getBasicEmailInfo_0) (cl-defgeneric jm_getBasicEmailInfo_0 (this)))
(cl-defmethod jm_getBasicEmailInfo_0 ((this EmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicEmailInfo)))))

    
(unless (fboundp 'jm_getHtmlAttachment_0) (cl-defgeneric jm_getHtmlAttachment_0 (this)))
(cl-defmethod jm_getHtmlAttachment_0 ((this EmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_htmlAttachment)))))

    
(unless (fboundp 'jm_getContentBase_0) (cl-defgeneric jm_getContentBase_0 (this)))
(cl-defmethod jm_getContentBase_0 ((this EmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contentBase)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this EmailInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.unescape "Email Info: \\n ") (jm_toString_0 (jm_getBasicEmailInfo_0 this)))))))


(JR.classPackage "EmailInfo" "org.allbinary.logic.communication.smtp.info")

