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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig

(defclass TransformInfoObjectConfig (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_ownerTransformInfoInterface :initform nil)
   (f_document :initform nil)
   (f_outputTypeName :initform nil)))

(JR.registerInterfaces (quote TransformInfoObjectConfig) (quote (TransformInfoObjectConfigInterface )))

    
(defun TransformInfoObjectConfig.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'TransformInfoObjectConfig)))
    (TransformInfoObjectConfig.jinit_1 this l_transformInfoInterface)
    this))

(defun TransformInfoObjectConfig.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerTransformInfoInterface) l_transformInfoInterface)
        (jm_createDocument_0 this)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "TransformInfo: ")
            (if (not (null (JR.lexicalField this 'f_ownerTransformInfoInterface)))
                (progn
                (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_ownerTransformInfoInterface))))
                (progn
                (jm_append_1 l_stringBuffer "No Owner!?#@")))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nConstructed with document: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 this))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "Constructor(TransformInfoInterface)")))))
  this)

    
(defun TransformInfoObjectConfig.jnew_2 (l_transformInfoInterface l_document)
  (let ((this (make-instance 'TransformInfoObjectConfig)))
    (TransformInfoObjectConfig.jinit_2 this l_transformInfoInterface l_document)
    this))

(defun TransformInfoObjectConfig.jinit_2 (this l_transformInfoInterface l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_node l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerTransformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_document) l_document)
        (setf l_node (DomSearchHelper.jm_getNodeNoThrow_2 (slot-value (OutputTypeData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 (jm_getRootNode_0 this))))
        (if (not (null l_node))
            (progn
            (jm_setOutputTypeName_1 this (DomNodeHelper.jm_getTextNodeValue_1 l_node))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "TransformInfo: ")
            (if (not (null (JR.lexicalField this 'f_ownerTransformInfoInterface)))
                (progn
                (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_ownerTransformInfoInterface))))
                (progn
                (jm_append_1 l_stringBuffer "No Owner!?#@")))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nConstructed with document: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 this))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "Constructor(TransformInfoInterface, Document)")))))
  this)

    
(defun TransformInfoObjectConfig.jnew_3 (l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'TransformInfoObjectConfig)))
    (TransformInfoObjectConfig.jinit_3 this l_transformInfoInterface l_name l_type)
    this))

(defun TransformInfoObjectConfig.jinit_3 (this l_transformInfoInterface l_name l_type)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
  (let (l_configNameAttr l_objectConfigNode l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerTransformInfoInterface) l_transformInfoInterface)
        (jm_createDocument_0 this)
        (setf l_configNameAttr (jm_createAttribute_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)))
        (jm_setValue_1 l_configNameAttr l_name)
        (setf l_objectConfigNode (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0))
        (jm_appendChild_1 l_objectConfigNode l_configNameAttr)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "TransformInfo: ")
            (if (not (null (JR.lexicalField this 'f_ownerTransformInfoInterface)))
                (progn
                (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_ownerTransformInfoInterface))))
                (progn
                (jm_append_1 l_stringBuffer "No Owner!?#@")))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nConstructed with document: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 this))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "Constructor(TransformInfoInterface, name, type)")))))
  this)

    
