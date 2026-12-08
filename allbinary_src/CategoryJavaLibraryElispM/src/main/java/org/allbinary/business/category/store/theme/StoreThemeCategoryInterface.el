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

(defclass StoreThemeCategoryInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreThemeCategoryInterface) (quote (CategoryInterface TableMappingInterface ValidationInterface CompositeTransformInfoInterface )))

(defun StoreThemeCategoryInterface.jnew_0 ()
  (let ((this (make-instance 'StoreThemeCategoryInterface)))
    (StoreThemeCategoryInterface.jinit_0 this)
    this))

(defun StoreThemeCategoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_addTheme_1) (cl-defgeneric jm_addTheme_1 (this p1)))
(cl-defmethod jm_addTheme_1 ((this StoreThemeCategoryInterface) l_themeValidation)
  (JR.throw (JR.newException "AbstractMethodError" "addTheme")))

    
(unless (fboundp 'jm_getThemes_0) (cl-defgeneric jm_getThemes_0 (this)))
(cl-defmethod jm_getThemes_0 ((this StoreThemeCategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getThemes")))
(JR.inheritStatics "StoreThemeCategoryInterface" "CategoryInterface")
(JR.inheritStatics "StoreThemeCategoryInterface" "TableMappingInterface")
(JR.inheritStatics "StoreThemeCategoryInterface" "ValidationInterface")
(JR.inheritStatics "StoreThemeCategoryInterface" "CompositeTransformInfoInterface")


(JR.classPackage "StoreThemeCategoryInterface" "org.allbinary.business.category.store.theme")

