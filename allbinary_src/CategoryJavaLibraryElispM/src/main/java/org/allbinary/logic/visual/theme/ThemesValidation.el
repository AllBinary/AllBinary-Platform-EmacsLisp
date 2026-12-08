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
;;;; package org.allbinary.logic.visual.theme

(defclass ThemesValidation (Validation)
  ((f_themeVector :initform nil)))

(JR.registerInterfaces (quote ThemesValidation) (quote (DomNodeInterface )))

    
(defun ThemesValidation.jnew_0 ()
  (let ((this (make-instance 'ThemesValidation)))
    (ThemesValidation.jinit_0 this)
    this))

(defun ThemesValidation.jinit_0 (this)
  (JR.superInit "Validation" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_themeVector) (BasicArrayListD.jnew_0))))
  this)

    
(defun ThemesValidation.jnew_1 (l_node)
  (let ((this (make-instance 'ThemesValidation)))
    (ThemesValidation.jinit_1 this l_node)
    this))

(defun ThemesValidation.jinit_1 (this l_node)
  (JR.overload (list
    (list (function ThemesValidation.jinit_1__1) (list "?" "L:Node"))
    (list (function ThemesValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_node))

(defun ThemesValidation.jinit_1__1 (this l_node)
  (JR.superInit "Validation" 0 this)
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ThemesValidation.jinit_1__2 (this l_hashMap)
  (JR.superInit "Validation" 0 this)
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ThemesValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ThemesValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ThemesValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ThemesValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ThemesValidation) l_document)
  (let (l_node l_size l_themeDomNodeInterface l_i)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (ThemesData.jm_getInstance_0) 'f_NAME)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_themeVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_themeDomNodeInterface (jm_get_1 (JR.lexicalField this 'f_themeVector) l_i))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_themeDomNodeInterface l_document)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "ThemesValidation" "Validation")
(JR.inheritStatics "ThemesValidation" "DomNodeInterface")


(JR.classPackage "ThemesValidation" "org.allbinary.logic.visual.theme")

