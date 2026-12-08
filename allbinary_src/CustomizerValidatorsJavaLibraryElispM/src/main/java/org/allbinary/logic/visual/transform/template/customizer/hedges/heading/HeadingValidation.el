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
;;;; package org.allbinary.logic.visual.transform.template.customizer.hedges.heading

(defclass HeadingValidation (Validation)
  ((f_logUtil :initform nil)
   (f_title :initform nil)
   (f_logo :initform nil)))

(JR.registerInterfaces (quote HeadingValidation) (quote (DomNodeInterface )))

    
(defun HeadingValidation.jnew_0 ()
  (let ((this (make-instance 'HeadingValidation)))
    (HeadingValidation.jinit_0 this)
    this))

(defun HeadingValidation.jinit_0 (this)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) (TitleValidation.jnew_0))
        (setf (JR.lexicalField this 'f_logo) (LogoValidation.jnew_0))))
  this)

    
(defun HeadingValidation.jnew_1 (l_document)
  (let ((this (make-instance 'HeadingValidation)))
    (HeadingValidation.jinit_1 this l_document)
    this))

(defun HeadingValidation.jinit_1 (this l_document)
  (JR.overload (list
    (list (function HeadingValidation.jinit_1__1) (list "?" "L:Document"))
    (list (function HeadingValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_document))

(defun HeadingValidation.jinit_1__1 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_headingNodeList l_titleNode l_logoNode)
    (cl-block jreturn
        (setf l_headingNodeList (jm_getElementsByTagName_1 l_document (HeadingData.jstatic_NAME)))
        (setf l_titleNode (DomSearchHelper.jm_getNode_2 (slot-value (TitleData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 (jm_item_1 l_headingNodeList 0))))
        (setf l_logoNode (DomSearchHelper.jm_getNode_2 (slot-value (LogoData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 (jm_item_1 l_headingNodeList 0))))
        (setf (JR.lexicalField this 'f_title) (TitleValidation.jnew_1 l_titleNode))
        (setf (JR.lexicalField this 'f_logo) (LogoValidation.jnew_1 l_logoNode))))
  this)

    
(defun HeadingValidation.jinit_1__2 (this l_hashMap)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this HeadingValidation) l_hashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_title) (TitleValidation.jnew_1 l_hashMap))
        (setf (JR.lexicalField this 'f_logo) (LogoValidation.jnew_1 l_hashMap)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this HeadingValidation))
  (let (l_valid l_titleValid l_logoValid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (setf l_titleValid t)
            (setf l_logoValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_title))))
                (progn
                (setf l_titleValid nil)))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_logo))))
                (progn
                (setf l_logoValid nil))
                (progn
                (jm_processLogoFile_0 (JR.lexicalField this 'f_logo))))
            (if (and (not (jm_booleanValue_0 l_titleValid)) (not (jm_booleanValue_0 l_logoValid)))
                (progn
                (setf l_valid nil)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "HeadingValidation: " (JR.str l_valid)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this HeadingValidation))
  (let (l_valid l_titleValid l_logoValid l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_valid t)
            (setf l_titleValid t)
            (setf l_logoValid t)
            (setf l_stringBuffer (StringMaker.jnew_0))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_title))))
                (progn
                (setf l_titleValid nil)))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_logo))))
                (progn
                (setf l_logoValid nil)))
            (if (and (not (jm_booleanValue_0 l_titleValid)) (not (jm_booleanValue_0 l_logoValid)))
                (progn
                (setf l_valid nil)))
            (if (not (jm_booleanValue_0 l_valid))
                (progn
                (jm_append_1 l_stringBuffer "Include a title and/or logo for the header.")))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this HeadingValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this HeadingValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this HeadingValidation) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (HeadingData.jstatic_NAME)))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (JR.lexicalField this 'f_logo) l_document))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (JR.lexicalField this 'f_title) l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "HeadingValidation" "Validation")
(JR.inheritStatics "HeadingValidation" "DomNodeInterface")


(JR.classPackage "HeadingValidation" "org.allbinary.logic.visual.transform.template.customizer.hedges.heading")

