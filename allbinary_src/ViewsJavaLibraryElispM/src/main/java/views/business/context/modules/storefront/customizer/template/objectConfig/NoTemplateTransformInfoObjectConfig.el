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
;;;; package views.business.context.modules.storefront.customizer.template.objectConfig

(defclass NoTemplateTransformInfoObjectConfig (TransformInfoObjectConfig)
  ((f_logUtil :initform nil)))

    
(defun NoTemplateTransformInfoObjectConfig.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'NoTemplateTransformInfoObjectConfig)))
    (NoTemplateTransformInfoObjectConfig.jinit_1 this l_transformInfoInterface)
    this))

(defun NoTemplateTransformInfoObjectConfig.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(defun NoTemplateTransformInfoObjectConfig.jnew_2 (l_transformInfoInterface l_document)
  (let ((this (make-instance 'NoTemplateTransformInfoObjectConfig)))
    (NoTemplateTransformInfoObjectConfig.jinit_2 this l_transformInfoInterface l_document)
    this))

(defun NoTemplateTransformInfoObjectConfig.jinit_2 (this l_transformInfoInterface l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 2 this l_transformInfoInterface l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(defun NoTemplateTransformInfoObjectConfig.jnew_3 (l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'NoTemplateTransformInfoObjectConfig)))
    (NoTemplateTransformInfoObjectConfig.jinit_3 this l_transformInfoInterface l_name l_type)
    this))

(defun NoTemplateTransformInfoObjectConfig.jinit_3 (this l_transformInfoInterface l_name l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoObjectConfig" 3 this l_transformInfoInterface l_name l_type)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(unless (fboundp 'jm_generate_1) (cl-defgeneric jm_generate_1 (this p1)))
(cl-defmethod jm_generate_1 ((this NoTemplateTransformInfoObjectConfig) l_objectConfigDocument)
  (let (l_docString l_storeName l_viewName l_hashMap l_VARKEY l_pageName l_replace l_newObjectConfigDocument)
    (cl-block jreturn
        (setf l_docString (XmlDocumentHelper.jm_toString_1 l_objectConfigDocument))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Initial ObjectConfig: " l_docString) this "generate()")))
        (setf l_storeName (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))
        (setf l_viewName (jm_getName_0 (jm_getTransformInfoInterface_0 this)))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_VARKEY (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_VARKEY))
        (jm_put_2 l_hashMap (JR.concat l_VARKEY (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) l_storeName)
        (jm_put_2 l_hashMap (JR.concat l_VARKEY (slot-value (TransformInfoData.jm_getInstance_0) 'f_OWNER)) l_viewName)
        (setf l_pageName (jm_getPageNameHack_2 (TransformTemplateCustomizerUtil.jm_getInstance_0) (jm_getName_0 (jm_getTransformInfoInterface_0 this)) (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this))))
        (jm_put_2 l_hashMap (JR.concat l_VARKEY (slot-value (TransformInfoData.jm_getInstance_0) 'f_PARTIAL)) l_pageName)
        (setf l_replace (Replace.jnew_1 l_hashMap))
        (setf l_newObjectConfigDocument (DomDocumentHelper.jm_create_1 (jm_all_1 l_replace l_docString)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Final ObjectConfig: " (XmlDocumentHelper.jm_toString_1 l_newObjectConfigDocument)) this "generate()")))
        (cl-return-from jreturn l_newObjectConfigDocument))))
(JR.inheritStatics "NoTemplateTransformInfoObjectConfig" "TransformInfoObjectConfig")


(JR.classPackage "NoTemplateTransformInfoObjectConfig" "views.business.context.modules.storefront.customizer.template.objectConfig")

