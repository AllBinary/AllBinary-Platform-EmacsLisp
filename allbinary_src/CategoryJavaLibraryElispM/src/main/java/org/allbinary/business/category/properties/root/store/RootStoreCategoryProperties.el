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
;;;; package org.allbinary.business.category.properties.root.store

(defclass RootStoreCategoryProperties (JObject)
  ((f_logUtil :initform nil)
   (f_pathData :initform nil)
   (f_fileAbPath :initform nil)
   (f_abPath :initform nil)
   (f_category :initform nil)
   (f_isRealRoot :initform nil)
   (f_webAppAbPath :initform nil)
   (f_transformInfoInterface :initform nil)))

(JR.registerInterfaces (quote RootStoreCategoryProperties) (quote (RootCategoryPropertiesInterface CategoryPropertiesInterface )))

    
(defun RootStoreCategoryProperties.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'RootStoreCategoryProperties)))
    (RootStoreCategoryProperties.jinit_1 this l_transformInfoInterface)
    this))

(defun RootStoreCategoryProperties.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathData) (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_abPath) (AbPath.jm_createAbPath_0))
        (setf (JR.lexicalField this 'f_category) (slot-value (CategoryData.jm_getInstance_0) 'f_ROOTCATEGORY))
        (setf (JR.lexicalField this 'f_isRealRoot) t)
        (jm_initPath_0 this)
        (jm_log_0 this)))
  this)

    
(defun RootStoreCategoryProperties.jnew_2 (l_transformInfoInterface l_categoryAbPath)
  (let ((this (make-instance 'RootStoreCategoryProperties)))
    (RootStoreCategoryProperties.jinit_2 this l_transformInfoInterface l_categoryAbPath)
    this))

(defun RootStoreCategoryProperties.jinit_2 (this l_transformInfoInterface l_categoryAbPath)
  (JR.overload (list
    (list (function RootStoreCategoryProperties.jinit_2__1) (list "?" "L:TransformInfoInterface" "L:AbPath"))
    (list (function RootStoreCategoryProperties.jinit_2__2) (list "?" "L:TransformInfoInterface" "L:Node"))
    (list (function RootStoreCategoryProperties.jinit_2__3) (list "?" "L:TransformInfoInterface" "L:HashMap"))) this l_transformInfoInterface l_categoryAbPath))

(defun RootStoreCategoryProperties.jinit_2__1 (this l_transformInfoInterface l_categoryAbPath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathData) (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_abPath) l_categoryAbPath)
        (setf (JR.lexicalField this 'f_category) (jm_getNameFromPath_1 (JR.lexicalField this 'f_pathData) (jm_toString_0 l_categoryAbPath)))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_category))
            (progn
            (setf (JR.lexicalField this 'f_isRealRoot) t)
            (setf (JR.lexicalField this 'f_category) (slot-value (CategoryData.jm_getInstance_0) 'f_ROOTCATEGORY))))
        (jm_initPath_0 this)
        (jm_log_0 this)))
  this)

    
