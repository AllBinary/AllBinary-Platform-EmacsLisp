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
;;;; package org.allbinary.logic.visual.dhtml.style.css.property

(defclass CssPropertyView (JObject)
  ((f_commonStrings :initform nil)
   (f_cssProperty :initform nil)))

(JR.registerInterfaces (quote CssPropertyView) (quote (DomNodeInterface )))

    
(defun CssPropertyView.jnew_1 (l_name)
  (let ((this (make-instance 'CssPropertyView)))
    (CssPropertyView.jinit_1 this l_name)
    this))

(defun CssPropertyView.jinit_1 (this l_name)
  (JR.overload (list
    (list (function CssPropertyView.jinit_1__1) (list "?" "S"))
    (list (function CssPropertyView.jinit_1__2) (list "?" "L:Node"))
    (list (function CssPropertyView.jinit_1__3) (list "?" "L:CssProperty"))) this l_name))

(defun CssPropertyView.jinit_1__1 (this l_name)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssProperty) (CssProperty.jnew_1 l_name))))
  this)

    
(defun CssPropertyView.jinit_1__2 (this l_node)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssProperty) (CssProperty.jnew_1 l_node))))
  this)

    
(defun CssPropertyView.jinit_1__3 (this l_cssProperty)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_cssProperty) l_cssProperty)))
  this)

    
(unless (fboundp 'jm_getProperty_0) (cl-defgeneric jm_getProperty_0 (this)))
(cl-defmethod jm_getProperty_0 ((this CssPropertyView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_cssProperty)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CssPropertyView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toXmlNode_1 (JR.lexicalField this 'f_cssProperty) l_document)))))
(JR.inheritStatics "CssPropertyView" "DomNodeInterface")


(JR.classPackage "CssPropertyView" "org.allbinary.logic.visual.dhtml.style.css.property")

