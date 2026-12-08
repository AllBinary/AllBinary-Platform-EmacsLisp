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
;;;; package org.allbinary.logic.visual.transform.data

(defclass TransformHttpRequestDocument (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_baseNode :initform nil)
   (f_document :initform nil)))

(JR.registerInterfaces (quote TransformHttpRequestDocument) (quote (TransformDocumentInterface )))

(defvar TransformHttpRequestDocument.jcell_language :jnone)
(defun TransformHttpRequestDocument.jstatic_language ()
  (when (eq TransformHttpRequestDocument.jcell_language :jnone) (setq TransformHttpRequestDocument.jcell_language nil) (setq TransformHttpRequestDocument.jcell_language "en"))
  TransformHttpRequestDocument.jcell_language)
(defun TransformHttpRequestDocument.jset_language (value) (setq TransformHttpRequestDocument.jcell_language value))
(gv-define-simple-setter TransformHttpRequestDocument.jstatic_language TransformHttpRequestDocument.jset_language)

(defvar TransformHttpRequestDocument.jcell_local :jnone)
(defun TransformHttpRequestDocument.jstatic_local ()
  (when (eq TransformHttpRequestDocument.jcell_local :jnone) (setq TransformHttpRequestDocument.jcell_local nil) (setq TransformHttpRequestDocument.jcell_local "US"))
  TransformHttpRequestDocument.jcell_local)
(defun TransformHttpRequestDocument.jset_local (value) (setq TransformHttpRequestDocument.jcell_local value))
(gv-define-simple-setter TransformHttpRequestDocument.jstatic_local TransformHttpRequestDocument.jset_local)

    
(defun TransformHttpRequestDocument.jnew_2 (l_pageContext l_weblisketSession)
  (let ((this (make-instance 'TransformHttpRequestDocument)))
    (TransformHttpRequestDocument.jinit_2 this l_pageContext l_weblisketSession)
    this))

(defun TransformHttpRequestDocument.jinit_2 (this l_pageContext l_weblisketSession)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let (l_contentType l_contentTypeNode l_languageTypeNode l_localTypeNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_contentType (jm_get_1 (AcceptableResponseGenerator.jm_getInstance_0) (jm_getRequest_0 l_pageContext)))
            (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_0))
            (setf l_contentTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) l_contentType))
            (setf l_languageTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) (TransformHttpRequestDocument.jstatic_language)))
            (setf l_localTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) (TransformHttpRequestDocument.jstatic_local)))
            (setf (JR.lexicalField this 'f_baseNode) l_localTypeNode)
            (jm_appendChild_1 l_languageTypeNode l_localTypeNode)
            (jm_appendChild_1 l_contentTypeNode l_languageTypeNode)
            (jm_appendChild_1 (JR.lexicalField this 'f_document) l_contentTypeNode)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_log_0 this) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(defun TransformHttpRequestDocument.jnew_1 (l_searchRequest)
  (let ((this (make-instance 'TransformHttpRequestDocument)))
    (TransformHttpRequestDocument.jinit_1 this l_searchRequest)
    this))

(defun TransformHttpRequestDocument.jinit_1 (this l_searchRequest)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let (l_contentType l_contentTypeNode l_languageTypeNode l_localTypeNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_contentType (jm_getContentType_0 l_searchRequest))
            (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_0))
            (setf l_contentTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) l_contentType))
            (setf l_languageTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) (TransformHttpRequestDocument.jstatic_language)))
            (setf l_localTypeNode (jm_createElement_1 (JR.lexicalField this 'f_document) (TransformHttpRequestDocument.jstatic_local)))
            (setf (JR.lexicalField this 'f_baseNode) l_localTypeNode)
            (jm_appendChild_1 l_languageTypeNode l_localTypeNode)
            (jm_appendChild_1 l_contentTypeNode l_languageTypeNode)
            (jm_appendChild_1 (JR.lexicalField this 'f_document) l_contentTypeNode)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getBaseNode_0) (cl-defgeneric jm_getBaseNode_0 (this)))
(cl-defmethod jm_getBaseNode_0 ((this TransformHttpRequestDocument))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_baseNode)))))

    
(unless (fboundp 'jm_getDoc_0) (cl-defgeneric jm_getDoc_0 (this)))
(cl-defmethod jm_getDoc_0 ((this TransformHttpRequestDocument))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_document)))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this TransformHttpRequestDocument))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (not (null (JR.lexicalField this 'f_baseNode)))
            (progn
            (jm_append_1 l_stringBuffer "BaseNode: ")
            (jm_append_1 l_stringBuffer (jm_getNodeName_0 (JR.lexicalField this 'f_baseNode))))
            (progn
            (jm_append_1 l_stringBuffer "Log-Error: BaseNode is Null")))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nDocument: "))
        (jm_append_1 l_stringBuffer (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_document)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "TransformHttpRequestDocument" "TransformDocumentInterface")


(JR.classPackage "TransformHttpRequestDocument" "org.allbinary.logic.visual.transform.data")

