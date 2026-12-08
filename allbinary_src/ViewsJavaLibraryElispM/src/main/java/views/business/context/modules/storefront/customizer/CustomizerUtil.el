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
;;;; package views.business.context.modules.storefront.customizer

(defclass CustomizerUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar CustomizerUtil.jcell_instance :jnone)
(defun CustomizerUtil.jstatic_instance ()
  (when (eq CustomizerUtil.jcell_instance :jnone) (setq CustomizerUtil.jcell_instance nil) (setq CustomizerUtil.jcell_instance (CustomizerUtil.jnew_0)))
  CustomizerUtil.jcell_instance)
(defun CustomizerUtil.jset_instance (value) (setq CustomizerUtil.jcell_instance value))
(gv-define-simple-setter CustomizerUtil.jstatic_instance CustomizerUtil.jset_instance)

    
(defun CustomizerUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CustomizerUtil.jstatic_instance)))))

    
(defun CustomizerUtil.jnew_0 ()
  (let ((this (make-instance 'CustomizerUtil)))
    (CustomizerUtil.jinit_0 this)
    this))

(defun CustomizerUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTransformInfoInterfaceToCustomize_2) (cl-defgeneric jm_getTransformInfoInterfaceToCustomize_2 (this p1 p2)))
(cl-defmethod jm_getTransformInfoInterfaceToCustomize_2 ((this CustomizerUtil) l_customizerTransformInfoInterface l_transformInfoInterface)
  (let (l_transformInfoEntityInterface l_viewName l_httpTransformInfoInterface l_customizedTransformInfoInterface)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_customizerTransformInfoInterface)) this "getTransformInfoInterfaceToCustomize()")))
        (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (setf l_viewName (jm_getName_0 l_transformInfoInterface))
        (setf l_httpTransformInfoInterface l_customizerTransformInfoInterface)
        (setf l_customizedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewName (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
        (cl-return-from jreturn l_customizedTransformInfoInterface))))

    
(unless (fboundp 'jm_getTransformInfoObjectConfigComponentNodesToCustomize_2) (cl-defgeneric jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 (this p1 p2)))
(cl-defmethod jm_getTransformInfoObjectConfigComponentNodesToCustomize_2 ((this CustomizerUtil) l_customizerTransformInfoInterface l_transformInfoInterface)
  (let (l_transformInfoEntityInterface l_viewName l_httpTransformInfoInterface l_customizedTransformInfoInterface)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_customizerTransformInfoInterface)) this "getTransformInfoObjectConfigComponentNodesToCustomize()")))
        (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (setf l_viewName (jm_getName_0 l_transformInfoInterface))
        (setf l_httpTransformInfoInterface l_customizerTransformInfoInterface)
        (setf l_customizedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewName (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
        (cl-return-from jreturn (jm_getTransformInfoObjectConfigComponentNodes_1 this l_customizedTransformInfoInterface)))))

    
(unless (fboundp 'jm_getTransformInfoObjectConfigComponentNodes_1) (cl-defgeneric jm_getTransformInfoObjectConfigComponentNodes_1 (this p1)))
(cl-defmethod jm_getTransformInfoObjectConfigComponentNodes_1 ((this CustomizerUtil) l_transformInfoInterface)
  (let (l_transformInfoObjectConfigInterface)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "getTransformInfoObjectConfigComponentNodes()")))
        (setf l_transformInfoObjectConfigInterface (jm_getObjectConfigInterface_0 l_transformInfoInterface))
        (cl-return-from jreturn (jm_getTransforms_0 l_transformInfoObjectConfigInterface)))))

    
