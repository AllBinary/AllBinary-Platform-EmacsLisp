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

(defclass StoreThemeCategoryView (CategoryView)
  ())

(JR.registerInterfaces (quote StoreThemeCategoryView) (quote (DomNodeInterface )))

    
(defun StoreThemeCategoryView.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'StoreThemeCategoryView)))
    (StoreThemeCategoryView.jinit_1 this l_categoryInterface)
    this))

(defun StoreThemeCategoryView.jinit_1 (this l_categoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CategoryView" 1 this l_categoryInterface) nil)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreThemeCategoryView) l_document)
  (if (or (and l_document (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_document 'Document)))) (cl-call-next-method)
  (let (l_node l_storeThemeCategoryInterface l_themeValidationArray l_size l_themeValidation l_index)
    (cl-block jreturn
        (setf l_node (JR.superCall (quote CategoryView) (function jm_toXmlNode_1) this l_document))
        (setf l_storeThemeCategoryInterface (jm_getCategoryInterface_0 this))
        (setf l_themeValidationArray (jm_toArray_0 (jm_getThemes_0 l_storeThemeCategoryInterface)))
        (Arrays.jm_sort_2 l_themeValidationArray (ThemeComparator.jnew_0))
        (setf l_size (length l_themeValidationArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_themeValidation (aref l_themeValidationArray l_index))
            (jm_appendChild_1 l_node (jm_toXmlNode_1 l_themeValidation l_document)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_node)))))
(JR.inheritStatics "StoreThemeCategoryView" "CategoryView")
(JR.inheritStatics "StoreThemeCategoryView" "DomNodeInterface")


(JR.classPackage "StoreThemeCategoryView" "org.allbinary.business.category.store.theme")

