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
;;;; package views.compound.objectConfig

(defclass CompoundContextTransformInfoObjectConfig (GenericStoreTransformInfoObjectConfig)
  ((f_logUtil :initform nil)))

    
(defun CompoundContextTransformInfoObjectConfig.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'CompoundContextTransformInfoObjectConfig)))
    (CompoundContextTransformInfoObjectConfig.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun CompoundContextTransformInfoObjectConfig.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 2 this l_abeClientInformation l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(defun CompoundContextTransformInfoObjectConfig.jnew_3 (l_abeClientInformation l_transformInfoInterface l_document)
  (let ((this (make-instance 'CompoundContextTransformInfoObjectConfig)))
    (CompoundContextTransformInfoObjectConfig.jinit_3 this l_abeClientInformation l_transformInfoInterface l_document)
    this))

(defun CompoundContextTransformInfoObjectConfig.jinit_3 (this l_abeClientInformation l_transformInfoInterface l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 3 this l_abeClientInformation l_transformInfoInterface l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(defun CompoundContextTransformInfoObjectConfig.jnew_4 (l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'CompoundContextTransformInfoObjectConfig)))
    (CompoundContextTransformInfoObjectConfig.jinit_4 this l_abeClientInformation l_transformInfoInterface l_name l_type)
    this))

(defun CompoundContextTransformInfoObjectConfig.jinit_4 (this l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 4 this l_abeClientInformation l_transformInfoInterface l_name l_type)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this CompoundContextTransformInfoObjectConfig))
  (let (l_storeName l_httpTransformInfoInterface l_templateNameOverride l_stringBuffer l_rootComponentInterface l_viewVector l_rootView l_startXMLHeader l_endXMLHeader l_size l_objectConfigTransformInfoDomNode l_templateKey l_componentInterface l_replacementViewString l_templateValue l_replace l_index)
    (cl-block jreturn
        (setf l_storeName (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))
        (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
        (setf l_templateNameOverride (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (jm_get_1 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARTIAL))))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_storeName)
        (jm_append_1 l_stringBuffer l_templateNameOverride)
        (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_stringBuffer (RootTransformInfoData.jstatic_NAME))
        (setf l_rootComponentInterface (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_toString_0 l_stringBuffer) (jm_getTransformInfoInterface_0 this)))
        (setf l_viewVector (jm_getTransformDomNodes_0 this))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Root View Called with: " (JR.str (jm_size_0 l_viewVector))) this "get(transformInfoInterface)")))
        (setf l_rootView (jm_view_0 l_rootComponentInterface))
        (setf l_startXMLHeader (JR.unescape "<xsl:text disable-output-escaping=\\\"yes\\\" ><![CDATA["))
        (setf l_endXMLHeader "]]></xsl:text>")
        (setf l_size (jm_size_0 l_viewVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_objectConfigTransformInfoDomNode (jm_get_1 l_viewVector l_index))
            (setf l_templateKey (jm_getReplaceKey_0 l_objectConfigTransformInfoDomNode))
            (setf l_componentInterface (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getName_0 (jm_getTransformInfoInterface_0 l_objectConfigTransformInfoDomNode)) (jm_getTransformInfoInterface_0 this)))
            (setf l_replacementViewString (jm_view_0 l_componentInterface))
            (setf l_replacementViewString (DocumentToNode.jm_convertDocumentToNodeString_1 l_replacementViewString))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_startXMLHeader)
            (jm_append_1 l_stringBuffer l_replacementViewString)
            (jm_append_1 l_stringBuffer l_endXMLHeader)
            (setf l_templateValue (jm_toString_0 l_stringBuffer))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Replacing: ")
                (jm_append_1 l_stringBuffer l_templateKey)
                (jm_append_1 l_stringBuffer " with ")
                (jm_append_1 l_stringBuffer l_templateValue)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "get()")))
            (setf l_replace (Replace.jnew_2 l_templateKey l_templateValue))
            (setf l_rootView (jm_all_1 l_replace l_rootView)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "End: Result of a compound view: " l_rootView) this "get()")))
        (cl-return-from jreturn l_rootView))))

    
(unless (fboundp 'jm_createInputStream_0) (cl-defgeneric jm_createInputStream_0 (this)))
(cl-defmethod jm_createInputStream_0 ((this CompoundContextTransformInfoObjectConfig))
  (let (l_completeTemplateViewBytes l_bais)
    (cl-block jreturn
        (setf l_completeTemplateViewBytes (JR.getBytes (jm_get_0 this)))
        (setf l_bais (ByteArrayInputStream.jnew_1 l_completeTemplateViewBytes))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Template: " (JR.newString l_completeTemplateViewBytes)) this "createInputStream()")))
        (cl-return-from jreturn l_bais))))
(JR.inheritStatics "CompoundContextTransformInfoObjectConfig" "GenericStoreTransformInfoObjectConfig")


(JR.classPackage "CompoundContextTransformInfoObjectConfig" "views.compound.objectConfig")

