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
;;;; package org.allbinary.data.tree.dom

(defclass SimpleTransform (JObject)
  ((f_xsltFilePath :initform nil)
   (f_dataFilePath :initform nil)))

    
(defun SimpleTransform.jnew_2 (l_xsltFilePath l_dataFilePath)
  (let ((this (make-instance 'SimpleTransform)))
    (SimpleTransform.jinit_2 this l_xsltFilePath l_dataFilePath)
    this))

(defun SimpleTransform.jinit_2 (this l_xsltFilePath l_dataFilePath)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xsltFilePath) l_xsltFilePath)
        (setf (JR.lexicalField this 'f_dataFilePath) l_dataFilePath)))
  this)

    
(unless (fboundp 'jm_transform_0) (cl-defgeneric jm_transform_0 (this)))
(cl-defmethod jm_transform_0 ((this SimpleTransform))
  (let (l_inputStream l_document l_result)
    (cl-block jreturn
        (setf l_inputStream (AbFileLocalInputStream.jnew_1 (AbFile.jm_createAbFileFromAbPath_1 (JR.lexicalField this 'f_xsltFilePath))))
        (setf l_document (DomDocumentHelper.jm_create_1 (AbFileLocalInputStream.jnew_1 (AbFile.jm_createAbFileFromAbPath_1 (JR.lexicalField this 'f_dataFilePath)))))
        (setf l_result (jm_translate_2 (XslHelper.jm_getInstance_0) (StreamSource.jnew_1 l_inputStream) (StreamSource.jnew_1 (StringBufferInputStream.jnew_1 (XmlDocumentHelper.jm_toString_1 l_document)))))
        (cl-return-from jreturn l_result))))


(JR.classPackage "SimpleTransform" "org.allbinary.data.tree.dom")

