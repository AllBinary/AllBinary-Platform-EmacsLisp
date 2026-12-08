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
;;;; package org.allbinary.logic.communication.http.request

;containing string values and other hashmaps of the like
(defclass NameSpaceRequestParams (RequestParams)
  ((f_logUtil :initform nil)))

    
(defun NameSpaceRequestParams.jnew_0 ()
  (let ((this (make-instance 'NameSpaceRequestParams)))
    (NameSpaceRequestParams.jinit_0 this)
    this))

(defun NameSpaceRequestParams.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RequestParams" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Constructing empty" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(defun NameSpaceRequestParams.jnew_1 (l_httpServletRequest)
  (let ((this (make-instance 'NameSpaceRequestParams)))
    (NameSpaceRequestParams.jinit_1 this l_httpServletRequest)
    this))

(defun NameSpaceRequestParams.jinit_1 (this l_httpServletRequest)
  (JR.overload (list
    (list (function NameSpaceRequestParams.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function NameSpaceRequestParams.jinit_1__2) (list "?" "L:PageContext"))) this l_httpServletRequest))

(defun NameSpaceRequestParams.jinit_1__1 (this l_httpServletRequest)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RequestParams" 1 this l_httpServletRequest)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Constructing from HttpServletRequest" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(defun NameSpaceRequestParams.jinit_1__2 (this l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RequestParams" 1 this l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Constructing from PageContext" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_createPackageNode_3) (cl-defgeneric jm_createPackageNode_3 (this p1 p2 p3)))
(cl-defmethod jm_createPackageNode_3 ((this NameSpaceRequestParams) l_document l_packageName l_packagePropertiesHashMap)
  (let (l_node l_propertyKeySet l_propertyKeySetArray l_size l_propertyName l_propertyValue l_propertyNode l_index)
    (cl-block jreturn
        (setf l_node (jm_createElement_1 l_document l_packageName))
        (setf l_propertyKeySet (jm_keySet_0 l_packagePropertiesHashMap))
        (setf l_propertyKeySetArray (jm_toArray_0 l_propertyKeySet))
        (setf l_size (length l_propertyKeySetArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_propertyName (aref l_propertyKeySetArray l_index))
            (setf l_propertyValue (jm_get_1 l_packagePropertiesHashMap l_propertyName))
            (setf l_propertyNode (ModDomHelper.jm_createTextNode_3 l_document l_propertyName l_propertyValue))
            (jm_appendChild_1 l_node l_propertyNode))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_createPackageMultiNode_4) (cl-defgeneric jm_createPackageMultiNode_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_createPackageMultiNode_4 ((this NameSpaceRequestParams) l_document l_nameSpaceRequestParam l_packageName l_packagePropertiesHashMap)
  (let (l_beginIndex l_indexValue l_multiElementPackage l_selectedValue l_propertyValue l_nextNode l_indexNode)
    (cl-block jreturn
        (setf l_beginIndex (JR.indexOf l_packageName ?\[))
        (setf l_indexValue (JR.substring l_packageName (JR.i32 (+ l_beginIndex 1)) (JR.i32 (- (length l_packageName) 1))))
        (setf l_multiElementPackage (JR.substring l_packageName 0 l_beginIndex))
        (setf l_selectedValue (jm_getValue_0 l_nameSpaceRequestParam))
        (setf l_propertyValue (jm_get_1 l_packagePropertiesHashMap (DomData.jstatic_VALUE)))
        (if (/= (JR.compareTo l_propertyValue (NameSpaceRequestParamData.jstatic_VALUE)) 0)
            (progn
            (setf l_selectedValue l_propertyValue)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "\\nAppending Multinode Element: ") l_multiElementPackage) "[") l_indexValue) "] ") l_selectedValue) this "createPackageMultiNode")))
        (setf l_nextNode (ModDomHelper.jm_createNameValueNodes_3 l_document l_multiElementPackage l_selectedValue))
        (setf l_indexNode (ModDomHelper.jm_createTextNode_3 l_document (DomData.jstatic_INDEX) l_indexValue))
        (jm_appendChild_1 l_nextNode l_indexNode)
        (cl-return-from jreturn l_nextNode))))

    
(unless (fboundp 'jm_getRootNode_3) (cl-defgeneric jm_getRootNode_3 (this p1 p2 p3)))
(cl-defmethod jm_getRootNode_3 ((this NameSpaceRequestParams) l_rootElementPackage l_packagePropertiesHashMap l_document)
  (let (l_rootNode l_node)
    (cl-block jreturn
        (setf l_rootNode (DomSearchHelper.jm_getNodeNoThrow_2 l_rootElementPackage (jm_getChildNodes_0 l_document)))
        (if (null l_rootNode)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "\\nAppending Document Root: ") (JR.unescape "\\nElementName: ")) l_rootElementPackage) (JR.unescape "\\nProperties: ")) (jm_toString_0 l_packagePropertiesHashMap)) this "getRootNode")))
            (setf l_node (jm_createPackageNode_3 this l_document l_rootElementPackage l_packagePropertiesHashMap))
            (jm_appendChild_1 l_document l_node)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nAppended Document Created: ") (XmlDocumentHelper.jm_toString_1 l_document)) this "getRootNode")))
            (cl-return-from jreturn l_node))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.unescape "\\nUsing Existing Root Node") this "getRootNode")))
            (cl-return-from jreturn l_rootNode))))))

    
