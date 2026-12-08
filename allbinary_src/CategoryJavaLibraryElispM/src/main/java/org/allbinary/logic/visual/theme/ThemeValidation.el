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
;;;; package org.allbinary.logic.visual.theme

(defclass ThemeValidation (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_transformInfoInterface :initform nil)
   (f_styleValidationInterface :initform nil)
   (f_themeName :initform nil)
   (f_themePreviewImageName :initform nil)
   (f_webAppAbPath :initform nil)
   (f_categoryAbPath :initform nil)
   (f_fileAbPath :initform nil)))

(JR.registerInterfaces (quote ThemeValidation) (quote (ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface )))

    
(defun ThemeValidation.jnew_3 (l_transformInfoInterface l_cssStyleValidation l_categoryThemePath)
  (let ((this (make-instance 'ThemeValidation)))
    (ThemeValidation.jinit_3 this l_transformInfoInterface l_cssStyleValidation l_categoryThemePath)
    this))

(defun ThemeValidation.jinit_3 (this l_transformInfoInterface l_cssStyleValidation l_categoryThemePath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_pathData l_pathUtil)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf l_pathData (AbPathData.jm_getInstance_0))
        (setf l_pathUtil (PathUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_categoryAbPath) (jm_removeNameFromPath_1 l_pathUtil l_categoryThemePath))
        (setf (JR.lexicalField this 'f_themeName) (jm_getNameFromPath_1 l_pathData l_categoryThemePath))
        (setf (JR.lexicalField this 'f_styleValidationInterface) l_cssStyleValidation)
        (jm_init_0 this)))
  this)

    
(defun ThemeValidation.jnew_2 (l_transformInfoInterface l_hashMap)
  (let ((this (make-instance 'ThemeValidation)))
    (ThemeValidation.jinit_2 this l_transformInfoInterface l_hashMap)
    this))

(defun ThemeValidation.jinit_2 (this l_transformInfoInterface l_hashMap)
  (JR.overload (list
    (list (function ThemeValidation.jinit_2__1) (list "?" "L:TransformInfoInterface" "L:HashMap"))
    (list (function ThemeValidation.jinit_2__2) (list "?" "L:StoreThemeCategoryInterface" "L:Node"))) this l_transformInfoInterface l_hashMap))

(defun ThemeValidation.jinit_2__1 (this l_transformInfoInterface l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_categoryThemeAbPath l_pathData l_pathUtil l_stringBuffer)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf l_categoryThemeAbPath (AbPath.jnew_2 (jm_get_1 l_hashMap (slot-value (ThemeData.jm_getInstance_0) 'f_PATH)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_pathData (AbPathData.jm_getInstance_0))
        (setf l_pathUtil (PathUtil.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_categoryAbPath) (jm_removeNameFromPath_1 l_pathUtil (jm_toString_0 l_categoryThemeAbPath)))
        (setf (JR.lexicalField this 'f_themeName) (jm_getNameFromPath_1 l_pathData (jm_toString_0 l_categoryThemeAbPath)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "CategoryThemePath: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 l_categoryThemeAbPath))
            (jm_append_1 l_stringBuffer " & CategoryPath: ")
            (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_categoryAbPath)))
            (jm_append_1 l_stringBuffer " & ThemeName: ")
            (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_themeName))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Http Request Constructor" this (jm_toString_0 l_stringBuffer))))
        (jm_init_0 this)))
  this)

    
(defun ThemeValidation.jinit_2__2 (this l_storeThemeCategoryInterface l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
  (let (l_themeNameNode l_valueNode l_previewImageNameNode l_previewImageNameValueNode)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) (jm_getTransformInfoInterface_0 l_storeThemeCategoryInterface))
        (setf (JR.lexicalField this 'f_categoryAbPath) (jm_getPath_0 l_storeThemeCategoryInterface))
        (setf l_themeNameNode (DomSearchHelper.jm_getNode_2 (slot-value (ThemeData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_node)))
        (setf l_valueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_themeNameNode)))
        (setf (JR.lexicalField this 'f_themeName) (DomNodeHelper.jm_getTextNodeValue_1 l_valueNode))
        (setf l_previewImageNameNode (DomSearchHelper.jm_getNode_2 (slot-value (ThemeData.jm_getInstance_0) 'f_PREVIEW_IMAGE_NAME) (jm_getChildNodes_0 l_node)))
        (setf l_previewImageNameValueNode (DomSearchHelper.jm_getNode_2 (DomData.jstatic_VALUE) (jm_getChildNodes_0 l_previewImageNameNode)))
        (setf (JR.lexicalField this 'f_themePreviewImageName) (DomNodeHelper.jm_getTextNodeValue_1 l_previewImageNameValueNode))
        (setf (JR.lexicalField this 'f_webAppAbPath) (jm_getWebAppPath_0 l_storeThemeCategoryInterface))
        (jm_init_1 this l_storeThemeCategoryInterface)))
  this)

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this ThemeValidation))
  (let (l_categoryFactoryInterface l_categoryLoaderInterface l_rootStoreThemeCategoryInterface)
    (cl-block jreturn
        (setf l_categoryFactoryInterface (StoreThemeCategoryFactory.jnew_1 (jm_getTransformInfoInterface_0 this)))
        (setf l_categoryLoaderInterface (CategoryLoaderFactory.jm_getInstance_1 l_categoryFactoryInterface))
        (setf l_rootStoreThemeCategoryInterface (jm_getRootInstance_0 l_categoryFactoryInterface))
        (jm_init_1 this l_rootStoreThemeCategoryInterface))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this ThemeValidation) l_storeThemeCategoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileAbPath) (AbPath.jnew_2 (JR.concat (JR.toString (jm_getRootFilePath_0 l_storeThemeCategoryInterface)) (jm_toString_0 (JR.lexicalField this 'f_categoryAbPath))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf (JR.lexicalField this 'f_webAppAbPath) (jm_getWebAppPath_0 l_storeThemeCategoryInterface)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformInfoInterface)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_themeName)))))

    
(unless (fboundp 'jm_getPreviewImageName_0) (cl-defgeneric jm_getPreviewImageName_0 (this)))
(cl-defmethod jm_getPreviewImageName_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_themePreviewImageName)))))

    
(unless (fboundp 'jm_getPreviewImagePath_0) (cl-defgeneric jm_getPreviewImagePath_0 (this)))
(cl-defmethod jm_getPreviewImagePath_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (jm_toString_0 (JR.lexicalField this 'f_webAppAbPath)) (jm_toString_0 (JR.lexicalField this 'f_categoryAbPath)))))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_categoryAbPath))))))

    
(unless (fboundp 'jm_getCssStyleValidation_0) (cl-defgeneric jm_getCssStyleValidation_0 (this)))
(cl-defmethod jm_getCssStyleValidation_0 ((this ThemeValidation))
  (let (l_cssStyleFileAbPath l_cryptFileReader l_document)
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_styleValidationInterface))
            (progn
            (setf l_cssStyleFileAbPath (AbPath.jnew_2 (jm_toString_0 (JR.lexicalField this 'f_fileAbPath)) (JR.concat (JR.concat (JR.lexicalField this 'f_themeName) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))))
            (setf l_cryptFileReader (CryptFileReader.jnew_2 (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION) (slot-value (CategoryData.jm_getInstance_0) 'f_ENCRYPTED_EXTENSION)))
            (setf l_document (DomDocumentHelper.jm_create_1 (jm_get_1 l_cryptFileReader l_cssStyleFileAbPath)))
            (setf (JR.lexicalField this 'f_styleValidationInterface) (CssStyleValidation.jnew_1 l_document))))
        (cl-return-from jreturn (JR.lexicalField this 'f_styleValidationInterface)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this ThemeValidation))
  (let (l_isValid)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_isValid t)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (jm_toString_0 (JR.lexicalField this 'f_categoryAbPath)) (AbSqlData.jstatic_MINSTRING) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (setf l_isValid nil)))
            (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_themeName) (AbSqlData.jstatic_MINSTRING) (AbSqlData.jstatic_MAXSTRING)))
                (progn
                (setf l_isValid nil)))
            (if (not (jm_booleanValue_0 (jm_isValid_0 (jm_getCssStyleValidation_0 this))))
                (progn
                (setf l_isValid nil)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "End: " (JR.str l_isValid)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn l_isValid)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to validate form" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this ThemeValidation))
  (let (l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Theme Validation Error")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this ThemeValidation) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this ThemeValidation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this ThemeValidation))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (jm_add_1 l_vector (jm_getName_0 this))
        (jm_add_1 l_vector (jm_getPath_0 this))
        (jm_add_1 l_vector (jm_getPreviewImageName_0 this))
        (jm_add_1 l_vector (jm_getPreviewImagePath_0 this))
        (cl-return-from jreturn l_vector))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this ThemeValidation))
  (let (l_themeData l_hashMap)
    (cl-block jreturn
        (setf l_themeData (ThemeData.jm_getInstance_0))
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashMap (slot-value l_themeData 'f_NAME) (jm_getName_0 this))
        (jm_put_2 l_hashMap (slot-value l_themeData 'f_PATH) (jm_getPath_0 this))
        (jm_put_2 l_hashMap (slot-value l_themeData 'f_PREVIEW_IMAGE_NAME) (jm_getPreviewImageName_0 this))
        (jm_put_2 l_hashMap (slot-value l_themeData 'f_PREVIEW_IMAGE_PATH) (jm_getPreviewImagePath_0 this))
        (cl-return-from jreturn l_hashMap))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this ThemeValidation) l_document)
  (let (l_node l_domNodeInterface)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (ThemeData.jm_getInstance_0) 'f_NAME) (jm_toHashMap_0 this)))
        (setf l_domNodeInterface (jm_getCssStyleValidation_0 this))
        (jm_appendChild_1 l_node (jm_toXmlNode_1 l_domNodeInterface l_document))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "ThemeValidation" "ThemeInterface")
(JR.inheritStatics "ThemeValidation" "ValidationInterface")
(JR.inheritStatics "ThemeValidation" "DomNodeInterface")
(JR.inheritStatics "ThemeValidation" "CompositeTransformInfoInterface")


(JR.classPackage "ThemeValidation" "org.allbinary.logic.visual.theme")

