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
;;;; package org.allbinary.business.category.properties.root.store.theme

(defclass RootStoreThemeCategoryProperties (RootStoreCategoryProperties)
  ())

    
(defun RootStoreThemeCategoryProperties.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'RootStoreThemeCategoryProperties)))
    (RootStoreThemeCategoryProperties.jinit_1 this l_transformInfoInterface)
    this))

(defun RootStoreThemeCategoryProperties.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RootStoreCategoryProperties" 1 this l_transformInfoInterface) nil)))
  this)

    
(defun RootStoreThemeCategoryProperties.jnew_2 (l_transformInfoInterface l_abPath)
  (let ((this (make-instance 'RootStoreThemeCategoryProperties)))
    (RootStoreThemeCategoryProperties.jinit_2 this l_transformInfoInterface l_abPath)
    this))

(defun RootStoreThemeCategoryProperties.jinit_2 (this l_transformInfoInterface l_abPath)
  (JR.overload (list
    (list (function RootStoreThemeCategoryProperties.jinit_2__1) (list "?" "L:TransformInfoInterface" "L:AbPath"))
    (list (function RootStoreThemeCategoryProperties.jinit_2__2) (list "?" "L:TransformInfoInterface" "L:Node"))
    (list (function RootStoreThemeCategoryProperties.jinit_2__3) (list "?" "L:TransformInfoInterface" "L:HashMap"))) this l_transformInfoInterface l_abPath))

(defun RootStoreThemeCategoryProperties.jinit_2__1 (this l_transformInfoInterface l_abPath)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RootStoreCategoryProperties" 2 this l_transformInfoInterface l_abPath) nil)))
  this)

    
(defun RootStoreThemeCategoryProperties.jinit_2__2 (this l_transformInfoInterface l_node)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RootStoreCategoryProperties" 2 this l_transformInfoInterface l_node) nil)))
  this)

    
(defun RootStoreThemeCategoryProperties.jinit_2__3 (this l_transformInfoInterface l_categoryPropertiesHashMap)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RootStoreCategoryProperties" 2 this l_transformInfoInterface l_categoryPropertiesHashMap) nil)))
  this)

    
(unless (fboundp 'jm_initPath_0) (cl-defgeneric jm_initPath_0 (this)))
(cl-defmethod jm_initPath_0 ((this RootStoreThemeCategoryProperties))
  (let (l_transformInfoHttpStoreInterface l_storeFrontInterface l_stringBuffer l_abPath l_httpServletRequest)
    (cl-block jreturn
        (setf l_transformInfoHttpStoreInterface (JR.lexicalField this 'f_transformInfoInterface))
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_transformInfoHttpStoreInterface)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
        (jm_append_1 l_stringBuffer (jm_getName_0 l_storeFrontInterface))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_THEMEPATH))
        (setf l_abPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_httpServletRequest (jm_getRequest_0 (jm_getPageContext_0 l_transformInfoHttpStoreInterface)))
        (setf (JR.lexicalField this 'f_webAppAbPath) (AbPath.jnew_2 (JR.concat (JR.str (jm_getContextPath_0 l_httpServletRequest)) (jm_toString_0 l_abPath)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_setRootFilePath_1 this (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getMainPath_0) (jm_toString_0 l_abPath)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))
(JR.inheritStatics "RootStoreThemeCategoryProperties" "RootStoreCategoryProperties")


(JR.classPackage "RootStoreThemeCategoryProperties" "org.allbinary.business.category.properties.root.store.theme")

