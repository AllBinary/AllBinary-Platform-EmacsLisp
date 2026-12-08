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

(defclass CssPropertyValues (JObject)
  ((f_logUtil :initform nil)
   (f_propertyValueVector :initform nil)))

(JR.registerInterfaces (quote CssPropertyValues) (quote (DomNodeInterface )))

    
(defun CssPropertyValues.jnew_0 ()
  (let ((this (make-instance 'CssPropertyValues)))
    (CssPropertyValues.jinit_0 this)
    this))

(defun CssPropertyValues.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_propertyValueVector) (BasicArrayListD.jnew_0))))
  this)

    
(defun CssPropertyValues.jnew_1 (l_node)
  (let ((this (make-instance 'CssPropertyValues)))
    (CssPropertyValues.jinit_1 this l_node)
    this))

(defun CssPropertyValues.jinit_1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_indexPropertyValueHashMap l_cssPropertyNodeVector l_size l_cssPropertyValueNode l_valueNode l_propertyValue l_indexNode l_indexValue l_index l_size2 l_indexInt)
    (cl-block jreturn
        (setf l_indexPropertyValueHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf (JR.lexicalField this 'f_propertyValueVector) (BasicArrayListD.jnew_0))
        (setf l_cssPropertyNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (CssPropertyValueData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_node)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STYLE))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Properties: " (JR.str (jm_size_0 l_cssPropertyNodeVector))) this "CssProperties()")))
        (setf l_size (jm_size_0 l_cssPropertyNodeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_cssPropertyValueNode (jm_get_1 l_cssPropertyNodeVector l_index))
            (setf l_valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_cssPropertyValueNode)))
            (setf l_propertyValue (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_STYLE))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Property Value: " l_propertyValue) this "CssProperties()")))
            (setf l_indexNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_INDEX) (jm_getChildNodes_0 l_cssPropertyValueNode)))
            (setf l_indexValue (DomNodeHelper.jm_getTextNodeValue_1 l_indexNode))
            (jm_put_2 l_indexPropertyValueHashMap l_indexValue l_propertyValue))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_size2 (jm_size_0 (jm_keySet_0 l_indexPropertyValueHashMap)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_indexInt l_index)
            (setf l_propertyValue (jm_get_1 l_indexPropertyValueHashMap (jm_toString_0 l_indexInt)))
            (jm_add_1 (JR.lexicalField this 'f_propertyValueVector) l_propertyValue))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this CssPropertyValues))
  (let (l_commonSeps l_cssPropertyValueData l_hashMap l_stringBuffer l_size l_value l_index)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_cssPropertyValueData (CssPropertyValueData.jm_getInstance_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_propertyValueVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_value (jm_get_1 (JR.lexicalField this 'f_propertyValueVector) l_index))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer (slot-value l_cssPropertyValueData 'f_NAME))
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_BRACKET_OPEN))
            (jm_appendint_1 l_stringBuffer l_index)
            (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_BRACKET_CLOSE))
            (jm_put_2 l_hashMap (jm_toString_0 l_stringBuffer) l_value)
            (setf l_index (JR.i32 (+ l_index 1))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CssPropertyValues) l_document)
  (let (l_hashMap)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_hashMap (jm_toHashMap_0 this))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "CssPropertyValues HashMap: " (jm_toString_0 l_hashMap)) this "toXmlNode()")))
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueIndexNodes_4 l_document (slot-value (CssPropertyData.jm_getInstance_0) 'f_VALUES) (slot-value (CssPropertyValueData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_propertyValueVector))))))
(JR.inheritStatics "CssPropertyValues" "DomNodeInterface")


(JR.classPackage "CssPropertyValues" "org.allbinary.logic.visual.dhtml.style.css.property")

