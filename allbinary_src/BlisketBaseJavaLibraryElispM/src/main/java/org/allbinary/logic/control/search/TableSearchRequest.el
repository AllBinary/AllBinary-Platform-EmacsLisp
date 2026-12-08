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
;;;; package org.allbinary.logic.control.search

(defclass TableSearchRequest (JObject)
  ((f_xslFile :initform nil)
   (f_pageName :initform nil)
   (f_contentType :initform nil)
   (f_keywords :initform nil)
   (f_searchParams :initform nil)))

    
(defun TableSearchRequest.jnew_4 (l_keywords l_searchParams l_xslFile l_contentType)
  (let ((this (make-instance 'TableSearchRequest)))
    (TableSearchRequest.jinit_4 this l_keywords l_searchParams l_xslFile l_contentType)
    this))

(defun TableSearchRequest.jinit_4 (this l_keywords l_searchParams l_xslFile l_contentType)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keywords) l_keywords)
        (setf (JR.lexicalField this 'f_searchParams) l_searchParams)
        (setf (JR.lexicalField this 'f_xslFile) l_xslFile)
        (setf (JR.lexicalField this 'f_pageName) (JR.lexicalField this 'f_pageName))
        (setf (JR.lexicalField this 'f_contentType) l_contentType)))
  this)

    
(unless (fboundp 'jm_setKeywords_1) (cl-defgeneric jm_setKeywords_1 (this p1)))
(cl-defmethod jm_setKeywords_1 ((this TableSearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keywords) l_value))))

    
(unless (fboundp 'jm_setParams_1) (cl-defgeneric jm_setParams_1 (this p1)))
(cl-defmethod jm_setParams_1 ((this TableSearchRequest) l_searchParams)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_searchParams) l_searchParams))))

    
(unless (fboundp 'jm_setXslFile_1) (cl-defgeneric jm_setXslFile_1 (this p1)))
(cl-defmethod jm_setXslFile_1 ((this TableSearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xslFile) l_value))))

    
(unless (fboundp 'jm_setFileBaseName_1) (cl-defgeneric jm_setFileBaseName_1 (this p1)))
(cl-defmethod jm_setFileBaseName_1 ((this TableSearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageName) l_value))))

    
(unless (fboundp 'jm_setContentType_1) (cl-defgeneric jm_setContentType_1 (this p1)))
(cl-defmethod jm_setContentType_1 ((this TableSearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contentType) l_value))))

    
(unless (fboundp 'jm_getKeywords_0) (cl-defgeneric jm_getKeywords_0 (this)))
(cl-defmethod jm_getKeywords_0 ((this TableSearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_keywords)))))

    
(unless (fboundp 'jm_getParams_0) (cl-defgeneric jm_getParams_0 (this)))
(cl-defmethod jm_getParams_0 ((this TableSearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_searchParams)))))

    
(unless (fboundp 'jm_getXslFile_0) (cl-defgeneric jm_getXslFile_0 (this)))
(cl-defmethod jm_getXslFile_0 ((this TableSearchRequest))
  (let (l_path)
    (cl-block jreturn
        (setf l_path (JR.concat (JR.concat (URLGLOBALS.jm_getMainPath_0) (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH)) (JR.lexicalField this 'f_xslFile)))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_getFileBaseName_0) (cl-defgeneric jm_getFileBaseName_0 (this)))
(cl-defmethod jm_getFileBaseName_0 ((this TableSearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pageName)))))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this TableSearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contentType)))))

    
(unless (fboundp 'jm_getFileBaseNameNode_1) (cl-defgeneric jm_getFileBaseNameNode_1 (this p1)))
(cl-defmethod jm_getFileBaseNameNode_1 ((this TableSearchRequest) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_FILENAME) (jm_getFileBaseName_0 this))))))


(JR.classPackage "TableSearchRequest" "org.allbinary.logic.control.search")

