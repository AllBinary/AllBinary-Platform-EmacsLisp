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
;;;; package views.business.context.modules.storefront.customizer.generic.page

(defclass PageValidationView (PageView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote PageValidationView) (quote (ValidationComponentInterface )))

    
(defun PageValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'PageValidationView)))
    (PageValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun PageValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PageView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "PageViewValidation()")))))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this PageValidationView))
  (let (l_isValid l_transformInfoEntityInterface l_pageObjectConfigInterface l_allViewsToBeModifiedVector l_size l_transformInfoInterface l_viewNameOfViewToBeModified l_stringBuffer l_httpTransformInfoInterface l_specifiedTransformInfoInterface l_hashMap l_title l_pageValidation l_document l_documentString l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
            (setf l_pageObjectConfigInterface (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this)))
            (setf l_allViewsToBeModifiedVector (jm_getGroupTransforms_0 l_pageObjectConfigInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Views To Be Modified: " (JR.str (jm_size_0 l_allViewsToBeModifiedVector))) this "get(transformInfoInterface)")))
            (setf l_size (jm_size_0 l_allViewsToBeModifiedVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_transformInfoInterface (jm_get_1 l_allViewsToBeModifiedVector l_index))
                (setf l_viewNameOfViewToBeModified (jm_getName_0 l_transformInfoInterface))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getTransformInfoInterface_0 this)))
                    (jm_append_1 l_stringBuffer " is modifying view: ")
                    (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()")))
                (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
                (setf l_specifiedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewNameOfViewToBeModified (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (jm_getName_0 (jm_getTransformInfoInterface_0 this)))
                    (jm_append_1 l_stringBuffer " is adding data to view: ")
                    (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "insert()")))
                (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (setf l_title (jm_substring_1 (jm_getName_0 l_specifiedTransformInfoInterface) (jm_length_0 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))))
                (if (= (JR.compareTo l_title "index") 0)
                    (progn
                    (jm_put_2 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (JR.concat (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)) " - Home Page")))
                    (progn
                    (jm_put_2 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (JR.concat (JR.concat (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)) " -") l_title))))
                (setf l_pageValidation (PageValidation.jnew_1 l_hashMap))
                (if (eq (jm_isValid_0 l_pageValidation) nil)
                    (progn
                    (setf l_isValid nil)))
                (if (eq l_isValid t)
                    (progn
                    (setf l_document (DomDocumentHelper.jm_create_0))
                    (jm_appendChild_1 l_document (jm_toXmlNode_1 l_pageValidation l_document))
                    (setf l_documentString (XmlDocumentHelper.jm_toString_1 l_document))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer l_viewNameOfViewToBeModified)
                        (jm_append_1 l_stringBuffer " is changing data in ")
                        (jm_append_1 l_stringBuffer (JR.toString (jm_getDataFilePath_0 l_specifiedTransformInfoInterface)))
                        (jm_append_1 l_stringBuffer (JR.unescape " to the following data:\\n"))
                        (jm_append_1 l_stringBuffer l_documentString)
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (jm_write_2 (CustomizerUtil.jm_getInstance_0) l_specifiedTransformInfoInterface l_documentString))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this PageValidationView))
  (let (l_stringBuffer l_transformInfoEntityInterface l_objectConfig l_httpTransformInfoInterface l_allViewsToBeModifiedVector l_size l_transformInfoInterface l_viewNameOfViewToBeModified l_specifiedTransformInfoInterface l_hashMap l_title l_pageValidation l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_transformInfoEntityInterface (TransformInfoEntityBuilder.jm_getInstance_0))
            (setf l_objectConfig (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this)))
            (setf l_httpTransformInfoInterface (jm_getTransformInfoInterface_0 this))
            (setf l_allViewsToBeModifiedVector (jm_getGroupTransforms_0 l_objectConfig))
            (setf l_size (jm_size_0 l_allViewsToBeModifiedVector))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_transformInfoInterface (jm_get_1 l_allViewsToBeModifiedVector l_index))
                (setf l_viewNameOfViewToBeModified (jm_getName_0 l_transformInfoInterface))
                (setf l_specifiedTransformInfoInterface (jm_get_3 l_transformInfoEntityInterface l_viewNameOfViewToBeModified (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (jm_getPageContext_0 l_httpTransformInfoInterface)))
                (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
                (setf l_title (jm_substring_1 (jm_getName_0 l_specifiedTransformInfoInterface) (jm_length_0 (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))))
                (if (= (JR.compareTo l_title "index") 0)
                    (progn
                    (jm_put_2 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (JR.concat (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)) " - Home Page")))
                    (progn
                    (jm_put_2 l_hashMap (slot-value (TitleData.jm_getInstance_0) 'f_TEXT) (JR.concat (JR.concat (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)) " -") l_title))))
                (setf l_pageValidation (PageValidation.jnew_1 l_hashMap))
                (if (eq (jm_isValid_0 l_pageValidation) nil)
                    (progn
                    (jm_append_1 l_stringBuffer (JR.concat "TransformInfo Name for PageValidation:" (jm_getName_0 l_specifiedTransformInfoInterface)))
                    (jm_append_1 l_stringBuffer (JR.concat "PageValidation:" (JR.str l_hashMap)))
                    (jm_append_1 l_stringBuffer (JR.concat "PageValidation Info:" (JR.str (jm_validationInfo_0 l_pageValidation)))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "An auto generated page name was invalid."))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this PageValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this PageValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this PageValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote PageView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "PageValidationView" "PageView")
(JR.inheritStatics "PageValidationView" "ValidationComponentInterface")


(JR.classPackage "PageValidationView" "views.business.context.modules.storefront.customizer.generic.page")

