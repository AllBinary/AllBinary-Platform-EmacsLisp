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
;;;; package org.allbinary.data.tree.dom

(defclass ModDomHelper (JObject)
  ())

    
(defun ModDomHelper.jnew_0 ()
  (let ((this (make-instance 'ModDomHelper)))
    (ModDomHelper.jinit_0 this)
    this))

(defun ModDomHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ModDomHelper.jm_createTextNode_3 (l_document l_name l_text)
  (let (l_newValueNode l_newValueTextNode)
    (cl-block jreturn
        (setf l_newValueNode (jm_createElement_1 l_document l_name))
        (setf l_newValueTextNode (jm_createTextNode_1 l_document l_text))
        (jm_appendChild_1 l_newValueNode l_newValueTextNode)
        (cl-return-from jreturn l_newValueNode))))

    
(defun ModDomHelper.jm_createValueNode_2 (l_document l_text)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createTextNode_3 l_document (DomData.jstatic_VALUE) l_text)))))

    
(defun ModDomHelper.jm_createNameNode_2 (l_document l_text)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createTextNode_3 l_document (DomData.jstatic_NAME) l_text)))))

    
(defun ModDomHelper.jm_createIndexNode_2 (l_document l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createTextNode_3 l_document (DomData.jstatic_INDEX) (jm_toString_0 l_index))))))

    
(defun ModDomHelper.jm_createNameValueNodes_4__1 (l_document l_elementName l_nameText l_valueText)
  (let (l_newNode)
    (cl-block jreturn
        (setf l_newNode (jm_createElement_1 l_document l_elementName))
        (jm_appendChild_1 l_newNode (ModDomHelper.jm_createNameNode_2 l_document l_nameText))
        (jm_appendChild_1 l_newNode (ModDomHelper.jm_createValueNode_2 l_document l_valueText))
        (cl-return-from jreturn l_newNode))))

    
(defun ModDomHelper.jm_createNameValueNodes_3__1 (l_document l_elementNameAndNameText l_valueText)
  (let (l_newNode)
    (cl-block jreturn
        (setf l_newNode (ModDomHelper.jm_createNameValueNodes_4 l_document l_elementNameAndNameText l_elementNameAndNameText l_valueText))
        (cl-return-from jreturn l_newNode))))

    
(defun ModDomHelper.jm_createNameValueIndexNodes_4__1 (l_document l_elementNameAndNameText l_index l_valueText)
  (let (l_newNode)
    (cl-block jreturn
        (setf l_newNode (ModDomHelper.jm_createNameValueNodes_3 l_document l_elementNameAndNameText l_valueText))
        (jm_appendChild_1 l_newNode (ModDomHelper.jm_createIndexNode_2 l_document l_index))
        (cl-return-from jreturn l_newNode))))

    
(defun ModDomHelper.jm_createNameValueNodes_3__2 (l_document l_rootNode l_hashMap)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document l_rootNode))
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document l_node l_hashMap)))))

    
(defun ModDomHelper.jm_createNameValueNodes_3__3 (l_document l_node l_hashMap)
  (let (l_stringUtil l_keySet l_keyArray l_size l_objectKey l_name l_anyType l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_keyArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_objectKey (aref l_keyArray l_i))
            (setf l_name l_objectKey)
            (setf l_anyType (jm_get_1 l_hashMap l_objectKey))
            (if (null l_anyType)
                (progn
                (setf l_value (slot-value l_stringUtil 'f_EMPTY_STRING))
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (if (stringp l_anyType)
                (progn
                (setf l_value (jm_getNonNull_1 l_stringUtil l_anyType))
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_value)))
                (if (JR.instanceOf l_anyType 'HashMap)
                (progn
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_name l_hashMap)))
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "HashMap value is the wrong instance and is: " (ClassUtil.jm_viewAll_2 l_anyType (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))))))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))

