;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.data.tree.dom.document

(defclass XmlDocumentHelper (JObject)
  ((f_logUtil :initform nil)
   (f_INDENT_NUMBER :initform nil)
   (f_indent :initform 0)
   (f_ignoreDeclaration :initform nil)))

(defvar XmlDocumentHelper.jcell_instance :jnone)
(defun XmlDocumentHelper.jstatic_instance ()
  (when (eq XmlDocumentHelper.jcell_instance :jnone) (setq XmlDocumentHelper.jcell_instance nil) (setq XmlDocumentHelper.jcell_instance (XmlDocumentHelper.jnew_0)))
  XmlDocumentHelper.jcell_instance)
(defun XmlDocumentHelper.jset_instance (value) (setq XmlDocumentHelper.jcell_instance value))
(gv-define-simple-setter XmlDocumentHelper.jstatic_instance XmlDocumentHelper.jset_instance)

    
(defun XmlDocumentHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (XmlDocumentHelper.jstatic_instance)))))

    
(defun XmlDocumentHelper.jnew_0 ()
  (let ((this (make-instance 'XmlDocumentHelper)))
    (XmlDocumentHelper.jinit_0 this)
    this))

(defun XmlDocumentHelper.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_INDENT_NUMBER) "indent-number")
    
    
  (let ()
    (cl-block jreturn
        (jm_init_2 this 4 t)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this XmlDocumentHelper) l_indent l_ignoreDeclaration)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_indent) l_indent)
        (setf (JR.lexicalField this 'f_ignoreDeclaration) l_ignoreDeclaration))))

    
(unless (fboundp 'jm_createTransformer_2) (cl-defgeneric jm_createTransformer_2 (this p1 p2)))
(cl-defmethod jm_createTransformer_2 ((this XmlDocumentHelper) l_indent l_ignoreDeclaration)
  (let (l_booleanFactory l_transformerFactory l_transformer)
    (cl-block jreturn
        (setf l_booleanFactory (BooleanFactory.jm_getInstance_0))
        (setf l_transformerFactory (TransformerFactory.jm_newInstance_0))
        (jm_setAttribute_2 l_transformerFactory (JR.lexicalField this 'f_INDENT_NUMBER) l_indent)
        (setf l_transformer (jm_newTransformer_0 l_transformerFactory))
        (jm_setOutputProperty_2 l_transformer (OutputKeys.jstatic_ENCODING) (slot-value (CharacterSetData.jm_getInstance_0) 'f_UTF_8))
        (jm_setOutputProperty_2 l_transformer (OutputKeys.jstatic_OMIT_XML_DECLARATION) (if l_ignoreDeclaration (slot-value l_booleanFactory 'f_YES) (slot-value l_booleanFactory 'f_NO)))
        (jm_setOutputProperty_2 l_transformer (OutputKeys.jstatic_INDENT) (slot-value l_booleanFactory 'f_YES))
        (cl-return-from jreturn l_transformer))))

    
(unless (fboundp 'jm_createTransformer_0) (cl-defgeneric jm_createTransformer_0 (this)))
(cl-defmethod jm_createTransformer_0 ((this XmlDocumentHelper))
  (let (l_currentIndent l_currentIgnoreDeclaration)
    (cl-block jreturn
        (setf l_currentIndent 0)
        (setf l_currentIgnoreDeclaration nil)
        (JR.withMonitor (this)
            (setf l_currentIndent (JR.lexicalField this 'f_indent))
            (setf l_currentIgnoreDeclaration (JR.lexicalField this 'f_ignoreDeclaration)))
        (cl-return-from jreturn (jm_createTransformer_2 this l_currentIndent l_currentIgnoreDeclaration)))))

    
(unless (fboundp 'jm_format_1) (cl-defgeneric jm_format_1 (this p1)))
(cl-defmethod jm_format_1 ((this XmlDocumentHelper) l_xmlString)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_formatWithTransformer_2 this l_xmlString (jm_createTransformer_0 this))))))

    
(unless (fboundp 'jm_formatWithTransformer_2) (cl-defgeneric jm_formatWithTransformer_2 (this p1 p2)))
(cl-defmethod jm_formatWithTransformer_2 ((this XmlDocumentHelper) l_xmlString l_transformer)
  (let (l_src l_document l_out)
    (cl-block jreturn
        (setf l_src (InputSource.jnew_1 (StringReader.jnew_1 l_xmlString)))
        (setf l_document (jm_parse_1 (jm_newDocumentBuilder_0 (DocumentBuilderFactory.jm_newInstance_0)) l_src))
        (setf l_out (StringWriter.jnew_0))
        (jm_transform_2 l_transformer (DOMSource.jnew_1 l_document) (StreamResult.jnew_1 l_out))
        (cl-return-from jreturn (jm_toString_0 l_out)))))

    
(defun XmlDocumentHelper.jm_toString_1 (l_document)
  (let (l_domSource l_byteArrayOutputStream l_streamResult l_copyTransformerFactory l_copyTransformer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_domSource (DOMSource.jnew_1 l_document))
            (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (setf l_streamResult (StreamResult.jnew_1 l_byteArrayOutputStream))
            (setf l_copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (setf l_copyTransformer (jm_newTransformer_0 l_copyTransformerFactory))
            (jm_transform_2 l_copyTransformer l_domSource l_streamResult)
            (cl-return-from jreturn (jm_toString_0 l_byteArrayOutputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "XmlDocumentHelper" "org.allbinary.data.tree.dom.document")

