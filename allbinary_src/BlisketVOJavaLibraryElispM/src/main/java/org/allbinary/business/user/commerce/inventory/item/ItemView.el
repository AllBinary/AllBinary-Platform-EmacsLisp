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

(defclass ItemView (JObject)
  ((f_itemInterface :initform nil)
   (f_vector :initform nil)))

    
(defun ItemView.jnew_2 (l_itemInterface l_vector)
  (let ((this (make-instance 'ItemView)))
    (ItemView.jinit_2 this l_itemInterface l_vector)
    this))

(defun ItemView.jinit_2 (this l_itemInterface l_vector)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_itemInterface) l_itemInterface)
        (setf (JR.lexicalField this 'f_vector) l_vector)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ItemView) l_document)
  (let (l_hashMap l_keySet l_node l_basicItemView l_stringUtil l_nameArray l_size l_name l_value l_index l_shippingAddressNode)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_itemInterface)))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_node (jm_createElement_1 l_document (ItemData.jstatic_ITEM)))
        (setf l_basicItemView (BasicItemView.jnew_2 (JR.lexicalField this 'f_itemInterface) (JR.lexicalField this 'f_vector)))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_basicItemView l_document))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_nameArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_nameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_name (aref l_nameArray l_index))
            (setf l_value (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 l_stringUtil l_value))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf l_shippingAddressNode (jm_createElement_1 l_document (StreetAddressData.jstatic_NAME)))
        (jm_appendChild_1 l_shippingAddressNode (jm_toXmlNode_1 (jm_getShippingAddress_0 (JR.lexicalField this 'f_itemInterface)) l_document))
        (cl-return-from jreturn l_node))))


(JR.classPackage "ItemView" "org.allbinary.business.user.commerce.inventory.item")

