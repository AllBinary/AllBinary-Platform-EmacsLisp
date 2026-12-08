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

(defclass StoreThemeCategoryPathView (CategoryView)
  ())

(JR.registerInterfaces (quote StoreThemeCategoryPathView) (quote (DomNodeInterface )))

    
(defun StoreThemeCategoryPathView.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'StoreThemeCategoryPathView)))
    (StoreThemeCategoryPathView.jinit_1 this l_categoryInterface)
    this))

(defun StoreThemeCategoryPathView.jinit_1 (this l_categoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryView" 1 this l_categoryInterface) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreThemeCategoryPathView) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node l_storeThemeCategoryInterface l_themeArray l_size l_themeValidation l_domNodeInterface l_i)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote CategoryView) (function jm_toXmlNode_1) this l_document))
        (setf l_storeThemeCategoryInterface (jm_getCategoryInterface_0 this))
        (setf l_themeArray (jm_toArray_0 (jm_getThemes_0 l_storeThemeCategoryInterface)))
        (setf l_size (length l_themeArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_themeValidation (aref l_themeArray l_i))
            (setf l_domNodeInterface (ThemePropertiesView.jnew_1 l_themeValidation))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_domNodeInterface l_document)))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node)))))
(JR.inheritStatics "StoreThemeCategoryPathView" "CategoryView")
(JR.inheritStatics "StoreThemeCategoryPathView" "DomNodeInterface")


(JR.classPackage "StoreThemeCategoryPathView" "org.allbinary.business.category.store.theme")