(unless (fboundp 'jm_addNewProperties_3) (cl-defgeneric jm_addNewProperties_3 (this p1 p2 p3)))
(cl-defmethod jm_addNewProperties_3 ((this NameSpaceRequestParams) l_document l_node l_nextPackagePropertiesHashMap)
  (let (l_propertyNameSet l_propertyNameSetArray l_size l_nextPropertyName l_propertyValue l_valueNode l_newPropertyNode l_existingElementNodeTextNodeValue l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.unescape "\\nAdding Any New Properties: ")) (jm_toString_0 l_nextPackagePropertiesHashMap)) (JR.unescape "\\nto node: ")) (jm_getNodeName_0 l_node))) this "addNewProperties")))
        (setf l_propertyNameSet (jm_keySet_0 l_nextPackagePropertiesHashMap))
        (setf l_propertyNameSetArray (jm_toArray_0 l_propertyNameSet))
        (setf l_size (length l_propertyNameSetArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextPropertyName (aref l_propertyNameSetArray l_index))
            (setf l_propertyValue (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (jm_get_1 l_nextPackagePropertiesHashMap l_nextPropertyName)))
            (setf l_valueNode (DomSearchHelper.jm_getNodeNoThrow_2 l_nextPropertyName (jm_getChildNodes_0 l_node)))
            (if (not (null l_valueNode))
                (progn
                (setf l_existingElementNodeTextNodeValue (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "\\nIf property: \\\"") l_nextPropertyName) (JR.unescape " is the same as:\\n")) "Node: ") (JR.str (jm_getNodeName_0 l_node))) " then: ") l_propertyValue) "==") l_existingElementNodeTextNodeValue) this "addNewProperties")))
                (if (/= (JR.compareTo l_propertyValue l_existingElementNodeTextNodeValue) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "At least one Property from NameSpaceRequest Package was different from Node" this "addNewProperties")))
                    (JR.throw (JR.newException "Exception" "Property Modifications Should Not Occur")))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Adding a new Property: " l_nextPropertyName) "=") l_propertyValue) this "addNewProperties")))
                (setf l_newPropertyNode (ModDomHelper.jm_createTextNode_3 l_document l_nextPropertyName l_propertyValue))
                (jm_appendChild_1 l_node l_newPropertyNode))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_isElementValueTextNodeEqual_2) (cl-defgeneric jm_isElementValueTextNodeEqual_2 (this p1 p2)))
