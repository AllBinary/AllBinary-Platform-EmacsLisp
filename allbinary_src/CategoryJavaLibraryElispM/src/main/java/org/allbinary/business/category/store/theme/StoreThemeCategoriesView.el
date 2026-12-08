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

(defclass StoreThemeCategoriesView (JObject)
  ((f_categoryInterface :initform nil)))

(JR.registerInterfaces (quote StoreThemeCategoriesView) (quote (DomNodeInterface )))

    
(defun StoreThemeCategoriesView.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'StoreThemeCategoriesView)))
    (StoreThemeCategoriesView.jinit_1 this l_categoryInterface)
    this))

(defun StoreThemeCategoriesView.jinit_1 (this l_categoryInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryInterface) l_categoryInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreThemeCategoriesView) l_document)
  (let (l_node l_childArray l_size l_childCategoryInterface l_childCategoryNode l_i)
    (cl-block jreturn
        (setf l_node (jm_toXmlNode_1 (StoreThemeCategoryView.jnew_1 (JR.lexicalField this 'f_categoryInterface)) l_document))
        (setf l_childArray (jm_toArray_0 (jm_getChildNodes_0 (JR.lexicalField this 'f_categoryInterface))))
        (setf l_size (length l_childArray))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_childCategoryInterface (aref l_childArray l_i))
            (setf l_childCategoryNode (jm_toXmlNode_1 (StoreThemeCategoriesView.jnew_1 l_childCategoryInterface) l_document))
            (jm_appendChild_1 l_node l_childCategoryNode))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "StoreThemeCategoriesView" "DomNodeInterface")


(JR.classPackage "StoreThemeCategoriesView" "org.allbinary.business.category.store.theme")

