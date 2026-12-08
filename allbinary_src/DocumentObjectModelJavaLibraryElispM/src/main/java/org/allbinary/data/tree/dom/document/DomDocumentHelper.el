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
;;;; package org.allbinary.data.tree.dom.document

(defclass DomDocumentHelper (JObject)
  ())

    
(defun DomDocumentHelper.jnew_0 ()
  (let ((this (make-instance 'DomDocumentHelper)))
    (DomDocumentHelper.jinit_0 this)
    this))

(defun DomDocumentHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DomDocumentHelper.jm_init_0 ()
  (let (l_commonPhoneStrings l_LIMIT)
    (cl-block jreturn
        (setf l_commonPhoneStrings (CommonPhoneStrings.jm_getInstance_0))
        (System.jm_setProperty_2 "jdk.xml.maxElementDepth" (slot-value l_commonPhoneStrings 'f_ZERO))
        (System.jm_setProperty_2 "jdk.xml.xpathExprOpLimit" (slot-value l_commonPhoneStrings 'f_ZERO))
        (System.jm_setProperty_2 "jdk.xml.xpathTotalOpLimit" (slot-value l_commonPhoneStrings 'f_ZERO))
        (setf l_LIMIT "500000")
        (System.jm_setProperty_2 "jdk.xml.maxGeneralEntitySizeLimit" l_LIMIT)
        (System.jm_setProperty_2 "jdk.xml.totalEntitySizeLimit" l_LIMIT))))

    
(defun DomDocumentHelper.jm_create_0 ()
  (let (l_factory l_builder l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_factory (DocumentBuilderFactory.jm_newInstance_0))
            (setf l_builder (jm_newDocumentBuilder_0 l_factory))
            (setf l_document (jm_newDocument_0 l_builder))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun DomDocumentHelper.jm_create_1__1 (l_inputStream)
  (let (l_factory l_builder l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_factory (DocumentBuilderFactory.jm_newInstance_0))
            (setf l_builder (jm_newDocumentBuilder_0 l_factory))
            (setf l_document (jm_parse_1 l_builder l_inputStream))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun DomDocumentHelper.jm_create_1__2 (l_xmlString)
  (let (l_factory l_builder l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_factory (DocumentBuilderFactory.jm_newInstance_0))
            (setf l_builder (jm_newDocumentBuilder_0 l_factory))
            (setf l_document (jm_parse_1 l_builder (StringBufferInputStream.jnew_1 l_xmlString)))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

(defun DomDocumentHelper.jm_create_1 (l_xmlString)
  (JR.overload (list
    (list (function DomDocumentHelper.jm_create_1__1) (list "L:InputStream"))
    (list (function DomDocumentHelper.jm_create_1__2) (list "S"))) l_xmlString))


(JR.classPackage "DomDocumentHelper" "org.allbinary.data.tree.dom.document")