(unless (fboundp 'jm_createDocument_0) (cl-defgeneric jm_createDocument_0 (this)))
(cl-defmethod jm_createDocument_0 ((this TransformInfoObjectConfig))
  (let (l_objectConfigNode)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_document) (DomDocumentHelper.jm_create_0))
        (setf l_objectConfigNode (jm_createElement_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)))
        (jm_appendChild_1 (JR.lexicalField this 'f_document) l_objectConfigNode))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ownerTransformInfoInterface)))))

    
(unless (fboundp 'jm_toXmlDoc_0) (cl-defgeneric jm_toXmlDoc_0 (this)))
(cl-defmethod jm_toXmlDoc_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_document)))))

    
(unless (fboundp 'jm_setDocument_1) (cl-defgeneric jm_setDocument_1 (this p1)))
(cl-defmethod jm_setDocument_1 ((this TransformInfoObjectConfig) l_document)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_document) l_document))))

    
(unless (fboundp 'jm_containsView_1) (cl-defgeneric jm_containsView_1 (this p1)))
(cl-defmethod jm_containsView_1 ((this TransformInfoObjectConfig) l_transformInfoInterface)
  (let (l_objectConfigNode l_viewNodeList l_numberOfViews l_viewNode l_viewAttributes l_attrNode l_index)
    (cl-block jreturn
        (setf l_objectConfigNode (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0))
        (setf l_viewNodeList (jm_getChildNodes_0 l_objectConfigNode))
        (setf l_numberOfViews (jm_getLength_0 l_viewNodeList))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_numberOfViews)
                (cl-block jcontinue
            (setf l_viewNode (jm_item_1 l_viewNodeList l_index))
            (setf l_viewAttributes (jm_getAttributes_0 l_viewNode))
            (setf l_attrNode (jm_getNamedItem_1 l_viewAttributes (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME)))
            (if (= (jm_compareTo_1 (jm_getName_0 l_transformInfoInterface) (jm_getValue_0 l_attrNode)) 0)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTemplateAttributes_0) (cl-defgeneric jm_getTemplateAttributes_0 (this)))
(cl-defmethod jm_getTemplateAttributes_0 ((this TransformInfoObjectConfig))
  (let (l_componentNode)
    (cl-block jreturn
        (setf l_componentNode (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0))
        (cl-return-from jreturn (jm_getAttributes_0 l_componentNode)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoObjectConfig))
  (let (l_attrNode)
    (cl-block jreturn
        (setf l_attrNode (jm_getNamedItem_1 (jm_getTemplateAttributes_0 this) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)))
        (cl-return-from jreturn (jm_getValue_0 l_attrNode)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this TransformInfoObjectConfig) l_name)
  (let (l_attrNode)
    (cl-block jreturn
        (setf l_attrNode (jm_getNamedItem_1 (jm_getTemplateAttributes_0 this) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)))
        (jm_setValue_1 l_attrNode l_name))))

    
(unless (fboundp 'jm_getNodeVector_1) (cl-defgeneric jm_getNodeVector_1 (this p1)))
(cl-defmethod jm_getNodeVector_1 ((this TransformInfoObjectConfig) l_nodeName)
  (let (l_componentsNodeList l_viewNodeVector l_numberOfViews l_stringBuffer)
    (cl-block jreturn
        (setf l_componentsNodeList (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) l_nodeName))
        (if (and (not (null l_componentsNodeList)) (> (jm_getLength_0 l_componentsNodeList) 0))
            (progn
            (setf l_viewNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 (jm_item_1 l_componentsNodeList 0))))
            (setf l_numberOfViews (jm_size_0 l_viewNodeVector))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Number Of ")
                (jm_append_1 l_stringBuffer l_nodeName)
                (jm_append_1 l_stringBuffer " Nodes: ")
                (jm_appendint_1 l_stringBuffer l_numberOfViews)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getNodeVector(nodename)")))
            (cl-return-from jreturn l_viewNodeVector)))
        (cl-return-from jreturn (BasicArrayListD.jnew_0)))))

    
(unless (fboundp 'jm_getTransformDomNodes_1) (cl-defgeneric jm_getTransformDomNodes_1 (this p1)))
(cl-defmethod jm_getTransformDomNodes_1 ((this TransformInfoObjectConfig) l_nodeName)
  (let (l_viewVector l_viewNodeVector l_size l_viewNode l_index)
    (cl-block jreturn
        (setf l_viewVector (BasicArrayListD.jnew_0))
        (setf l_viewNodeVector (jm_getNodeVector_1 this l_nodeName))
        (setf l_size (jm_size_0 l_viewNodeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_viewNode (jm_get_1 l_viewNodeVector l_index))
            (jm_add_1 l_viewVector (TransformInfoDomNode.jnew_1 l_viewNode)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_viewVector))))

    
(unless (fboundp 'jm_getTransforms_1) (cl-defgeneric jm_getTransforms_1 (this p1)))
(cl-defmethod jm_getTransforms_1 ((this TransformInfoObjectConfig) l_nodeName)
  (let (l_viewVector l_viewNodeVector l_size l_viewNode l_index)
    (cl-block jreturn
        (setf l_viewVector (BasicArrayListD.jnew_0))
        (setf l_viewNodeVector (jm_getNodeVector_1 this l_nodeName))
        (setf l_size (jm_size_0 l_viewNodeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_viewNode (jm_get_1 l_viewNodeVector l_index))
            (jm_add_1 l_viewVector (jm_getTransformInfoInterface_0 (TransformInfoDomNode.jnew_1 l_viewNode))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_viewVector))))

    
(unless (fboundp 'jm_getTransformsGroup_1) (cl-defgeneric jm_getTransformsGroup_1 (this p1)))
(cl-defmethod jm_getTransformsGroup_1 ((this TransformInfoObjectConfig) l_group)
  (let (l_viewVector l_GROUP l_componentsNodeList l_componentsNode l_length l_node l_attributes l_attrNode l_value l_index l_viewNodeVector l_numberOfViews l_size l_viewNode)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Started: " l_group) this "getTransformsGroup()")))
        (setf l_viewVector (BasicArrayListD.jnew_0))
        (setf l_GROUP (slot-value (TransformInfosData.jm_getInstance_0) 'f_GROUP))
        (setf l_componentsNodeList (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) l_GROUP))
        (if (and (not (null l_componentsNodeList)) (> (jm_getLength_0 l_componentsNodeList) 0))
            (progn
            (setf l_componentsNode (jm_item_1 l_componentsNodeList 0))
            (setf l_length (jm_getLength_0 l_componentsNodeList))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_length)
                    (cl-block jcontinue
                (setf l_node (jm_item_1 l_componentsNodeList l_index))
                (setf l_attributes (jm_getAttributes_0 l_node))
                (setf l_attrNode (jm_getNamedItem_1 l_attributes l_GROUP))
                (setf l_value (jm_getValue_0 l_attrNode))
                (if (= (JR.compareTo l_value l_group) 0)
                    (progn
                    (setf l_componentsNode l_node)
                    (cl-return-from jbreak))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_viewNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_componentsNode)))
            (setf l_numberOfViews (jm_size_0 l_viewNodeVector))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Number Of Nodes: " (JR.str l_numberOfViews)) this "getTransformsGroup()")))
            (setf l_size (jm_size_0 l_viewNodeVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_viewNode (jm_get_1 l_viewNodeVector l_index))
                (jm_add_1 l_viewVector (TransformInfoDomNode.jnew_1 l_viewNode)))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (if (null l_componentsNodeList)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Number Of Nodes: NULL" this "getTransformsGroup()"))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Number Of Nodes: 0" this "getTransformsGroup()")))))))
        (cl-return-from jreturn l_viewVector))))

    
(unless (fboundp 'jm_getTransformDomNodes_0) (cl-defgeneric jm_getTransformDomNodes_0 (this)))
(cl-defmethod jm_getTransformDomNodes_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTransformDomNodes_1 this (slot-value (TransformInfosData.jm_getInstance_0) 'f_GROUP))))))

    
(unless (fboundp 'jm_getTransforms_0) (cl-defgeneric jm_getTransforms_0 (this)))
(cl-defmethod jm_getTransforms_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTransforms_1 this (slot-value (TransformInfosData.jm_getInstance_0) 'f_NAME))))))

    
(unless (fboundp 'jm_getGroupTransforms_0) (cl-defgeneric jm_getGroupTransforms_0 (this)))
(cl-defmethod jm_getGroupTransforms_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTransforms_1 this (slot-value (TransformInfosData.jm_getInstance_0) 'f_GROUP))))))

    
(unless (fboundp 'jm_getParentTransforms_0) (cl-defgeneric jm_getParentTransforms_0 (this)))
(cl-defmethod jm_getParentTransforms_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTransforms_1 this (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARENT))))))

    
(unless (fboundp 'jm_getRootNode_0) (cl-defgeneric jm_getRootNode_0 (this)))
(cl-defmethod jm_getRootNode_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_item_1 (jm_getElementsByTagName_1 (JR.lexicalField this 'f_document) (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0)))))

    
(unless (fboundp 'jm_setOutputTypeName_1) (cl-defgeneric jm_setOutputTypeName_1 (this p1)))
(cl-defmethod jm_setOutputTypeName_1 ((this TransformInfoObjectConfig) l_outputTypeName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_outputTypeName) l_outputTypeName))))

    
(unless (fboundp 'jm_getOutputTypeName_0) (cl-defgeneric jm_getOutputTypeName_0 (this)))
(cl-defmethod jm_getOutputTypeName_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_outputTypeName)))))

    
(unless (fboundp 'jm_getInputOutputTypeName_0) (cl-defgeneric jm_getInputOutputTypeName_0 (this)))
(cl-defmethod jm_getInputOutputTypeName_0 ((this TransformInfoObjectConfig))
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 (jm_getRootNode_0 this))))
        (cl-return-from jreturn (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))

    
(unless (fboundp 'jm_getInputOutputTypeFile_0) (cl-defgeneric jm_getInputOutputTypeFile_0 (this)))
(cl-defmethod jm_getInputOutputTypeFile_0 ((this TransformInfoObjectConfig))
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 (slot-value (InputOutputTypeData.jm_getInstance_0) 'f_FILE) (jm_getChildNodes_0 (jm_getRootNode_0 this))))
        (cl-return-from jreturn (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))

    
(unless (fboundp 'jm_getImportUriPath_0) (cl-defgeneric jm_getImportUriPath_0 (this)))
(cl-defmethod jm_getImportUriPath_0 ((this TransformInfoObjectConfig))
  (let (l_node)
    (cl-block jreturn
        (setf l_node (DomSearchHelper.jm_getNode_2 (slot-value (XslData.jm_getInstance_0) 'f_ROOT_IMPORT_URI) (jm_getChildNodes_0 (jm_getRootNode_0 this))))
        (cl-return-from jreturn (DomNodeHelper.jm_getTextNodeValue_1 l_node)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TransformInfoObjectConfig))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (JR.lexicalField this 'f_document)))
                (progn
                (cl-return-from jreturn (XmlDocumentHelper.jm_toString_1 (JR.lexicalField this 'f_document))))
                (progn
                (cl-return-from jreturn nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "DOM Document error" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_TOSTRING))))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TransformInfoObjectConfig" "TransformInfoObjectConfigInterface")


(JR.classPackage "TransformInfoObjectConfig" "org.allbinary.logic.visual.transform.info.objectConfig")

