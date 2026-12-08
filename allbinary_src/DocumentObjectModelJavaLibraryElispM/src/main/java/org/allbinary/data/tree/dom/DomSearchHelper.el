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

(defclass DomSearchHelper (JObject)
  ())

    
(defun DomSearchHelper.jnew_0 ()
  (let ((this (make-instance 'DomSearchHelper)))
    (DomSearchHelper.jinit_0 this)
    this))

(defun DomSearchHelper.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun DomSearchHelper.jm_getNodeNoThrow_2 (l_nodeName l_nodeList)
  (let (l_numberOfNodes l_node l_index)
    (cl-block jreturn
        (setf l_numberOfNodes (jm_getLength_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfNodes)
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_node) l_nodeName) 0)
                (progn
                (cl-return-from jreturn l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(defun DomSearchHelper.jm_getNode_2 (l_nodeName l_nodeList)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNodeNoThrow_2 l_nodeName l_nodeList))
        (if (not (null l_node))
            (progn
            (cl-return-from jreturn l_node))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat l_nodeName " Node Not Found in search"))))))))

    
(defun DomSearchHelper.jm_getChildNodeList_2 (l_nodeName l_nodeList)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 l_nodeName l_nodeList))
        (cl-return-from jreturn (jm_getChildNodes_0 l_node)))))

    
(defun DomSearchHelper.jm_getAllNodes_2 (l_nodeName l_nodeList)
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (DomSearchHelper.jm_getAllNodesNoThrow_2 l_nodeName l_nodeList))
        (if (null l_vector)
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat l_nodeName " Node Not Found in search"))))
            (progn
            (cl-return-from jreturn l_vector))))))

    
(defun DomSearchHelper.jm_getAllNodesNoThrow_2 (l_nodeName l_nodeList)
  (let (l_nodeVector l_numberOfNodes l_node l_index)
    (cl-block jreturn
        (setf l_nodeVector (BasicArrayListD.jnew_0))
        (setf l_numberOfNodes (jm_getLength_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfNodes)
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_node) l_nodeName) 0)
                (progn
                (jm_add_1 l_nodeVector l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_nodeVector))))


(JR.classPackage "DomSearchHelper" "org.allbinary.data.tree.dom")

