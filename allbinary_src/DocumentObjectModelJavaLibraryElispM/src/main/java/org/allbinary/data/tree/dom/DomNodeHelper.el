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

(defclass DomNodeHelper (JObject)
  ())

    
(defun DomNodeHelper.jnew_0 ()
  (let ((this (make-instance 'DomNodeHelper)))
    (DomNodeHelper.jinit_0 this)
    this))

(defun DomNodeHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DomNodeHelper.jm_getFirstChildElement_1 (l_parentNode)
  (let (l_node l_nodeList l_index)
    (cl-block jreturn
        (setf l_node (jm_getFirstChild_0 l_parentNode))
        (if (and (not (null l_node)) (not (eq (jm_getNodeType_0 l_node) (Node.jstatic_ELEMENT_NODE))))
            (progn
            (setf l_nodeList (jm_getChildNodes_0 l_parentNode))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                    (cl-block jcontinue
                (setf l_node (jm_item_1 l_nodeList l_index))
                (if (eq (jm_getNodeType_0 l_node) 1)
                    (progn
                    (cl-return-from jbreak))))
                    (setf l_index (JR.i32 (+ l_index 1))))))))
        (cl-return-from jreturn l_node))))

    
(defun DomNodeHelper.jm_getTextNodeValue_1 (l_node)
  (let (l_nodeTextNode)
    (cl-block jreturn
        (setf l_nodeTextNode (jm_getFirstChild_0 l_node))
        (if (not (null l_nodeTextNode))
            (progn
            (cl-return-from jreturn (jm_getNodeValue_0 l_nodeTextNode)))
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))

    
(defun DomNodeHelper.jm_getTextNodeValue_2 (l_nodeName l_nodeList)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 l_nodeName l_nodeList))
        (cl-return-from jreturn (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))

    
(defun DomNodeHelper.jm_getTextNodesValue_1 (l_node)
  (let (l_stringBuffer l_nodeList l_nodeTextNode l_index)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_nodeTextNode (jm_item_1 l_nodeList l_index))
            (if (eq (jm_getNodeType_0 l_nodeTextNode) (Node.jstatic_TEXT_NODE))
                (progn
                (if (not (null l_nodeTextNode))
                    (progn
                    (jm_append_1 l_stringBuffer (jm_getNodeValue_0 l_nodeTextNode)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "DomNodeHelper" "org.allbinary.data.tree.dom")

