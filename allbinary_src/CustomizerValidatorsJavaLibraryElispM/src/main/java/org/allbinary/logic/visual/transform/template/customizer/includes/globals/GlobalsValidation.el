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
;;;; package org.allbinary.logic.visual.transform.template.customizer.includes.globals

(defclass GlobalsValidation (Validation)
  ((f_logUtil :initform nil)
   (f_storeFrontInterface :initform nil)))

(JR.registerInterfaces (quote GlobalsValidation) (quote (DomNodeInterface )))

    
(defun GlobalsValidation.jnew_1 (l_storeName)
  (let ((this (make-instance 'GlobalsValidation)))
    (GlobalsValidation.jinit_1 this l_storeName)
    this))

(defun GlobalsValidation.jinit_1 (this l_storeName)
  (JR.overload (list
    (list (function GlobalsValidation.jinit_1__1) (list "?" "S"))
    (list (function GlobalsValidation.jinit_1__2) (list "?" "L:Document"))) this l_storeName))

(defun GlobalsValidation.jinit_1__1 (this l_storeName)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontInterface) (StoreFrontFactory.jm_getInstance_1 l_storeName))))
  this)

    
(defun GlobalsValidation.jinit_1__2 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this GlobalsValidation))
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
(cl-defmethod jm_validationInfo_0 ((this GlobalsValidation))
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
(cl-defmethod jm_toValidationInfoDoc_0 ((this GlobalsValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this GlobalsValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GlobalsValidation) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (GlobalsData.jstatic_NAME)))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (StoreFrontView.jnew_1 (JR.lexicalField this 'f_storeFrontInterface)) l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "GlobalsValidation" "Validation")
(JR.inheritStatics "GlobalsValidation" "DomNodeInterface")


(JR.classPackage "GlobalsValidation" "org.allbinary.logic.visual.transform.template.customizer.includes.globals")

