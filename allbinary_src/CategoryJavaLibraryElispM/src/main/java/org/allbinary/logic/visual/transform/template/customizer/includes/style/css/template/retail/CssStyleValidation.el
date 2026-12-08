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
;;;; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

(defclass CssStyleValidation (Validation)
  ((f_logUtil :initform nil)
   (f_cssStyleElementVector :initform nil)))

(JR.registerInterfaces (quote CssStyleValidation) (quote (DomNodeInterface )))

    
(defun CssStyleValidation.jnew_0 ()
  (let ((this (make-instance 'CssStyleValidation)))
    (CssStyleValidation.jinit_0 this)
    this))

(defun CssStyleValidation.jinit_0 (this)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssStyleElementVector) (BasicArrayListD.jnew_0))))
  this)

    
(defun CssStyleValidation.jnew_1 (l_document)
  (let ((this (make-instance 'CssStyleValidation)))
    (CssStyleValidation.jinit_1 this l_document)
    this))

(defun CssStyleValidation.jinit_1 (this l_document)
  (JR.overload (list
    (list (function CssStyleValidation.jinit_1__1) (list "?" "L:Document"))
    (list (function CssStyleValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_document))

(defun CssStyleValidation.jinit_1__1 (this l_document)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssStyleElementVector) (jm_getInstance_1 (StylesValidationFactory.jm_getInstance_0) l_document))))
  this)

    
(defun CssStyleValidation.jinit_1__2 (this l_hashMap)
  (JR.superInit "Validation" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssStyleElementVector) (StylesValidationFactory.jm_getInstance_1 l_hashMap))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this CssStyleValidation))
  (let (l_isValid l_size l_styleValidationInterface l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_cssStyleElementVector)))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_styleValidationInterface (jm_get_1 (JR.lexicalField this 'f_cssStyleElementVector) l_i))
                (if (not (jm_booleanValue_0 (jm_isValid_0 l_styleValidationInterface)))
                    (progn
                    (setf l_isValid nil))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "End: " (JR.str l_isValid)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this CssStyleValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this CssStyleValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this CssStyleValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CssStyleValidation) l_document)
  (let (l_node l_styleNode l_size l_styleDomNodeInterface l_i)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (StylesData.jm_getInstance_0) 'f_NAME)))
        (setf l_styleNode (jm_createElement_1 l_document (slot-value (StyleData.jm_getInstance_0) 'f_NAME)))
        (jm_appendChild_1 l_node l_styleNode)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_cssStyleElementVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_styleDomNodeInterface (jm_get_1 (JR.lexicalField this 'f_cssStyleElementVector) l_i))
            (jm_appendChild_1 l_styleNode (jm_toXmlNode_1 l_styleDomNodeInterface l_document)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "CssStyleValidation" "Validation")
(JR.inheritStatics "CssStyleValidation" "DomNodeInterface")


(JR.classPackage "CssStyleValidation" "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail")

