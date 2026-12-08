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

(defclass GenericStoreTransformInfoObjectConfig (TransformInfoObjectConfig)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)))

    
(defun GenericStoreTransformInfoObjectConfig.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'GenericStoreTransformInfoObjectConfig)))
    (GenericStoreTransformInfoObjectConfig.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun GenericStoreTransformInfoObjectConfig.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)))
  this)

    
(defun GenericStoreTransformInfoObjectConfig.jnew_3 (l_abeClientInformation l_transformInfoInterface l_document)
  (let ((this (make-instance 'GenericStoreTransformInfoObjectConfig)))
    (GenericStoreTransformInfoObjectConfig.jinit_3 this l_abeClientInformation l_transformInfoInterface l_document)
    this))

(defun GenericStoreTransformInfoObjectConfig.jinit_3 (this l_abeClientInformation l_transformInfoInterface l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 2 this l_transformInfoInterface l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(defun GenericStoreTransformInfoObjectConfig.jnew_4 (l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'GenericStoreTransformInfoObjectConfig)))
    (GenericStoreTransformInfoObjectConfig.jinit_4 this l_abeClientInformation l_transformInfoInterface l_name l_type)
    this))

(defun GenericStoreTransformInfoObjectConfig.jinit_4 (this l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 3 this l_transformInfoInterface l_name l_type)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_abeClientInformation) l_abeClientInformation)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(unless (fboundp 'jm_generate_1) (cl-defgeneric jm_generate_1 (this p1)))
(cl-defmethod jm_generate_1 ((this GenericStoreTransformInfoObjectConfig) l_objectConfigDocument)
  (let (l_stringBuffer l_transformInfoHttpStoreInterface l_objectConfigDocumentString l_replaceHashMap)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "TransformInfo: ")
            (if (not (null (jm_getTransformInfoInterface_0 this)))
                (progn
                (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getTransformInfoInterface_0 this))))
                (progn
                (jm_append_1 l_stringBuffer "No Owner!?#@")))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "generate()")))
        (setf l_transformInfoHttpStoreInterface (jm_getTransformInfoInterface_0 this))
        (setf l_objectConfigDocumentString (XmlDocumentHelper.jm_toString_1 l_objectConfigDocument))
        (setf l_replaceHashMap (jm_createReplaceHashMap_2 this l_transformInfoHttpStoreInterface l_objectConfigDocumentString))
        (cl-return-from jreturn (jm_generate_2 this l_objectConfigDocumentString l_replaceHashMap)))))

    
(unless (fboundp 'jm_createReplaceHashMap_2) (cl-defgeneric jm_createReplaceHashMap_2 (this p1 p2)))
(cl-defmethod jm_createReplaceHashMap_2 ((this GenericStoreTransformInfoObjectConfig) l_transformInfoHttpStoreInterface l_objectConfigDocumentString)
  (let (l_storeName l_hashMap l_transformInfoObjectConfigData l_pageName)
    (cl-block jreturn
        (setf l_storeName (jm_getStoreName_0 l_transformInfoHttpStoreInterface))
        (setf l_hashMap (jm_createHashMap_2 this l_transformInfoHttpStoreInterface l_objectConfigDocumentString))
        (setf l_transformInfoObjectConfigData (TransformInfoObjectConfigData.jm_getInstance_0))
        (jm_put_2 l_hashMap (JR.concat (slot-value l_transformInfoObjectConfigData 'f_VARKEY) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_storeName)
        (setf l_pageName (jm_getPageNameHack_2 (TransformTemplateCustomizerUtil.jm_getInstance_0) (jm_getName_0 (jm_getTransformInfoInterface_0 this)) l_storeName))
        (jm_put_2 l_hashMap (JR.concat (slot-value l_transformInfoObjectConfigData 'f_VARKEY) (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARTIAL)) l_pageName)
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_createHashMap_2) (cl-defgeneric jm_createHashMap_2 (this p1 p2)))
(cl-defmethod jm_createHashMap_2 ((this GenericStoreTransformInfoObjectConfig) l_transformInfoHttpStoreInterface l_objectConfigDocumentString)
  (let (l_hashMap l_storeName l_propertiesHashMap l_templateNameOverride l_templateNameStringBuffer l_templateNameKey l_templateInterface l_selectedTemplate)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_storeName (jm_getStoreName_0 l_transformInfoHttpStoreInterface))
        (setf l_propertiesHashMap (jm_getPropertiesHashMap_0 l_transformInfoHttpStoreInterface))
        (setf l_templateNameOverride (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (jm_get_1 l_propertiesHashMap (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARTIAL))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "TemplateNameOverride: " l_templateNameOverride) this "generate()")))
        (setf l_templateNameStringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_templateNameStringBuffer l_storeName)
        (jm_append_1 l_templateNameStringBuffer l_templateNameOverride)
        (jm_append_1 l_templateNameStringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
        (jm_append_1 l_templateNameStringBuffer (RootTransformInfoData.jstatic_NAME))
        (setf l_templateNameKey (JR.concat (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_VARKEY) (slot-value (TransformInfoData.jm_getInstance_0) 'f_OWNER)))
        (if (/= (JR.indexOf l_objectConfigDocumentString l_templateNameKey) (JR.i32 (- 1)))
            (progn
            (setf l_templateInterface (jm_getInstance_4 (TransformTemplateFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_toString_0 l_templateNameStringBuffer) (jm_getPropertiesHashMap_0 l_transformInfoHttpStoreInterface) (jm_getPageContext_0 l_transformInfoHttpStoreInterface)))
            (setf l_selectedTemplate (jm_getName_0 l_templateInterface))
            (jm_put_2 l_hashMap l_templateNameKey l_selectedTemplate)))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_generate_2) (cl-defgeneric jm_generate_2 (this p1 p2)))
(cl-defmethod jm_generate_2 ((this GenericStoreTransformInfoObjectConfig) l_objectConfigDocumentString l_hashMap)
  (let (l_replace l_newObjectConfigDocument)
    (cl-block jreturn
        (setf l_replace (Replace.jnew_1 l_hashMap))
        (setf l_newObjectConfigDocument (DomDocumentHelper.jm_create_1 (jm_all_1 l_replace l_objectConfigDocumentString)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Final ObjectConfig: " (XmlDocumentHelper.jm_toString_1 l_newObjectConfigDocument)) this "generate()")))
        (cl-return-from jreturn l_newObjectConfigDocument))))
(JR.inheritStatics "GenericStoreTransformInfoObjectConfig" "TransformInfoObjectConfig")


(JR.classPackage "GenericStoreTransformInfoObjectConfig" "org.allbinary.logic.visual.transform.info.objectConfig")

