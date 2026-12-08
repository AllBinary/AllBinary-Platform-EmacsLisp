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

(defclass CategoryPropertiesView (JObject)
  ((f_categoryPropertiesInterface :initform nil)))

(JR.registerInterfaces (quote CategoryPropertiesView) (quote (DomNodeInterface )))

    
(defun CategoryPropertiesView.jnew_1 (l_categoryPropertiesInterface)
  (let ((this (make-instance 'CategoryPropertiesView)))
    (CategoryPropertiesView.jinit_1 this l_categoryPropertiesInterface)
    this))

(defun CategoryPropertiesView.jinit_1 (this l_categoryPropertiesInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) l_categoryPropertiesInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CategoryPropertiesView) l_document)
  (let (l_categoryNode l_newCategoryNode)
    (cl-block jreturn
        (setf l_categoryNode (jm_createElement_1 l_document (slot-value (CategoryData.jm_getInstance_0) 'f_NAME)))
        (setf l_newCategoryNode l_categoryNode)
        (jm_setAttribute_2 l_newCategoryNode (slot-value (CategoryData.jm_getInstance_0) 'f_LABEL) (jm_getValue_0 (JR.lexicalField this 'f_categoryPropertiesInterface)))
        (cl-return-from jreturn l_categoryNode))))
(JR.inheritStatics "CategoryPropertiesView" "DomNodeInterface")


(JR.classPackage "CategoryPropertiesView" "org.allbinary.business.category.properties")

