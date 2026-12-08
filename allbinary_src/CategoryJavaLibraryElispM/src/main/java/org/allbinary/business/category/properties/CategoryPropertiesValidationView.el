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
;;;; package org.allbinary.business.category.properties

(defclass CategoryPropertiesValidationView (CategoryPropertiesView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote CategoryPropertiesValidationView) (quote (ValidationInterface )))

    
(defun CategoryPropertiesValidationView.jnew_1 (l_categoryPropertiesInterface)
  (let ((this (make-instance 'CategoryPropertiesValidationView)))
    (CategoryPropertiesValidationView.jinit_1 this l_categoryPropertiesInterface)
    this))

(defun CategoryPropertiesValidationView.jinit_1 (this l_categoryPropertiesInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryPropertiesView" 1 this l_categoryPropertiesInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this CategoryPropertiesValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isValid_0 (JR.lexicalField this 'f_categoryPropertiesInterface))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this CategoryPropertiesValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_categoryPropertiesInterface)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation info error" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Data"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this CategoryPropertiesValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this CategoryPropertiesValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "CategoryPropertiesValidationView" "CategoryPropertiesView")
(JR.inheritStatics "CategoryPropertiesValidationView" "ValidationInterface")


(JR.classPackage "CategoryPropertiesValidationView" "org.allbinary.business.category.properties")

