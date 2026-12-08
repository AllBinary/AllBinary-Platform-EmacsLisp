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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoDomNode (JObject)
  ((f_logUtil :initform nil)
   (f_transformInfoInterface :initform nil)
   (f_mappedName :initform nil)))

    
(defun TransformInfoDomNode.jnew_1 (l_node)
  (let ((this (make-instance 'TransformInfoDomNode)))
    (TransformInfoDomNode.jinit_1 this l_node)
    this))

(defun TransformInfoDomNode.jinit_1 (this l_node)
  (JR.overload (list
    (list (function TransformInfoDomNode.jinit_1__1) (list "?" "L:Node"))
    (list (function TransformInfoDomNode.jinit_1__2) (list "?" "L:TransformInfoInterface"))) this l_node))

(defun TransformInfoDomNode.jinit_1__1 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (l_transformInfoData l_attributes l_attrNode l_name l_nodeList l_stringBuffer l_objectFileNameNode l_objectFileName l_objectConfigFileNameNode l_objectConfigFileName l_templateFileNameNode l_templateFileName l_dataFileNameNode l_dataFileName l_templateAttrNode)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Constructing TransformInfo From TransformInfoDomNode: " (JR.str (jm_getNodeName_0 l_node))) this "TransformInfoDomNode(Node node)")))
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_attributes (jm_getAttributes_0 l_node))
        (setf l_attrNode (jm_getNamedItem_1 l_attributes (slot-value l_transformInfoData 'f_NAME)))
        (setf l_name (jm_getValue_0 l_attrNode))
        (setf l_nodeList (jm_getChildNodes_0 l_node))
        (if (> (jm_getLength_0 l_nodeList) 1)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Constructing Complete TransformInfo Node For: ")
                (jm_append_1 l_stringBuffer l_name)
                (jm_append_1 l_stringBuffer " with ")
                (jm_appendint_1 l_stringBuffer (JR.i32 (jm_getLength_0 l_nodeList)))
                (jm_append_1 l_stringBuffer " children")
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "TransformInfoObjectConfigComponent(Node node)")))
            (setf l_objectFileNameNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_OBJECTFILENAME) l_nodeList))
            (setf l_objectFileName (DomNodeHelper.jm_getTextNodeValue_1 l_objectFileNameNode))
            (setf l_objectConfigFileNameNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME) l_nodeList))
            (setf l_objectConfigFileName (DomNodeHelper.jm_getTextNodeValue_1 l_objectConfigFileNameNode))
            (setf l_templateFileNameNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_TEMPLATEFILENAME) l_nodeList))
            (setf l_templateFileName (DomNodeHelper.jm_getTextNodeValue_1 l_templateFileNameNode))
            (setf l_dataFileNameNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_DATAFILENAME) l_nodeList))
            (setf l_dataFileName (DomNodeHelper.jm_getTextNodeValue_1 l_dataFileNameNode))
            (setf (JR.lexicalField this 'f_transformInfoInterface) (TransformInfo.jnew_5 l_name l_objectFileName l_objectConfigFileName l_templateFileName l_dataFileName)))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Constructing Partial TransformInfo Node For: ")
                (jm_append_1 l_stringBuffer l_name)
                (jm_append_1 l_stringBuffer " with ")
                (jm_appendint_1 l_stringBuffer (JR.i32 (jm_getLength_0 l_nodeList)))
                (jm_append_1 l_stringBuffer " children")
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "TransformInfoObjectConfigComponent(Node node)")))
            (setf (JR.lexicalField this 'f_transformInfoInterface) (TransformInfo.jnew_1 l_name))))
        (setf l_templateAttrNode (jm_getNamedItem_1 l_attributes (slot-value l_transformInfoData 'f_MAPPED)))
        (if (not (null l_templateAttrNode))
            (progn
            (setf (JR.lexicalField this 'f_mappedName) (jm_getValue_0 l_templateAttrNode)))
            (progn
            (setf (JR.lexicalField this 'f_mappedName) (jm_getName_0 (jm_getTransformInfoInterface_0 this)))))))
  this)

    
(defun TransformInfoDomNode.jinit_1__2 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_mappedName) (jm_getName_0 l_transformInfoInterface))))
  this)

    
(defun TransformInfoDomNode.jnew_2 (l_transformInfoInterface l_mappedName)
  (let ((this (make-instance 'TransformInfoDomNode)))
    (TransformInfoDomNode.jinit_2 this l_transformInfoInterface l_mappedName)
    this))

(defun TransformInfoDomNode.jinit_2 (this l_transformInfoInterface l_mappedName)
  (JR.overload (list
    (list (function TransformInfoDomNode.jinit_2__1) (list "?" "L:TransformInfoInterface" "S"))
    (list (function TransformInfoDomNode.jinit_2__2) (list "?" "S" "S"))) this l_transformInfoInterface l_mappedName))

(defun TransformInfoDomNode.jinit_2__1 (this l_transformInfoInterface l_mappedName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_mappedName) l_mappedName)))
  this)

    
(defun TransformInfoDomNode.jinit_2__2 (this l_name l_mappedName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) (TransformInfo.jnew_1 l_name))
        (setf (JR.lexicalField this 'f_mappedName) l_mappedName)))
  this)

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this TransformInfoDomNode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformInfoInterface)))))

    
(unless (fboundp 'jm_getMappedName_0) (cl-defgeneric jm_getMappedName_0 (this)))
(cl-defmethod jm_getMappedName_0 ((this TransformInfoDomNode))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mappedName)))))

    
(unless (fboundp 'jm_getReplaceKey_0) (cl-defgeneric jm_getReplaceKey_0 (this)))
(cl-defmethod jm_getReplaceKey_0 ((this TransformInfoDomNode))
  (let (l_stringBuffer l_key)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "<transform:component name=\\\""))
        (jm_append_1 l_stringBuffer "body")
        (jm_append_1 l_stringBuffer (JR.unescape "\\\"/>"))
        (setf l_key (jm_toString_0 l_stringBuffer))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Component Key: " l_key) this "getReplaceKey()")))
        (cl-return-from jreturn l_key))))


(JR.classPackage "TransformInfoDomNode" "org.allbinary.logic.visual.transform.info")