(defun RootStoreCategoryProperties.jinit_2__2 (this l_transformInfoInterface l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathData) (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_categoryPath)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf l_categoryPath (CategoryUtil.jm_getNameFromNode_1 l_node))
        (setf (JR.lexicalField this 'f_abPath) (AbPath.jnew_2 l_categoryPath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf (JR.lexicalField this 'f_category) (jm_getNameFromPath_1 (JR.lexicalField this 'f_pathData) l_categoryPath))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_category))
            (progn
            (setf (JR.lexicalField this 'f_isRealRoot) t)
            (setf (JR.lexicalField this 'f_category) (slot-value (CategoryData.jm_getInstance_0) 'f_ROOTCATEGORY))))
        (jm_initPath_0 this)
        (jm_log_0 this)))
  this)

    
(defun RootStoreCategoryProperties.jinit_2__3 (this l_transformInfoInterface l_categoryPropertiesHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_pathData) (AbPathData.jm_getInstance_0))
    
    
    
    
    
    
  (let (l_categoryPath)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf l_categoryPath (JR.newString (jm_get_1 l_categoryPropertiesHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_NAME))))
        (setf (JR.lexicalField this 'f_abPath) (AbPath.jnew_2 l_categoryPath (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf (JR.lexicalField this 'f_category) (jm_getNameFromPath_1 (JR.lexicalField this 'f_pathData) l_categoryPath))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_category))
            (progn
            (setf (JR.lexicalField this 'f_isRealRoot) t)
            (setf (JR.lexicalField this 'f_category) (slot-value (CategoryData.jm_getInstance_0) 'f_ROOTCATEGORY))))
        (jm_initPath_0 this)
        (jm_log_0 this)))
  this)

    
(unless (fboundp 'jm_initPath_0) (cl-defgeneric jm_initPath_0 (this)))
(cl-defmethod jm_initPath_0 ((this RootStoreCategoryProperties))
  (let (l_transformInfoHttpStoreInterface l_storeFrontInterface l_postPath l_httpServletRequest)
    (cl-block jreturn
        (setf l_transformInfoHttpStoreInterface (JR.lexicalField this 'f_transformInfoInterface))
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_transformInfoHttpStoreInterface)))
        (setf l_postPath (JR.concat (jm_getCurrentHostNamePath_0 l_storeFrontInterface) (jm_getCategoryPath_0 l_storeFrontInterface)))
        (setf l_httpServletRequest (jm_getRequest_0 (jm_getPageContext_0 l_transformInfoHttpStoreInterface)))
        (setf (JR.lexicalField this 'f_webAppAbPath) (AbPath.jnew_2 (JR.concat (JR.str (jm_getContextPath_0 l_httpServletRequest)) l_postPath) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_setRootFilePath_1 this (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) l_postPath) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_isRealRoot_0) (cl-defgeneric jm_isRealRoot_0 (this)))
(cl-defmethod jm_isRealRoot_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_isRealRoot)))))

    
(unless (fboundp 'jm_isRoot_0) (cl-defgeneric jm_isRoot_0 (this)))
(cl-defmethod jm_isRoot_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getValue_0 this)))))

    
(unless (fboundp 'jm_setPath_1) (cl-defgeneric jm_setPath_1 (this p1)))
(cl-defmethod jm_setPath_1 ((this RootStoreCategoryProperties) l_path)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_abPath) l_path))))

    
(unless (fboundp 'jm_setRootFilePath_1) (cl-defgeneric jm_setRootFilePath_1 (this p1)))
(cl-defmethod jm_setRootFilePath_1 ((this RootStoreCategoryProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileAbPath) l_value))))

    
(unless (fboundp 'jm_getRootFilePath_0) (cl-defgeneric jm_getRootFilePath_0 (this)))
(cl-defmethod jm_getRootFilePath_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fileAbPath)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_category)))))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_webAppAbPath)))))

    
(unless (fboundp 'jm_getPath_1) (cl-defgeneric jm_getPath_1 (this p1)))
(cl-defmethod jm_getPath_1 ((this RootStoreCategoryProperties) l_categoryHierarchyInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_abPath)))))

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.concat (JR.str (jm_getValue_0 this)) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this RootStoreCategoryProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) l_value))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this RootStoreCategoryProperties))
  (let (l_categoryHashMap)
    (cl-block jreturn
        (setf l_categoryHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_categoryHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (jm_getValue_0 this))
        (cl-return-from jreturn l_categoryHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this RootStoreCategoryProperties))
  (let (l_categoryVector)
    (cl-block jreturn
        (setf l_categoryVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_categoryVector (jm_getValue_0 this))
        (cl-return-from jreturn l_categoryVector))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this RootStoreCategoryProperties) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this RootStoreCategoryProperties))
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "filePath = ") (jm_toString_0 (JR.lexicalField this 'f_fileAbPath))) (JR.unescape "\\npath = ")) (jm_toString_0 (JR.lexicalField this 'f_abPath))) (JR.unescape "\\ncategory = ")) (JR.lexicalField this 'f_category))) this "log()"))))))
(JR.inheritStatics "RootStoreCategoryProperties" "RootCategoryPropertiesInterface")
(JR.inheritStatics "RootStoreCategoryProperties" "CategoryPropertiesInterface")


(JR.classPackage "RootStoreCategoryProperties" "org.allbinary.business.category.properties.root.store")

