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
;;;; package org.allbinary.dom

(defclass DomHelper (JObject)
  ((f_logUtil :initform nil)))

(defvar DomHelper.jcell_instance :jnone)
(defun DomHelper.jstatic_instance ()
  (when (eq DomHelper.jcell_instance :jnone) (setq DomHelper.jcell_instance nil) (setq DomHelper.jcell_instance (DomHelper.jnew_0)))
  DomHelper.jcell_instance)
(defun DomHelper.jset_instance (value) (setq DomHelper.jcell_instance value))
(gv-define-simple-setter DomHelper.jstatic_instance DomHelper.jset_instance)

    
(defun DomHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DomHelper.jstatic_instance)))))

    
(defun DomHelper.jnew_0 ()
  (let ((this (make-instance 'DomHelper)))
    (DomHelper.jinit_0 this)
    this))

(defun DomHelper.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_createDocument_0) (cl-defgeneric jm_createDocument_0 (this)))
(cl-defmethod jm_createDocument_0 ((this DomHelper))
  (let (l_factory l_builder l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_factory (DocumentBuilderFactory.jm_newInstance_0))
            (setf l_builder (jm_newDocumentBuilder_0 l_factory))
            (setf l_document (jm_newDocument_0 l_builder))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_createDocument_1) (cl-defgeneric jm_createDocument_1 (this p1)))
(cl-defmethod jm_createDocument_1 ((this DomHelper) l_xmlFile)
  (let (l_factory l_builder l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_factory (DocumentBuilderFactory.jm_newInstance_0))
            (setf l_builder (jm_newDocumentBuilder_0 l_factory))
            (setf l_document (jm_parse_1 l_builder l_xmlFile))
            (cl-return-from jreturn l_document)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toString_1) (cl-defgeneric jm_toString_1 (this p1)))
(cl-defmethod jm_toString_1 ((this DomHelper) l_document)
  (let (l_domSource l_byteArrayOutputStream l_streamResult l_copyTransformerFactory l_copyTransformer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_domSource (DOMSource.jnew_1 l_document))
            (setf l_byteArrayOutputStream (ByteArrayOutputStream.jnew_0))
            (setf l_streamResult (StreamResult.jnew_1 l_byteArrayOutputStream))
            (setf l_copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (setf l_copyTransformer (jm_newTransformer_0 l_copyTransformerFactory))
            (jm_transform_2 l_copyTransformer l_domSource l_streamResult)
            (cl-return-from jreturn (jm_toString_0 l_byteArrayOutputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_save_2) (cl-defgeneric jm_save_2 (this p1 p2)))
(cl-defmethod jm_save_2 ((this DomHelper) l_file l_document)
  (let (l_copyTransformerFactory l_copyTransformer l_domSource l_streamResult)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_copyTransformerFactory (TransformerFactory.jm_newInstance_0))
            (setf l_copyTransformer (jm_newTransformer_0 l_copyTransformerFactory))
            (setf l_domSource (DOMSource.jnew_1 l_document))
            (jm_createNewFile_0 l_file)
            (setf l_streamResult (StreamResult.jnew_1 l_file))
            (jm_transform_2 l_copyTransformer l_domSource l_streamResult)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getChildNodeList_2) (cl-defgeneric jm_getChildNodeList_2 (this p1 p2)))
(cl-defmethod jm_getChildNodeList_2 ((this DomHelper) l_nodeName l_nodeList)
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
                (cl-return-from jreturn (jm_getChildNodes_0 l_node)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat l_nodeName " Node Not Found"))))))

    
(unless (fboundp 'jm_getChildrenWithoutTextNodes_2) (cl-defgeneric jm_getChildrenWithoutTextNodes_2 (this p1 p2)))
(cl-defmethod jm_getChildrenWithoutTextNodes_2 ((this DomHelper) l_nodeName l_nodeList)
  (let (l_list l_childNodeList l_numberOfChildren l_node l_index)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_childNodeList (jm_getChildNodeList_2 this l_nodeName l_nodeList))
        (setf l_numberOfChildren (jm_getLength_0 l_childNodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfChildren)
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_childNodeList l_index))
            (if (not (eq (jm_getNodeType_0 l_node) (Node.jstatic_TEXT_NODE)))
                (progn
                (jm_add_1 l_list l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_list))))

    
(unless (fboundp 'jm_getWithoutTextNodes_1) (cl-defgeneric jm_getWithoutTextNodes_1 (this p1)))
(cl-defmethod jm_getWithoutTextNodes_1 ((this DomHelper) l_nodeList)
  (let (l_list l_numberOfChildren l_node l_index)
    (cl-block jreturn
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_numberOfChildren (jm_getLength_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfChildren)
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (if (not (eq (jm_getNodeType_0 l_node) (Node.jstatic_TEXT_NODE)))
                (progn
                (jm_add_1 l_list l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_list))))

    
(JR.defmethod jm_searchNodeList_2 ((this DomHelper) l_nodeName l_nodeList)
  (JR.overload (list
    (list (lambda ( l_nodeName l_nodeList) 
  (let (l_numberOfNodes l_node l_index)
    (cl-block jreturn
        (setf l_numberOfNodes (jm_getLength_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfNodes)
                (cl-block jcontinue
            (setf l_node (jm_item_1 l_nodeList l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "NodeName: " (JR.str (jm_getNodeName_0 l_node))) this "searchNodeList")
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_node) l_nodeName) 0)
                (progn
                (cl-return-from jreturn l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat l_nodeName " Node Not Found in search")))))) (list "S" "L:NodeList"))
    (list (lambda ( l_nodeName l_nodeList) 
  (let (l_numberOfNodes l_node l_index)
    (cl-block jreturn
        (setf l_numberOfNodes (jm_size_0 l_nodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfNodes)
                (cl-block jcontinue
            (setf l_node (jm_get_1 l_nodeList l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "NodeName: " (JR.str (jm_getNodeName_0 l_node))) this "searchNodeList")
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_node) l_nodeName) 0)
                (progn
                (cl-return-from jreturn l_node))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat l_nodeName " Node Not Found in search")))))) (list "S" "L:BasicArrayList"))) l_nodeName l_nodeList))

    

(JR.classPackage "DomHelper" "org.allbinary.dom")

