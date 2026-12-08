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
;;;; II
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.transform.template.customizer.includes.meta

(defclass MetasValidation (Validation)
  ((f_logUtil :initform nil)
   (f_storeFrontInterface :initform nil)
   (f_metaValidationVector :initform nil)))

(JR.registerInterfaces (quote MetasValidation) (quote (DomNodeInterface )))

    
(defun MetasValidation.jnew_1 (l_storeName)
  (let ((this (make-instance 'MetasValidation)))
    (MetasValidation.jinit_1 this l_storeName)
    this))

(defun MetasValidation.jinit_1 (this l_storeName)
  (JR.overload (list
    (list (function MetasValidation.jinit_1__1) (list "?" "S"))
    (list (function MetasValidation.jinit_1__2) (list "?" "L:Document"))) this l_storeName))

(defun MetasValidation.jinit_1__1 (this l_storeName)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_contentValue l_keywordsMetaValidation l_abstractMetaValidation l_descriptionMetaValidation)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))
        (setf (JR.lexicalField this 'f_metaValidationVector) (BasicArrayListD.jnew_0))
        (setf l_contentValue (JR.concat (jm_getName_0 (JR.lexicalField this 'f_storeFrontInterface)) " E-Commerce Site"))
        (setf l_keywordsMetaValidation (MetaValidation.jnew_4 (slot-value (HtmlMetaAttributeDataFactory.jm_getInstance_0) 'f_NAME) "Keywords" (slot-value (HtmlMetaAttributeValuesData.jm_getInstance_0) 'f_KEYWORDS) l_contentValue))
        (setf l_abstractMetaValidation (MetaValidation.jnew_4 (slot-value (HtmlMetaAttributeDataFactory.jm_getInstance_0) 'f_NAME) "Abstract" (slot-value (HtmlMetaAttributeValuesData.jm_getInstance_0) 'f_ABSTRACT) l_contentValue))
        (setf l_descriptionMetaValidation (MetaValidation.jnew_4 (slot-value (HtmlMetaAttributeDataFactory.jm_getInstance_0) 'f_NAME) "Description" (slot-value (HtmlMetaAttributeValuesData.jm_getInstance_0) 'f_DESCRIPTION) l_contentValue))
        (jm_add_1 (JR.lexicalField this 'f_metaValidationVector) l_keywordsMetaValidation)
        (jm_add_1 (JR.lexicalField this 'f_metaValidationVector) l_abstractMetaValidation)
        (jm_add_1 (JR.lexicalField this 'f_metaValidationVector) l_descriptionMetaValidation)))
  this)

    
(defun MetasValidation.jinit_1__2 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this MetasValidation))
  (let (l_valid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this MetasValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this MetasValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this MetasValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this MetasValidation) l_document)
  (let (l_node l_metaArray l_size l_metaValidation l_i)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (HtmlMetasData.jm_getInstance_0) 'f_NAME)))
        (setf l_metaArray (jm_toArrayType_1 (JR.lexicalField this 'f_metaValidationVector) (JR.newArray nil (jm_size_0 (JR.lexicalField this 'f_metaValidationVector)))))
        (setf l_size (length l_metaArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_metaValidation (aref l_metaArray l_i))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_metaValidation l_document)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "MetasValidation" "Validation")
(JR.inheritStatics "MetasValidation" "DomNodeInterface")


(JR.classPackage "MetasValidation" "org.allbinary.logic.visual.transform.template.customizer.includes.meta")

