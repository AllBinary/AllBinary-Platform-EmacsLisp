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

(defclass ThemePropertiesView (JObject)
  ((f_themeInterface :initform nil)))

(JR.registerInterfaces (quote ThemePropertiesView) (quote (DomNodeInterface )))

    
(defun ThemePropertiesView.jnew_1 (l_themeInterface)
  (let ((this (make-instance 'ThemePropertiesView)))
    (ThemePropertiesView.jinit_1 this l_themeInterface)
    this))

(defun ThemePropertiesView.jinit_1 (this l_themeInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_themeInterface) l_themeInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ThemePropertiesView) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ThemeData.jm_getInstance_0) 'f_NAME) (jm_toHashMap_0 (JR.lexicalField this 'f_themeInterface))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "ThemePropertiesView" "DomNodeInterface")


(JR.classPackage "ThemePropertiesView" "org.allbinary.logic.visual.theme")