(unless (fboundp 'jm_getTransformInfoObjectConfigGroupComponentNodes_1) (cl-defgeneric jm_getTransformInfoObjectConfigGroupComponentNodes_1 (this p1)))
(cl-defmethod jm_getTransformInfoObjectConfigGroupComponentNodes_1 ((this CustomizerUtil) l_transformInfoInterface)
  (let (l_transformInfoObjectConfigInterface)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "getTransformInfoObjectConfigComponentNodes()")))
        (setf l_transformInfoObjectConfigInterface (jm_getObjectConfigInterface_0 l_transformInfoInterface))
        (cl-return-from jreturn (jm_getGroupTransforms_0 l_transformInfoObjectConfigInterface)))))

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this CustomizerUtil) l_transformInfoInterface l_domNodeInterface)
  (let (l_transformInfoEntityInterface l_allViewsToBeModified l_document l_documentString l_stringBuffer l_size l_transformInfo l_viewNameOfViewToBeModified l_httpTransformInfoInterface l_specifiedTransformInfoInterface l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "insert()")))
        (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (setf l_allViewsToBeModified (jm_getTransformInfoObjectConfigGroupComponentNodes_1 this l_transformInfoInterface))
        (setf l_document (DomDocumentHelper.jm_create_0))
        (jm_appendChild_1 l_document (jm_toXmlNode_1 l_domNodeInterface l_document))
        (setf l_documentString (XmlDocumentHelper.jm_toString_1 l_document))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_append_1 l_stringBuffer "Total Views For Modification: ")
            (jm_appendint_1 l_stringBuffer (jm_size_0 l_allViewsToBeModified))
            (jm_append_1 l_stringBuffer " New Xml/Data: ")
            (jm_append_1 l_stringBuffer l_documentString)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()")))
        (jm_setData_1 l_transformInfoInterface l_documentString)
        (setf l_size (jm_size_0 l_allViewsToBeModified))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_transformInfo (jm_get_1 l_allViewsToBeModified l_index))
            (setf l_viewNameOfViewToBeModified (jm_getName_0 l_transformInfo))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (jm_getName_0 l_transformInfoInterface))
                (jm_append_1 l_stringBuffer " is modifying view: ")
                (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()")))
            (setf l_httpTransformInfoInterface l_transformInfoInterface)
            (setf l_specifiedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewNameOfViewToBeModified (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
            (if (null l_specifiedTransformInfoInterface)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer (jm_getName_0 l_transformInfoInterface))
                    (jm_append_1 l_stringBuffer " is unable to add data to view: ")
                    (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                    (jm_append_1 l_stringBuffer " since it does not exist")
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()"))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (jm_getName_0 l_transformInfoInterface) " is adding data to view: ") l_viewNameOfViewToBeModified) this "insert()")))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                    (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                    (jm_append_1 l_stringBuffer " is changing data in ")
                    (jm_append_1 l_stringBuffer (JR.toString (jm_getDataFilePath_0 l_specifiedTransformInfoInterface)))
                    (jm_append_1 l_stringBuffer (JR.unescape " to the following data:\\n"))
                    (jm_append_1 l_stringBuffer l_documentString)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()")))
                (jm_write_2 this l_specifiedTransformInfoInterface l_documentString))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_write_2) (cl-defgeneric jm_write_2 (this p1 p2)))
(cl-defmethod jm_write_2 ((this CustomizerUtil) l_specifiedTransformInfoInterface l_documentString)
  (let (l_transformInfoEntityInterface)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_specifiedTransformInfoInterface)) this "write()")))
        (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (jm_setData_1 l_specifiedTransformInfoInterface l_documentString)
        (jm_update_1 l_transformInfoEntityInterface (jm_toHashMap_0 l_specifiedTransformInfoInterface)))))

    
(unless (fboundp 'jm_getViewDataForComponentsInObjectConfig_1) (cl-defgeneric jm_getViewDataForComponentsInObjectConfig_1 (this p1)))
(cl-defmethod jm_getViewDataForComponentsInObjectConfig_1 ((this CustomizerUtil) l_transformInfoInterface)
  (let (l_transformInfoObjectConfigInterface l_allViewsToBeModified l_transformInfoEntityInterface l_size l_nextTransformInfoInterface l_viewNameOfViewToBeModified l_httpTransformInfoInterface l_specifiedTransformInfoInterface l_index)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "getViewDataForComponentsInObjectConfig()")))
        (setf l_transformInfoObjectConfigInterface (jm_getObjectConfigInterface_0 l_transformInfoInterface))
        (setf l_allViewsToBeModified (jm_getGroupTransforms_0 l_transformInfoObjectConfigInterface))
        (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
        (setf l_size (jm_size_0 l_allViewsToBeModified))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextTransformInfoInterface (jm_get_1 l_allViewsToBeModified l_index))
            (setf l_viewNameOfViewToBeModified (jm_getName_0 l_nextTransformInfoInterface))
            (setf l_httpTransformInfoInterface l_transformInfoInterface)
            (setf l_specifiedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewNameOfViewToBeModified (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
            (cl-return-from jreturn (jm_getDataDocument_0 l_specifiedTransformInfoInterface)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" "No Components Specified in ObjectConfig")))))


(JR.classPackage "CustomizerUtil" "views.business.context.modules.storefront.customizer")