(cl-defmethod jm_isElementValueTextNodeEqual_2 ((this NameSpaceRequestParams) l_nextPackagePropertiesHashMap l_node)
  (let (l_propertyValue l_valueNode l_existingElementNodeTextNodeValue)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.unescape "\\nComparing the value property in: ") (jm_toString_0 l_nextPackagePropertiesHashMap)) (JR.unescape "\\nto node child leaves of node: ")) (JR.str (jm_getNodeName_0 l_node))) this "isElementValueTextNodeEqual")))
        (setf l_propertyValue (jm_get_1 l_nextPackagePropertiesHashMap (DomData.jstatic_VALUE)))
        (setf l_valueNode (DomSearchHelper.jm_getNodeNoThrow_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_node)))
        (if (not (null l_valueNode))
            (progn
            (setf l_existingElementNodeTextNodeValue (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
            (if (= (JR.compareTo l_propertyValue l_existingElementNodeTextNodeValue) 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Value Node is the same" this "isElementValueTextNodeEqual")))
                (cl-return-from jreturn t))))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isElementValueTextNodeUnique_2) (cl-defgeneric jm_isElementValueTextNodeUnique_2 (this p1 p2)))
(cl-defmethod jm_isElementValueTextNodeUnique_2 ((this NameSpaceRequestParams) l_nextPackagePropertiesHashMap l_elementNodeVector)
  (let (l_size l_existingElementNode l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.unescape "\\nComparing Properties of: ") (JR.str (jm_size_0 l_elementNodeVector))) " Nodes") this "isElementValueTextNodeUnique")))
        (setf l_size (jm_size_0 l_elementNodeVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_existingElementNode (jm_get_1 l_elementNodeVector l_index))
            (if (jm_isElementValueTextNodeEqual_2 this l_nextPackagePropertiesHashMap l_existingElementNode)
                (progn
                (cl-return-from jreturn l_index))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_addChildren_3) (cl-defgeneric jm_addChildren_3 (this p1 p2 p3)))
(cl-defmethod jm_addChildren_3 ((this NameSpaceRequestParams) l_document l_rootNode l_nameSpaceRequestParam)
  (let (l_node l_packageVector l_size l_nextPackageName l_nextPackagePropertiesHashMap l_elementNodeVector l_isElementValueTextNodeUniqueIndex l_nodeNameDuplicateNode l_nextNode l_index)
    (cl-block jreturn
        (setf l_node l_rootNode)
        (setf l_packageVector (jm_getPackages_0 l_nameSpaceRequestParam))
        (setf l_size (jm_size_0 l_packageVector))
        (progn
            (setf l_index 1)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextPackageName (jm_get_1 l_packageVector l_index))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.unescape "\\nTrying to Add Child to Node: ")) (jm_getNodeName_0 l_node)) (JR.unescape "\\nwith new PackageName: ")) l_nextPackageName)) this "addChildren")))
            (setf l_nextPackagePropertiesHashMap (jm_getPackageProperties_1 l_nameSpaceRequestParam l_index))
            (setf l_elementNodeVector (DomSearchHelper.jm_getAllNodesNoThrow_2 l_nextPackageName (jm_getChildNodes_0 l_node)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.unescape "\\nDocument Contains ") (JR.str (jm_size_0 l_elementNodeVector))) " Node(s) With Same Name") this "addChildren")))
            (setf l_isElementValueTextNodeUniqueIndex (jm_isElementValueTextNodeUnique_2 this l_nextPackagePropertiesHashMap l_elementNodeVector))
            (if (and (or (= (jm_size_0 l_elementNodeVector) 0) (= l_isElementValueTextNodeUniqueIndex (JR.i32 (- 1)))) (not (JR.endsWith l_nextPackageName (slot-value (CommonSeps.jm_getInstance_0) 'f_BRACKET_CLOSE))))
                (progn
                (setf l_nextNode (jm_createPackageNode_3 this l_document l_nextPackageName l_nextPackagePropertiesHashMap))
                (jm_appendChild_1 l_node l_nextNode)
                (setf l_node l_nextNode)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nAppended Package: ") (JR.str (jm_getNodeName_0 l_node))) this "addChildren")
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nAppended Document Created: ") (XmlDocumentHelper.jm_toString_1 l_document)) this "addChildren"))))
                (if (JR.endsWith l_nextPackageName (slot-value (CommonSeps.jm_getInstance_0) 'f_BRACKET_CLOSE))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Package is MultiNode: just append" this "addChildren")))
                (setf l_nextNode (jm_createPackageMultiNode_4 this l_document l_nameSpaceRequestParam l_nextPackageName l_nextPackagePropertiesHashMap))
                (jm_appendChild_1 l_node l_nextNode)
                (setf l_node l_nextNode)
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nAppended Multinode Element: ") (XmlDocumentHelper.jm_toString_1 l_document)) this "addChildren"))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Value Node already exists: Now compare (properties to leaf nodes)" this "addChildren")))
                (setf l_nodeNameDuplicateNode (jm_get_1 l_elementNodeVector l_isElementValueTextNodeUniqueIndex))
                (setf l_node (jm_addNewProperties_3 this l_document l_nodeNameDuplicateNode l_nextPackagePropertiesHashMap))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.unescape "\\nDuplicate Node Found: Moving to next child ^") this "addChildre")))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_addNameSpace_3) (cl-defgeneric jm_addNameSpace_3 (this p1 p2 p3)))
