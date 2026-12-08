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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass BasicItemView (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_basicItemData :initform nil)
   (f_itemInterface :initform nil)
   (f_vector :initform nil)))

(JR.registerInterfaces (quote BasicItemView) (quote (DomNodeInterface )))

    
(defun BasicItemView.jnew_2 (l_itemInterface l_vector)
  (let ((this (make-instance 'BasicItemView)))
    (BasicItemView.jinit_2 this l_itemInterface l_vector)
    this))

(defun BasicItemView.jinit_2 (this l_itemInterface l_vector)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_itemInterface) l_itemInterface)
        (setf (JR.lexicalField this 'f_vector) l_vector)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this BasicItemView) l_document)
  (let (l_hashMap l_EMPTY_STRING l_stringUtil l_keySet l_node l_nameArray l_size2 l_name l_value l_index l_totalNode l_size l_domNodeInterface l_customNode)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_PRODUCTSEARCHLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "toXmlNode")))
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_itemInterface)))
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE) l_EMPTY_STRING)
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_node (jm_createElement_1 l_document (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ITEM)))
        (setf l_nameArray (jm_toArray_0 l_keySet))
        (setf l_size2 (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size2)
                (cl-block jcontinue
            (setf l_name (aref l_nameArray l_index))
            (setf l_value (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 l_stringUtil l_value))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_totalNode (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (JR.lexicalField this 'f_basicItemData) 'f_TOTAL) (JR.toString (jm_getTotal_0 (JR.lexicalField this 'f_itemInterface)))))
        (jm_appendChild_1 l_node l_totalNode)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_domNodeInterface (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
            (setf l_customNode (jm_toXmlNode_1 l_domNodeInterface l_document))
            (jm_appendChild_1 l_node l_customNode))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this BasicItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this BasicItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "BasicItemView" "DomNodeInterface")


(JR.classPackage "BasicItemView" "org.allbinary.business.user.commerce.inventory.item")

