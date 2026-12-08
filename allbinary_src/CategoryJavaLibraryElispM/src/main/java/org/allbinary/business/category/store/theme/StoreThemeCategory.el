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
;;;; package org.allbinary.business.category.store.theme

(defclass StoreThemeCategory (Category)
  ((f_transformInfoInterface :initform nil)
   (f_themeVector :initform nil)))

(JR.registerInterfaces (quote StoreThemeCategory) (quote (StoreThemeCategoryInterface )))

    
(defun StoreThemeCategory.jnew_3 (l_transformInfoInterface l_categoryPropertiesFactoryInterface l_level)
  (let ((this (make-instance 'StoreThemeCategory)))
    (StoreThemeCategory.jinit_3 this l_transformInfoInterface l_categoryPropertiesFactoryInterface l_level)
    this))

(defun StoreThemeCategory.jinit_3 (this l_transformInfoInterface l_categoryPropertiesFactoryInterface l_level)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Category" 2 this l_categoryPropertiesFactoryInterface l_level)
    
     nil)
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_themeVector) (BasicArrayListD.jnew_0))))
  this)

    
(defun StoreThemeCategory.jnew_4 (l_transformInfoInterface l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (let ((this (make-instance 'StoreThemeCategory)))
    (StoreThemeCategory.jinit_4 this l_transformInfoInterface l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    this))

(defun StoreThemeCategory.jinit_4 (this l_transformInfoInterface l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (JR.overload (list
    (list (function StoreThemeCategory.jinit_4__1) (list "?" "L:TransformInfoInterface" "L:CategoryInterface" "L:CategoryInterface" "L:CategoryPropertiesFactoryInterface"))
    (list (function StoreThemeCategory.jinit_4__2) (list "?" "L:TransformInfoInterface" "L:Node" "L:CategoryPropertiesFactoryInterface" "I"))) this l_transformInfoInterface l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))

(defun StoreThemeCategory.jinit_4__1 (this l_transformInfoInterface l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Category" 3 this l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    
     nil)
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_themeVector) (BasicArrayListD.jnew_0))))
  this)

    
(defun StoreThemeCategory.jinit_4__2 (this l_transformInfoInterface l_node l_categoryPropertiesFactoryInterface l_level)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Category" 2 this l_categoryPropertiesFactoryInterface l_level)
    
     nil)
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_themeVector) (BasicArrayListD.jnew_0))
        (jm_addThemes_1 this l_node)))
  this)

    
(defun StoreThemeCategory.jnew_5 (l_transformInfoInterface l_node l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (let ((this (make-instance 'StoreThemeCategory)))
    (StoreThemeCategory.jinit_5 this l_transformInfoInterface l_node l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    this))

(defun StoreThemeCategory.jinit_5 (this l_transformInfoInterface l_node l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Category" 3 this l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    
     nil)
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)
        (setf (JR.lexicalField this 'f_themeVector) (BasicArrayListD.jnew_0))
        (jm_addThemes_1 this l_node)))
  this)

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this StoreThemeCategory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_transformInfoInterface)))))

    
(unless (fboundp 'jm_addThemes_1) (cl-defgeneric jm_addThemes_1 (this p1)))
(cl-defmethod jm_addThemes_1 ((this StoreThemeCategory) l_node)
  (let (l_themesNode l_nodeList l_themeNode l_index)
    (cl-block jreturn
        (setf l_themesNode (DomSearchHelper.jm_getNode_2 (slot-value (ThemesData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_node)))
        (setf l_nodeList (jm_getChildNodes_0 l_themesNode))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (jm_getLength_0 l_nodeList))
                (cl-block jcontinue
            (setf l_themeNode (jm_item_1 l_nodeList l_index))
            (if (= (jm_compareTo_1 (jm_getNodeName_0 l_themeNode) (slot-value (ThemeData.jm_getInstance_0) 'f_NAME)) 0)
                (progn
                (jm_add_1 (JR.lexicalField this 'f_themeVector) (ThemeValidation.jnew_2 this l_themeNode)))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_addTheme_1) (cl-defgeneric jm_addTheme_1 (this p1)))
(cl-defmethod jm_addTheme_1 ((this StoreThemeCategory) l_themeValidation)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_themeVector) l_themeValidation))))

    
(unless (fboundp 'jm_getThemes_0) (cl-defgeneric jm_getThemes_0 (this)))
(cl-defmethod jm_getThemes_0 ((this StoreThemeCategory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_themeVector)))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this StoreThemeCategory))
  (let ()
    (cl-block jreturn
        (if (not (jm_booleanValue_0 (JR.superCall (quote Category) (function jm_isValid_0) this)))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreThemeCategory))
  (let (l_categoryHashMap)
    (cl-block jreturn
        (setf l_categoryHashMap (JR.superCall (quote Category) (function jm_toHashMap_0) this))
        (jm_put_2 l_categoryHashMap (slot-value (ThemesData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_themeVector))
        (cl-return-from jreturn l_categoryHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreThemeCategory))
  (let (l_categoryVector)
    (cl-block jreturn
        (setf l_categoryVector (JR.superCall (quote Category) (function jm_toVector_0) this))
        (cl-return-from jreturn l_categoryVector))))
(JR.inheritStatics "StoreThemeCategory" "Category")
(JR.inheritStatics "StoreThemeCategory" "StoreThemeCategoryInterface")


(JR.classPackage "StoreThemeCategory" "org.allbinary.business.category.store.theme")

