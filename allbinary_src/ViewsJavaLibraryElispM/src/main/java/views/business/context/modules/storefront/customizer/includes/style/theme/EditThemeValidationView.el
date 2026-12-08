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
;;;; package views.business.context.modules.storefront.customizer.includes.style.theme

(defclass EditThemeValidationView (ThemeCustomizerView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote EditThemeValidationView) (quote (ValidationComponentInterface )))

    
(defun EditThemeValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'EditThemeValidationView)))
    (EditThemeValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun EditThemeValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ThemeCustomizerView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this EditThemeValidationView))
  (let (l_isValid l_categoryFactoryInterface l_categoryLoaderInterface l_rootStoreThemeCategoryInterface l_storeThemeCategoryInterface l_domNodeInterface l_document l_documentString)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (setf l_categoryFactoryInterface (StoreThemeCategoryFactory.jnew_1 (jm_getTransformInfoInterface_0 this)))
            (setf l_categoryLoaderInterface (CategoryLoaderFactory.jm_getInstance_1 l_categoryFactoryInterface))
            (setf l_rootStoreThemeCategoryInterface (jm_getRootInstance_0 l_categoryFactoryInterface))
            (setf l_storeThemeCategoryInterface (jm_getAll_1 l_categoryLoaderInterface l_rootStoreThemeCategoryInterface))
            (setf (JR.lexicalField this 'f_validationInterface) (StoreThemeCategoryPathValidationView.jnew_1 l_storeThemeCategoryInterface))
            (setf l_isValid (jm_isValid_0 (JR.lexicalField this 'f_validationInterface)))
            (setf l_domNodeInterface (JR.lexicalField this 'f_validationInterface))
            (setf l_document (DomDocumentHelper.jm_create_0))
            (jm_appendChild_1 l_document (jm_toXmlNode_1 l_domNodeInterface l_document))
            (setf l_documentString (XmlDocumentHelper.jm_toString_1 l_document))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Setting Data: " l_documentString) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
            (jm_setData_1 (jm_getTransformInfoInterface_0 this) l_documentString)
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this EditThemeValidationView))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_validationInfo_0 (JR.lexicalField this 'f_validationInterface)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this EditThemeValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this EditThemeValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this EditThemeValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote ThemeCustomizerView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "EditThemeValidationView" "ThemeCustomizerView")
(JR.inheritStatics "EditThemeValidationView" "ValidationComponentInterface")


(JR.classPackage "EditThemeValidationView" "views.business.context.modules.storefront.customizer.includes.style.theme")

