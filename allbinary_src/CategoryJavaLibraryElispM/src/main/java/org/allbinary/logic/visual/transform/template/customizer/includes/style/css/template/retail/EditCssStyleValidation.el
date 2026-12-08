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

(defclass EditCssStyleValidation (CssStyleValidation)
  ())

(JR.registerInterfaces (quote EditCssStyleValidation) (quote (ValidationInterface DomNodeInterface )))

    
(defun EditCssStyleValidation.jnew_0 ()
  (let ((this (make-instance 'EditCssStyleValidation)))
    (EditCssStyleValidation.jinit_0 this)
    this))

(defun EditCssStyleValidation.jinit_0 (this)
  (JR.superInit "CssStyleValidation" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun EditCssStyleValidation.jnew_1 (l_document)
  (let ((this (make-instance 'EditCssStyleValidation)))
    (EditCssStyleValidation.jinit_1 this l_document)
    this))

(defun EditCssStyleValidation.jinit_1 (this l_document)
  (JR.overload (list
    (list (function EditCssStyleValidation.jinit_1__1) (list "?" "L:Document"))
    (list (function EditCssStyleValidation.jinit_1__2) (list "?" "L:HashMap"))) this l_document))

(defun EditCssStyleValidation.jinit_1__1 (this l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CssStyleValidation" 1 this l_document) nil)))
  this)

    
(defun EditCssStyleValidation.jinit_1__2 (this l_hashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CssStyleValidation" 1 this l_hashMap) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this EditCssStyleValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote CssStyleValidation) (function jm_isValid_0) this)))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this EditCssStyleValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote CssStyleValidation) (function jm_validationInfo_0) this)))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this EditCssStyleValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this EditCssStyleValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this EditCssStyleValidation) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node l_styleNode l_size l_styleDomNodeInterface l_i)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document (slot-value (StylesData.jm_getInstance_0) 'f_NAME)))
        (setf l_styleNode (jm_createElement_1 l_document (slot-value (StyleData.jm_getInstance_0) 'f_NAME)))
        (jm_appendChild_1 l_node l_styleNode)
        (jm_appendChild_1 l_styleNode (jm_toXmlNode_1 (ColorsView.jnew_0) l_document))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_cssStyleElementVector)))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_styleDomNodeInterface (jm_get_1 (JR.lexicalField this 'f_cssStyleElementVector) l_i))
            (jm_appendChild_1 l_styleNode (jm_toXmlNode_1 l_styleDomNodeInterface l_document)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node)))))
(JR.inheritStatics "EditCssStyleValidation" "CssStyleValidation")
(JR.inheritStatics "EditCssStyleValidation" "ValidationInterface")
(JR.inheritStatics "EditCssStyleValidation" "DomNodeInterface")


(JR.classPackage "EditCssStyleValidation" "org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail")

