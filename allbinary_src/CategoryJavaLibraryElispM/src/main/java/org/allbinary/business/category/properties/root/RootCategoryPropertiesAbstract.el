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
;;;; package org.allbinary.business.category.properties.root

(defclass RootCategoryPropertiesAbstract (JObject)
  ((f_category :initform nil)
   (f_fileName :initform nil)))

(JR.registerInterfaces (quote RootCategoryPropertiesAbstract) (quote (RootCategoryPropertiesInterface )))

    
(defun RootCategoryPropertiesAbstract.jnew_0 ()
  (let ((this (make-instance 'RootCategoryPropertiesAbstract)))
    (RootCategoryPropertiesAbstract.jinit_0 this)
    this))

(defun RootCategoryPropertiesAbstract.jinit_0 (this)
    (setf (slot-value this 'f_category) (slot-value (CategoryData.jm_getInstance_0) 'f_ROOTCATEGORY))
    (setf (slot-value this 'f_fileName) (JR.concat (JR.concat (JR.lexicalField this 'f_category) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getValue_0 this)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_category)))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this RootCategoryPropertiesAbstract) l_value)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Value Allowed")))))

    
(JR.defmethod jm_setRootFilePath_1 ((this RootCategoryPropertiesAbstract) l_value)
  (JR.overload (list
    (list (lambda ( l_value) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))) (list "L:AbPath"))
    (list (lambda ( l_value) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Value Allowed"))))) (list "S"))) l_value))

    
    
(unless (fboundp 'jm_getRootFilePath_0) (cl-defgeneric jm_getRootFilePath_0 (this)))
(cl-defmethod jm_getRootFilePath_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No Value Allowed")))))

    
(unless (fboundp 'jm_isRealRoot_0) (cl-defgeneric jm_isRealRoot_0 (this)))
(cl-defmethod jm_isRealRoot_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "No A Real Root")))))

    
(unless (fboundp 'jm_isRoot_0) (cl-defgeneric jm_isRoot_0 (this)))
(cl-defmethod jm_isRoot_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "Root but not implemented")))))

    
(unless (fboundp 'jm_getWebAppPath_1) (cl-defgeneric jm_getWebAppPath_1 (this p1)))
(cl-defmethod jm_getWebAppPath_1 ((this RootCategoryPropertiesAbstract) l_categoryHierarchyInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "Not Root")))))

    
(unless (fboundp 'jm_getPath_1) (cl-defgeneric jm_getPath_1 (this p1)))
(cl-defmethod jm_getPath_1 ((this RootCategoryPropertiesAbstract) l_categoryHierarchyInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jm_createAbPath_0)))))

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_fileName)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this RootCategoryPropertiesAbstract))
  (let (l_categoryHashMap)
    (cl-block jreturn
        (setf l_categoryHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_categoryHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_category))
        (cl-return-from jreturn l_categoryHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this RootCategoryPropertiesAbstract))
  (let (l_categoryVector)
    (cl-block jreturn
        (setf l_categoryVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_categoryVector (JR.lexicalField this 'f_category))
        (cl-return-from jreturn l_categoryVector))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this RootCategoryPropertiesAbstract) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this RootCategoryPropertiesAbstract))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "RootCategoryPropertiesAbstract" "RootCategoryPropertiesInterface")


(JR.classPackage "RootCategoryPropertiesAbstract" "org.allbinary.business.category.properties.root")