(cl-defmethod jm_addNameSpace_3 ((this NameSpaceRequestParams) l_key l_value l_document)
  (let (l_nameSpaceRequestParam l_packageVector l_size l_packageName l_packagePropertiesHashMap l_rootNode l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "NameSpace key: ") l_key) " Value: ") l_value)) this "addNameSpace")))
        (setf l_nameSpaceRequestParam (NameSpaceRequestParam.jnew_2 l_key l_value))
        (setf l_packageVector (jm_getPackages_0 l_nameSpaceRequestParam))
        (setf l_size (jm_size_0 l_packageVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_packageName (jm_get_1 l_packageVector l_index))
            (setf l_packagePropertiesHashMap (jm_getPackageProperties_1 l_nameSpaceRequestParam (jm_indexOf_1 l_packageVector l_packageName)))
            (setf l_rootNode (jm_getRootNode_3 this l_packageName l_packagePropertiesHashMap l_document))
            (if (< l_index (JR.i32 (- l_size 1)))
                (progn
                (cl-return-from jreturn (jm_addChildren_3 this l_document l_rootNode l_nameSpaceRequestParam)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_document))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this NameSpaceRequestParams))
  (let (l_document l_hashMap l_keys l_keyArray l_keySize l_key l_anyType l_className l_values l_value l_i)
    (cl-block jreturn
        (setf l_document (DomDocumentHelper.jm_create_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_keys (jm_keySet_0 (jm_getMap_0 this)))
        (setf l_keyArray (jm_toArray_0 l_keys))
        (setf l_keySize (length l_keyArray))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "NameSpace Request Size: " (JR.str (jm_size_0 l_keys))) this "toHashMap")))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_keySize)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_i))
            (setf l_anyType (jm_get_1 (jm_getMap_0 this) l_key))
            (setf l_className (JR.className l_anyType))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Request Param Class: " l_className) this "toHashMap")))
            (if (stringp (jm_get_1 (jm_getMap_0 this) l_key))
                (progn
                (setf l_value (jm_get_1 (jm_getMap_0 this) l_key))
                (if (< (JR.indexOf l_key (NameSpaceRequestParamData.jstatic_NAME)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Not NameSpace key: " l_key) " Value: ") l_value) this "toHashMap()")))
                    (jm_put_2 l_hashMap (JR.newString l_key) (JR.newString l_value)))
                    (progn
                    (setf l_document (jm_addNameSpace_3 this (JR.newString l_key) (JR.newString l_value) l_document)))))
                (if (vectorp (jm_get_1 (jm_getMap_0 this) l_key))
                (progn
                (setf l_values (jm_get_1 (jm_getMap_0 this) l_key))
                (if (< (JR.indexOf l_key (NameSpaceRequestParamData.jstatic_NAME)) 0)
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Not NameSpace key: " l_key) " Value: ") (aref l_values 0)) this "toHashMap()")))
                    (jm_put_2 l_hashMap (JR.newString l_key) (JR.newString (aref l_values 0))))
                    (progn
                    (setf l_document (jm_addNameSpace_3 this (JR.newString l_key) (JR.newString (aref l_values 0)) l_document))))))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "NameSpaceRequestParams: " (JR.toString (jm_getMap_0 this))) (JR.unescape "\\ntoHashMap(): ")) (jm_toString_0 l_hashMap)) (JR.unescape "\\nDocument Created: ")) (XmlDocumentHelper.jm_toString_1 l_document)) this "toHashMap()")))
        (jm_put_2 l_hashMap (NameSpaceRequestParamData.jstatic_DOCUMENT) l_document)
        (cl-return-from jreturn l_hashMap))))
(JR.inheritStatics "NameSpaceRequestParams" "RequestParams")


(JR.classPackage "NameSpaceRequestParams" "org.allbinary.logic.communication.http.request")

