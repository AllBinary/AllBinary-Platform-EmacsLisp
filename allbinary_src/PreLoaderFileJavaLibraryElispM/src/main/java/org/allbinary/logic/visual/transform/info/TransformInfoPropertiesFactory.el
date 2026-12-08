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

(defclass TransformInfoPropertiesFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformInfoPropertiesFactory.jcell_instance :jnone)
(defun TransformInfoPropertiesFactory.jstatic_instance ()
  (when (eq TransformInfoPropertiesFactory.jcell_instance :jnone) (setq TransformInfoPropertiesFactory.jcell_instance nil) (setq TransformInfoPropertiesFactory.jcell_instance (TransformInfoPropertiesFactory.jnew_0)))
  TransformInfoPropertiesFactory.jcell_instance)
(defun TransformInfoPropertiesFactory.jset_instance (value) (setq TransformInfoPropertiesFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoPropertiesFactory.jstatic_instance TransformInfoPropertiesFactory.jset_instance)

    
(defun TransformInfoPropertiesFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoPropertiesFactory.jstatic_instance)))))

    
(defun TransformInfoPropertiesFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoPropertiesFactory)))
    (TransformInfoPropertiesFactory.jinit_0 this)
    this))

(defun TransformInfoPropertiesFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this TransformInfoPropertiesFactory) l_node)
  (let (l_transformInfoChildNodeList l_transformInfoData l_attributes l_attrNode l_name l_labelNode l_label l_descriptionNode l_description l_objectFileNode l_objectFileName l_objectConfigFileNode l_objectConfigFileName l_templateFileNode l_templateFileName l_transformInfoProperties)
    (cl-block jreturn
        (setf l_transformInfoChildNodeList (jm_getChildNodes_0 l_node))
        (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
        (setf l_attributes (jm_getAttributes_0 l_node))
        (setf l_attrNode (jm_getNamedItem_1 l_attributes (slot-value l_transformInfoData 'f_NAME)))
        (setf l_name (jm_getValue_0 l_attrNode))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT) " View Name: ") l_name) this "toTransformInfoPropertiesHashMap()")))
        (setf l_labelNode (DomSearchHelper.jm_getNodeNoThrow_2 (slot-value l_transformInfoData 'f_LABEL) l_transformInfoChildNodeList))
        (setf l_label (DomNodeHelper.jm_getTextNodesValue_1 l_labelNode))
        (if (null l_label)
            (progn
            (setf l_label l_name)))
        (setf l_descriptionNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_DESCRIPTION) l_transformInfoChildNodeList))
        (setf l_description (DomNodeHelper.jm_getTextNodesValue_1 l_descriptionNode))
        (setf l_objectFileNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_OBJECTFILENAME) l_transformInfoChildNodeList))
        (setf l_objectFileName (DomNodeHelper.jm_getTextNodeValue_1 l_objectFileNode))
        (setf l_objectConfigFileNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_OBJECTCONFIGFILENAME) l_transformInfoChildNodeList))
        (setf l_objectConfigFileName (DomNodeHelper.jm_getTextNodeValue_1 l_objectConfigFileNode))
        (setf l_templateFileNode (DomSearchHelper.jm_getNode_2 (slot-value l_transformInfoData 'f_TEMPLATEFILENAME) l_transformInfoChildNodeList))
        (setf l_templateFileName (DomNodeHelper.jm_getTextNodeValue_1 l_templateFileNode))
        (setf l_transformInfoProperties (TransformInfoProperties.jnew_6 l_name l_label l_description l_objectFileName l_objectConfigFileName l_templateFileName))
        (cl-return-from jreturn l_transformInfoProperties))))


(JR.classPackage "TransformInfoPropertiesFactory" "org.allbinary.logic.visual.transform.info")