(defun ModDomHelper.jm_createNameValueNodes_3 (l_document l_node l_hashMap)
  (JR.overload (list
    (list (function ModDomHelper.jm_createNameValueNodes_3__1) (list "L:Document" "S" "S"))
    (list (function ModDomHelper.jm_createNameValueNodes_3__2) (list "L:Document" "S" "L:HashMap"))
    (list (function ModDomHelper.jm_createNameValueNodes_3__3) (list "L:Document" "L:Node" "L:HashMap"))) l_document l_node l_hashMap))

    
(defun ModDomHelper.jm_createNameValueNodes_4__2 (l_document l_rootNodeName l_duplicateNodeName l_valueVector)
  (let (l_stringUtil l_node l_size l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_node (jm_createElement_1 l_document l_rootNodeName))
        (setf l_size (jm_size_0 l_valueVector))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_value (jm_getNonNull_1 l_stringUtil (jm_get_1 l_valueVector l_i)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_3 l_document l_duplicateNodeName l_value)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))

(defun ModDomHelper.jm_createNameValueNodes_4 (l_document l_rootNodeName l_duplicateNodeName l_valueVector)
  (JR.overload (list
    (list (function ModDomHelper.jm_createNameValueNodes_4__1) (list "L:Document" "S" "S" "S"))
    (list (function ModDomHelper.jm_createNameValueNodes_4__2) (list "L:Document" "S" "S" "L:BasicArrayList"))) l_document l_rootNodeName l_duplicateNodeName l_valueVector))

    
(defun ModDomHelper.jm_createNameValueIndexNodes_4__2 (l_document l_rootNodeName l_duplicateNodeName l_valueVector)
  (let (l_stringUtil l_node l_size l_value l_index)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_node (jm_createElement_1 l_document l_rootNodeName))
        (setf l_size (jm_size_0 l_valueVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_value (jm_getNonNull_1 l_stringUtil (jm_get_1 l_valueVector l_index)))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueIndexNodes_4 l_document l_duplicateNodeName l_index l_value)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

(defun ModDomHelper.jm_createNameValueIndexNodes_4 (l_document l_rootNodeName l_duplicateNodeName l_valueVector)
  (JR.overload (list
    (list (function ModDomHelper.jm_createNameValueIndexNodes_4__1) (list "L:Document" "S" "I" "S"))
    (list (function ModDomHelper.jm_createNameValueIndexNodes_4__2) (list "L:Document" "S" "S" "L:BasicArrayList"))) l_document l_rootNodeName l_duplicateNodeName l_valueVector))

    
(defun ModDomHelper.jm_createNodeWithValueNodes_3__1 (l_document l_rootNode l_hashMap)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document l_rootNode))
        (cl-return-from jreturn (ModDomHelper.jm_createNodeWithValueNodes_3 l_document l_node l_hashMap)))))

    
(defun ModDomHelper.jm_createNodeWithValueNodes_3__2 (l_document l_node l_hashMap)
  (let (l_stringUtil l_keySet l_keyArray l_size l_name l_anyType l_value l_i)
    (cl-block jreturn
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (setf l_keySet (jm_keySet_0 l_hashMap))
        (setf l_keyArray (jm_toArray_0 l_keySet))
        (setf l_size (length l_keyArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_name (aref l_keyArray l_i))
            (setf l_anyType (jm_get_1 l_hashMap l_name))
            (setf l_value (jm_getNonNull_1 l_stringUtil l_anyType))
            (jm_appendChild_1 l_node (ModDomHelper.jm_createTextNode_3 l_document l_name l_value)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))

(defun ModDomHelper.jm_createNodeWithValueNodes_3 (l_document l_node l_hashMap)
  (JR.overload (list
    (list (function ModDomHelper.jm_createNodeWithValueNodes_3__1) (list "L:Document" "S" "L:HashMap"))
    (list (function ModDomHelper.jm_createNodeWithValueNodes_3__2) (list "L:Document" "L:Node" "L:HashMap"))) l_document l_node l_hashMap))


(JR.classPackage "ModDomHelper" "org.allbinary.data.tree.dom")

