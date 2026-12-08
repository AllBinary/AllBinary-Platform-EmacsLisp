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
;;;; package org.allbinary.business.category.hierarchy

(defclass CategoryHierarchy (JObject)
  ((f_rootCategoryInterface :initform nil)
   (f_parentCategoryInterface :initform nil)
   (f_level :initform 0)))

(JR.registerInterfaces (quote CategoryHierarchy) (quote (CategoryHierarchyInterface )))

    
(defun CategoryHierarchy.jnew_2 (l_rootCategoryInterface l_parentCategoryInterface)
  (let ((this (make-instance 'CategoryHierarchy)))
    (CategoryHierarchy.jinit_2 this l_rootCategoryInterface l_parentCategoryInterface)
    this))

(defun CategoryHierarchy.jinit_2 (this l_rootCategoryInterface l_parentCategoryInterface)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) 0)
        (jm_setRoot_1 this l_rootCategoryInterface)
        (jm_setParent_1 this l_parentCategoryInterface)))
  this)

    
(defun CategoryHierarchy.jnew_3 (l_rootCategoryInterface l_parentCategoryInterface l_level)
  (let ((this (make-instance 'CategoryHierarchy)))
    (CategoryHierarchy.jinit_3 this l_rootCategoryInterface l_parentCategoryInterface l_level)
    this))

(defun CategoryHierarchy.jinit_3 (this l_rootCategoryInterface l_parentCategoryInterface l_level)
  (JR.overload (list
    (list (function CategoryHierarchy.jinit_3__1) (list "?" "L:CategoryInterface" "L:CategoryInterface" "I"))
    (list (function CategoryHierarchy.jinit_3__2) (list "?" "L:CategoryInterface" "L:CategoryInterface" "L:HashMap"))) this l_rootCategoryInterface l_parentCategoryInterface l_level))

(defun CategoryHierarchy.jinit_3__1 (this l_rootCategoryInterface l_parentCategoryInterface l_level)
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level)
        (jm_setRoot_1 this l_rootCategoryInterface)
        (jm_setParent_1 this l_parentCategoryInterface)))
  this)

    
(defun CategoryHierarchy.jinit_3__2 (this l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesHashMap)
    
    
    
  (let (l_levelString)
    (cl-block jreturn
        (setf l_levelString (jm_getNonNull_1 (StringUtil.jm_getInstance_0) (jm_get_1 l_categoryPropertiesHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_LEVEL))))
        (setf (JR.lexicalField this 'f_level) (jm_intValue_0 l_levelString))
        (jm_setRoot_1 this l_rootCategoryInterface)
        (jm_setParent_1 this l_parentCategoryInterface)))
  this)

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this CategoryHierarchy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_level)))))

    
(unless (fboundp 'jm_getLevelString_0) (cl-defgeneric jm_getLevelString_0 (this)))
(cl-defmethod jm_getLevelString_0 ((this CategoryHierarchy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.str (JR.lexicalField this 'f_level))))))

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this CategoryHierarchy) l_level)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_level) l_level))))

    
(unless (fboundp 'jm_setParent_1) (cl-defgeneric jm_setParent_1 (this p1)))
(cl-defmethod jm_setParent_1 ((this CategoryHierarchy) l_categoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_parentCategoryInterface) l_categoryInterface))))

    
(unless (fboundp 'jm_setRoot_1) (cl-defgeneric jm_setRoot_1 (this p1)))
(cl-defmethod jm_setRoot_1 ((this CategoryHierarchy) l_categoryInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rootCategoryInterface) l_categoryInterface))))

    
(unless (fboundp 'jm_getRoot_0) (cl-defgeneric jm_getRoot_0 (this)))
(cl-defmethod jm_getRoot_0 ((this CategoryHierarchy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rootCategoryInterface)))))

    
(unless (fboundp 'jm_getParent_0) (cl-defgeneric jm_getParent_0 (this)))
(cl-defmethod jm_getParent_0 ((this CategoryHierarchy))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_parentCategoryInterface)))))
(JR.inheritStatics "CategoryHierarchy" "CategoryHierarchyInterface")


(JR.classPackage "CategoryHierarchy" "org.allbinary.business.category.hierarchy")

