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
;;;; package org.allbinary.logic.visual.transform.template.customizer.bodies

(defclass GenericBodyValidation (Validation)
  ((f_logUtil :initform nil)
   (f_body :initform nil)))

(JR.registerInterfaces (quote GenericBodyValidation) (quote (DomNodeInterface )))

    
(defun GenericBodyValidation.jnew_0 ()
  (let ((this (make-instance 'GenericBodyValidation)))
    (GenericBodyValidation.jinit_0 this)
    this))

(defun GenericBodyValidation.jinit_0 (this)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_body) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
  this)

    
(defun GenericBodyValidation.jnew_1 (l_document)
  (let ((this (make-instance 'GenericBodyValidation)))
    (GenericBodyValidation.jinit_1 this l_document)
    this))

(defun GenericBodyValidation.jinit_1 (this l_document)
  (JR.overload (list
    (list (function GenericBodyValidation.jinit_1__1) (list "?" "L:Document"))
    (list (function GenericBodyValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_document))

(defun GenericBodyValidation.jinit_1__1 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_nodeList l_aBodyNode l_aBodyValueNode l_index)
    (cl-block jreturn
        (setf l_nodeList (jm_getElementsByTagName_1 l_document (slot-value (BodyData.jm_getInstance_0) 'f_NAME)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_aBodyNode (jm_item_1 l_nodeList l_index))
            (setf l_aBodyValueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_aBodyNode)))
            (setf (JR.lexicalField this 'f_body) (DomNodeHelper.jm_getTextNodeValue_1 l_aBodyValueNode)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(defun GenericBodyValidation.jinit_1__2 (this l_hashMap)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this l_hashMap)))
  this)

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this GenericBodyValidation) l_hashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_body) (jm_get_1 l_hashMap (slot-value (BodyData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this GenericBodyValidation))
  (let (l_isValid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (if (not (jm_isValidNotRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_body) (slot-value (BodyData.jm_getInstance_0) 'f_MIN) (AbSqlData.jstatic_MAXBLOB)))
                (progn
                (setf l_isValid nil)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "BodyValidation: " (JR.str l_isValid)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this GenericBodyValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (progn
                (jm_append_1 l_stringBuffer "Error: Data submitted is < ")
                (jm_appendint_1 l_stringBuffer (slot-value (BodyData.jm_getInstance_0) 'f_MIN))
                (jm_append_1 l_stringBuffer " or > ")
                (jm_appendint_1 l_stringBuffer (AbSqlData.jstatic_MAXBLOB)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this GenericBodyValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this GenericBodyValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericBodyValidation) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (BodyData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_body)))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "GenericBodyValidation" "Validation")
(JR.inheritStatics "GenericBodyValidation" "DomNodeInterface")


(JR.classPackage "GenericBodyValidation" "org.allbinary.logic.visual.transform.template.customizer.bodies")

