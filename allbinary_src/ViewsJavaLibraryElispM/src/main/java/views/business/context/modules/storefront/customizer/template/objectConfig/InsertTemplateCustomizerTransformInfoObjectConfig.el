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

(defclass InsertTemplateCustomizerTransformInfoObjectConfig (NoTemplateTransformInfoObjectConfig)
  ((f_logUtil :initform nil)))

    
(defun InsertTemplateCustomizerTransformInfoObjectConfig.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InsertTemplateCustomizerTransformInfoObjectConfig)))
    (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1 this l_transformInfoInterface)
    this))

(defun InsertTemplateCustomizerTransformInfoObjectConfig.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NoTemplateTransformInfoObjectConfig" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(defun InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2 (l_transformInfoInterface l_document)
  (let ((this (make-instance 'InsertTemplateCustomizerTransformInfoObjectConfig)))
    (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2 this l_transformInfoInterface l_document)
    this))

(defun InsertTemplateCustomizerTransformInfoObjectConfig.jinit_2 (this l_transformInfoInterface l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NoTemplateTransformInfoObjectConfig" 2 this l_transformInfoInterface l_document)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(defun InsertTemplateCustomizerTransformInfoObjectConfig.jnew_3 (l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'InsertTemplateCustomizerTransformInfoObjectConfig)))
    (InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3 this l_transformInfoInterface l_name l_type)
    this))

(defun InsertTemplateCustomizerTransformInfoObjectConfig.jinit_3 (this l_transformInfoInterface l_name l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NoTemplateTransformInfoObjectConfig" 3 this l_transformInfoInterface l_name l_type)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this InsertTemplateCustomizerTransformInfoObjectConfig) l_aParentViewName)
  (let (l_document l_parentComponentsNodeList l_objectConfigNode l_parentComponentsNode l_transformInfoDomNodeView l_componentNode)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Setting: " l_aParentViewName) this "set()")))
        (setf l_document (jm_toXmlDoc_0 this))
        (setf l_parentComponentsNodeList (jm_getElementsByTagName_1 l_document (slot-value (TransformInfosData.jm_getInstance_0) 'f_NAME)))
        (if (and (not (null l_parentComponentsNodeList)) (> (jm_getLength_0 l_parentComponentsNodeList) 0))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Replacing" this "set()")))
            (setf l_componentNode (jm_item_1 (jm_getChildNodes_0 (jm_item_1 l_parentComponentsNodeList 0)) 0))
            (if (not (null l_componentNode))
                (progn
                (jm_removeChild_1 l_document l_componentNode)))
            (jm_appendChild_1 (jm_item_1 l_parentComponentsNodeList 0) (jm_toXmlNode_1 (TransformInfoDomNodeView.jnew_1 l_aParentViewName) l_document)))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Setting" this "set()")))
            (setf l_objectConfigNode (jm_item_1 (jm_getElementsByTagName_1 l_document (slot-value (TransformInfoObjectConfigData.jm_getInstance_0) 'f_NAME)) 0))
            (setf l_parentComponentsNode (jm_createElement_1 l_document (slot-value (TransformInfosData.jm_getInstance_0) 'f_NAME)))
            (jm_appendChild_1 l_objectConfigNode l_parentComponentsNode)
            (setf l_transformInfoDomNodeView (TransformInfoDomNodeView.jnew_1 l_aParentViewName))
            (jm_appendChild_1 l_parentComponentsNode (jm_toXmlNode_1 l_transformInfoDomNodeView l_document)))))))
(JR.inheritStatics "InsertTemplateCustomizerTransformInfoObjectConfig" "NoTemplateTransformInfoObjectConfig")


(JR.classPackage "InsertTemplateCustomizerTransformInfoObjectConfig" "views.business.context.modules.storefront.customizer.template.objectConfig")

