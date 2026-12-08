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
;;;; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

(defclass TitleNotRequiredValidation (TitleView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote TitleNotRequiredValidation) (quote (ValidationInterface )))

    
(defun TitleNotRequiredValidation.jnew_0 ()
  (let ((this (make-instance 'TitleNotRequiredValidation)))
    (TitleNotRequiredValidation.jinit_0 this)
    this))

(defun TitleNotRequiredValidation.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TitleView" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(defun TitleNotRequiredValidation.jnew_1 (l_node)
  (let ((this (make-instance 'TitleNotRequiredValidation)))
    (TitleNotRequiredValidation.jinit_1 this l_node)
    this))

(defun TitleNotRequiredValidation.jinit_1 (this l_node)
  (JR.overload (list
    (list (function TitleNotRequiredValidation.jinit_1__1) (list "?" "L:Node"))
    (list (function TitleNotRequiredValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_node))

(defun TitleNotRequiredValidation.jinit_1__1 (this l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TitleView" 1 this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(defun TitleNotRequiredValidation.jinit_1__2 (this l_hashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TitleView" 1 this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this TitleNotRequiredValidation))
  (let (l_valid l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_valid t)
            (if (not (jm_isValidNotRequired_3 (StringValidationUtil.jm_getInstance_0) (jm_getTitle_0 this) 0 (slot-value (TitleData.jm_getInstance_0) 'f_MAXLEN)))
                (progn
                (setf l_valid nil)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Title: ")
                (jm_append_1 l_stringBuffer (jm_getTitle_0 this))
                (jm_append_1 l_stringBuffer "End: ")
                (jm_appendboolean_1 l_stringBuffer l_valid)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_valid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this TitleNotRequiredValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Title is not valid.")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this TitleNotRequiredValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this TitleNotRequiredValidation) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "TitleNotRequiredValidation" "TitleView")
(JR.inheritStatics "TitleNotRequiredValidation" "ValidationInterface")


(JR.classPackage "TitleNotRequiredValidation" "org.allbinary.logic.visual.transform.template.customizer.widgets.title")

