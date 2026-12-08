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

(defclass SearchRequest (AbContext)
  ((f_xslFile :initform nil)
   (f_pageName :initform nil)
   (f_contentType :initform nil)
   (f_searchParams :initform nil)
   (f_storeFront :initform nil)))

    
(defun SearchRequest.jnew_6 (l_storeFront l_searchParams l_xslFile l_contentType l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'SearchRequest)))
    (SearchRequest.jinit_6 this l_storeFront l_searchParams l_xslFile l_contentType l_propertiesHashMap l_pageContext)
    this))

(defun SearchRequest.jinit_6 (this l_storeFront l_searchParams l_xslFile l_contentType l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbContext" 2 this l_propertiesHashMap l_pageContext)
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_storeFront) l_storeFront)
        (setf (JR.lexicalField this 'f_searchParams) l_searchParams)
        (setf (JR.lexicalField this 'f_xslFile) l_xslFile)
        (setf (JR.lexicalField this 'f_pageName) (JR.lexicalField this 'f_pageName))
        (setf (JR.lexicalField this 'f_contentType) l_contentType)))
  this)

    
(unless (fboundp 'jm_setStoreFront_1) (cl-defgeneric jm_setStoreFront_1 (this p1)))
(cl-defmethod jm_setStoreFront_1 ((this SearchRequest) l_storeFront)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFront) l_storeFront))))

    
(unless (fboundp 'jm_setParams_1) (cl-defgeneric jm_setParams_1 (this p1)))
(cl-defmethod jm_setParams_1 ((this SearchRequest) l_searchParams)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_searchParams) l_searchParams))))

    
(unless (fboundp 'jm_setXslFile_1) (cl-defgeneric jm_setXslFile_1 (this p1)))
(cl-defmethod jm_setXslFile_1 ((this SearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xslFile) l_value))))

    
(unless (fboundp 'jm_setFileBaseName_1) (cl-defgeneric jm_setFileBaseName_1 (this p1)))
(cl-defmethod jm_setFileBaseName_1 ((this SearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageName) l_value))))

    
(unless (fboundp 'jm_setContentType_1) (cl-defgeneric jm_setContentType_1 (this p1)))
(cl-defmethod jm_setContentType_1 ((this SearchRequest) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contentType) l_value))))

    
(unless (fboundp 'jm_getStoreFront_0) (cl-defgeneric jm_getStoreFront_0 (this)))
(cl-defmethod jm_getStoreFront_0 ((this SearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_storeFront)))))

    
(unless (fboundp 'jm_getParams_0) (cl-defgeneric jm_getParams_0 (this)))
(cl-defmethod jm_getParams_0 ((this SearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_searchParams)))))

    
(unless (fboundp 'jm_getXslFile_0) (cl-defgeneric jm_getXslFile_0 (this)))
(cl-defmethod jm_getXslFile_0 ((this SearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_xslFile)))))

    
(unless (fboundp 'jm_getFileBaseName_0) (cl-defgeneric jm_getFileBaseName_0 (this)))
(cl-defmethod jm_getFileBaseName_0 ((this SearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pageName)))))

    
(unless (fboundp 'jm_getContentType_0) (cl-defgeneric jm_getContentType_0 (this)))
(cl-defmethod jm_getContentType_0 ((this SearchRequest))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contentType)))))

    
(unless (fboundp 'jm_getFileBaseNameNode_1) (cl-defgeneric jm_getFileBaseNameNode_1 (this p1)))
(cl-defmethod jm_getFileBaseNameNode_1 ((this SearchRequest) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (SearchData.jstatic_FILENAME) (jm_getFileBaseName_0 this))))))
(JR.inheritStatics "SearchRequest" "AbContext")


(JR.classPackage "SearchRequest" "org.allbinary.logic.control.search")

