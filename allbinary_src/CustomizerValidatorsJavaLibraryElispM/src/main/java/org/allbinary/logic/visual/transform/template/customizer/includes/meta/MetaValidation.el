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
;;;; III
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.visual.transform.template.customizer.includes.meta

(defclass MetaValidation (Validation)
  ((f_logUtil :initform nil)
   (f_label :initform nil)
   (f_name :initform nil)
   (f_httpEquiv :initform nil)
   (f_content :initform nil)))

(JR.registerInterfaces (quote MetaValidation) (quote (DomNodeInterface )))

    
(defun MetaValidation.jnew_4 (l_htmlMetaAttributeData l_label l_attributeValue l_contentValue)
  (let ((this (make-instance 'MetaValidation)))
    (MetaValidation.jinit_4 this l_htmlMetaAttributeData l_label l_attributeValue l_contentValue)
    this))

(defun MetaValidation.jinit_4 (this l_htmlMetaAttributeData l_label l_attributeValue l_contentValue)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_label) l_label)
        (if (jm_equals_1 l_htmlMetaAttributeData (slot-value (HtmlMetaAttributeDataFactory.jm_getInstance_0) 'f_HTTP_EQUIV))
            (progn
            (setf (JR.lexicalField this 'f_httpEquiv) l_attributeValue))
            (if (jm_equals_1 l_htmlMetaAttributeData (slot-value (HtmlMetaAttributeDataFactory.jm_getInstance_0) 'f_NAME))
            (progn
            (setf (JR.lexicalField this 'f_name) l_attributeValue))))
        (setf (JR.lexicalField this 'f_content) l_contentValue)))
  this)

    
(defun MetaValidation.jnew_1 (l_document)
  (let ((this (make-instance 'MetaValidation)))
    (MetaValidation.jinit_1 this l_document)
    this))

(defun MetaValidation.jinit_1 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this MetaValidation))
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
(cl-defmethod jm_validationInfo_0 ((this MetaValidation))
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
(cl-defmethod jm_toValidationInfoDoc_0 ((this MetaValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this MetaValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this MetaValidation))
  (let (l_hashMap l_htmlMetaAttributeDataFactory)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_htmlMetaAttributeDataFactory (HtmlMetaAttributeDataFactory.jm_getInstance_0))
        (jm_put_2 l_hashMap (JR.toString (slot-value (HtmlMetaData.jm_getInstance_0) 'f_LABEL)) (JR.lexicalField this 'f_label))
        (jm_put_2 l_hashMap (JR.toString (slot-value l_htmlMetaAttributeDataFactory 'f_NAME)) (JR.lexicalField this 'f_name))
        (jm_put_2 l_hashMap (JR.toString (slot-value l_htmlMetaAttributeDataFactory 'f_HTTP_EQUIV)) (JR.lexicalField this 'f_httpEquiv))
        (jm_put_2 l_hashMap (JR.toString (slot-value l_htmlMetaAttributeDataFactory 'f_CONTENT)) (JR.lexicalField this 'f_content))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this MetaValidation) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (JR.toString (slot-value (HtmlMetaData.jm_getInstance_0) 'f_NAME)) (jm_toHashMap_0 this)))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "MetaValidation" "Validation")
(JR.inheritStatics "MetaValidation" "DomNodeInterface")


(JR.classPackage "MetaValidation" "org.allbinary.logic.visual.transform.template.customizer.includes.meta")

