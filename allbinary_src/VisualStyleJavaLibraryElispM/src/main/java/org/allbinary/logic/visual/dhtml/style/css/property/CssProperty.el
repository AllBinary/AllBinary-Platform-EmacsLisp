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

(defclass CssProperty (JObject)
  ((f_logUtil :initform nil)
   (f_propertyName :initform nil)
   (f_cssPropertyValues :initform nil)))

(JR.registerInterfaces (quote CssProperty) (quote (DomNodeInterface )))

    
(defun CssProperty.jnew_1 (l_name)
  (let ((this (make-instance 'CssProperty)))
    (CssProperty.jinit_1 this l_name)
    this))

(defun CssProperty.jinit_1 (this l_name)
  (JR.overload (list
    (list (function CssProperty.jinit_1__1) (list "?" "S"))
    (list (function CssProperty.jinit_1__2) (list "?" "L:Node"))) this l_name))

(defun CssProperty.jinit_1__1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertyName) l_name)
        (setf (JR.lexicalField this 'f_cssPropertyValues) (CssPropertyValues.jnew_0))))
  this)

    
(defun CssProperty.jinit_1__2 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_propertyNode l_propertyValuesNode)
    (cl-block jreturn
        (setf l_propertyNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_propertyName) (DomNodeHelper.jm_getTextNodeValue_1 l_propertyNode))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STYLE))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Name: " (jm_getName_0 this)) this "CssProperty()")))
        (setf l_propertyValuesNode (DomSearchHelper.jm_getNode_2 (slot-value (CssPropertyData.jm_getInstance_0) 'f_VALUES) (jm_getChildNodes_0 l_node)))
        (setf (JR.lexicalField this 'f_cssPropertyValues) (CssPropertyValues.jnew_1 l_propertyValuesNode))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this CssProperty))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_propertyName)))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this CssProperty))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value (CssPropertyData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_propertyName))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CssProperty) l_document)
  (let (l_hashMap l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 this))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "CssView HashMap: " (jm_toString_0 l_hashMap)) this "toXmlNode()")))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (CssPropertyData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_propertyName)))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 (JR.lexicalField this 'f_cssPropertyValues) l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "CssProperty" "DomNodeInterface")


(JR.classPackage "CssProperty" "org.allbinary.logic.visual.dhtml.style.css.property")

