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
;;;; package views.business.context.modules.storefront.customizer.template

;Sets Template Type
(defclass InsertCustomizerValidationView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_viewName :initform nil)))

(JR.registerInterfaces (quote InsertCustomizerValidationView) (quote (ValidationComponentInterface )))

    
(defun InsertCustomizerValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InsertCustomizerValidationView)))
    (InsertCustomizerValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun InsertCustomizerValidationView.jinit_1 (this l_transformInfoInterface)
  (let (l_requestHashMap)
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf l_requestHashMap (jm_toHashMap_0 (RequestParams.jnew_1 (jm_getPageContext_0 this))))
        (setf (JR.lexicalField this 'f_viewName) (jm_get_1 l_requestHashMap (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME)))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this InsertCustomizerValidationView))
  (let (l_isValid l_objectConfig l_componentVector l_size l_stringBuffer l_transformInfo l_transformInfoName l_componentInterface l_templateViewObjectConfig l_storeName l_endIndex l_storePrepend l_viewNamePostfix l_newViewNameStringBuffer l_commonSeps l_transformInfosData l_newViewName l_updatedTransformInfoHashMap l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Started Validation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_isValid t)
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_viewName))
                (progn
                (setf l_isValid nil))
                (progn
                (setf l_objectConfig (NoTemplateTransformInfoObjectConfig.jnew_2 (jm_getTransformInfoInterface_0 this) (jm_toXmlDoc_0 (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this)))))
                (setf l_componentVector (jm_getGroupTransforms_0 l_objectConfig))
                (setf l_size (jm_size_0 l_componentVector))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Pointing ")
                    (jm_appendint_1 l_stringBuffer (jm_size_0 l_componentVector))
                    (jm_append_1 l_stringBuffer " Components")
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_transformInfo (jm_get_1 l_componentVector l_index))
                    (setf l_transformInfoName (jm_getName_0 l_transformInfo))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Setting Template Component with ViewName: " l_transformInfoName) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (setf l_componentInterface (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_transformInfoName (jm_getTransformInfoInterface_0 this)))
                    (setf l_templateViewObjectConfig (InsertTemplateCustomizerTransformInfoObjectConfig.jnew_2 (jm_getTransformInfoInterface_0 l_componentInterface) (jm_toXmlDoc_0 (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 l_componentInterface)))))
                    (setf l_storeName (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))
                    (setf l_endIndex (JR.i32 (+ (JR.indexOf (JR.lexicalField this 'f_viewName) l_storeName) (length l_storeName))))
                    (setf l_storePrepend (JR.substring (JR.lexicalField this 'f_viewName) 0 l_endIndex))
                    (setf l_viewNamePostfix (JR.substring (JR.lexicalField this 'f_viewName) l_endIndex (length (JR.lexicalField this 'f_viewName))))
                    (setf l_newViewNameStringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_newViewNameStringBuffer l_storePrepend)
                    (setf l_commonSeps (CommonSeps.jm_getInstance_0))
                    (setf l_transformInfosData (TransformInfosData.jm_getInstance_0))
                    (if (>= (JR.indexOf l_transformInfoName (slot-value l_transformInfosData 'f_SMALL_PREVIEW)) 0)
                        (progn
                        (jm_append_1 l_newViewNameStringBuffer (slot-value l_commonSeps 'f_SPACE))
                        (jm_append_1 l_newViewNameStringBuffer (slot-value l_transformInfosData 'f_SMALL_PREVIEW)))
                        (if (>= (JR.indexOf l_transformInfoName (slot-value l_transformInfosData 'f_PREVIEW)) 0)
                        (progn
                        (jm_append_1 l_newViewNameStringBuffer (slot-value l_commonSeps 'f_SPACE))
                        (jm_append_1 l_newViewNameStringBuffer (slot-value l_transformInfosData 'f_PREVIEW)))))
                    (jm_append_1 l_newViewNameStringBuffer (slot-value l_commonSeps 'f_SPACE))
                    (jm_append_1 l_newViewNameStringBuffer l_viewNamePostfix)
                    (if (>= (JR.indexOf l_transformInfoName (GeneratorTransformInfoData.jstatic_NAME)) 0)
                        (progn
                        (jm_append_1 l_newViewNameStringBuffer (slot-value l_commonSeps 'f_SPACE))
                        (jm_append_1 l_newViewNameStringBuffer (GeneratorTransformInfoData.jstatic_NAME))))
                    (setf l_newViewName (jm_toString_0 l_newViewNameStringBuffer))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Template Component: ")
                        (jm_append_1 l_stringBuffer l_transformInfoName)
                        (jm_append_1 l_stringBuffer (JR.unescape "\\n Now Pointing To View Name: "))
                        (jm_append_1 l_stringBuffer l_newViewName)
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (jm_set_1 l_templateViewObjectConfig l_newViewName)
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "Template Component: ")
                        (jm_append_1 l_stringBuffer l_transformInfoName)
                        (jm_append_1 l_stringBuffer (JR.unescape "\\n with ObjectConfig: "))
                        (jm_append_1 l_stringBuffer (jm_toString_0 l_templateViewObjectConfig))
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (jm_setObjectConfigInterface_1 (jm_getTransformInfoInterface_0 l_componentInterface) l_templateViewObjectConfig)
                    (setf l_updatedTransformInfoHashMap (jm_toHashMap_0 (jm_getTransformInfoInterface_0 l_componentInterface)))
                    (jm_update_1 (TransformInfoEntityBuilder.jm_getInstance_0) l_updatedTransformInfoHashMap))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this InsertCustomizerValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Error: Template Name Is Empty.")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this InsertCustomizerValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this InsertCustomizerValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this InsertCustomizerValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_view_1 (ValidationOnlyTempUtil.jm_getInstance_0) this)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this InsertCustomizerValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "InsertCustomizerValidationView" "HttpStoreComponentView")
(JR.inheritStatics "InsertCustomizerValidationView" "ValidationComponentInterface")


(JR.classPackage "InsertCustomizerValidationView" "views.business.context.modules.storefront.customizer.template")

