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
;;;; package org.allbinary.business.category.properties

(defclass CategoryProperties (JObject)
  ((f_logUtil :initform nil)
   (f_category :initform nil)))

(JR.registerInterfaces (quote CategoryProperties) (quote (CategoryPropertiesInterface )))

(defvar CategoryProperties.jcell_MAXDEPTH :jnone)
(defun CategoryProperties.jstatic_MAXDEPTH ()
  (when (eq CategoryProperties.jcell_MAXDEPTH :jnone) (setq CategoryProperties.jcell_MAXDEPTH 0) (setq CategoryProperties.jcell_MAXDEPTH 100))
  CategoryProperties.jcell_MAXDEPTH)
(defun CategoryProperties.jset_MAXDEPTH (value) (setq CategoryProperties.jcell_MAXDEPTH value))
(gv-define-simple-setter CategoryProperties.jstatic_MAXDEPTH CategoryProperties.jset_MAXDEPTH)

    
(defun CategoryProperties.jnew_1 (l_name)
  (let ((this (make-instance 'CategoryProperties)))
    (CategoryProperties.jinit_1 this l_name)
    this))

(defun CategoryProperties.jinit_1 (this l_name)
  (JR.overload (list
    (list (function CategoryProperties.jinit_1__1) (list "?" "S"))
    (list (function CategoryProperties.jinit_1__2) (list "?" "L:Node"))
    (list (function CategoryProperties.jinit_1__3) (list "?" "L:HashMap"))) this l_name))

(defun CategoryProperties.jinit_1__1 (this l_name)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) l_name)))
  this)

    
(defun CategoryProperties.jinit_1__2 (this l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) (CategoryUtil.jm_getNameFromNode_1 l_node))))
  this)

    
(defun CategoryProperties.jinit_1__3 (this l_categoryPropertiesHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) (JR.newString (jm_get_1 l_categoryPropertiesHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_NAME))))))
  this)

    
(unless (fboundp 'jm_isRealRoot_0) (cl-defgeneric jm_isRealRoot_0 (this)))
(cl-defmethod jm_isRealRoot_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isRoot_0) (cl-defgeneric jm_isRoot_0 (this)))
(cl-defmethod jm_isRoot_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getValue_0 this)))))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_category)))))

    
(unless (fboundp 'jm_getPath_1) (cl-defgeneric jm_getPath_1 (this p1)))
(cl-defmethod jm_getPath_1 ((this CategoryProperties) l_categoryHierarchyInterface)
  (let (l_abPathData l_pathStringBuffer l_list l_nextParentCategoryInterface l_depthIndex l_size l_index)
    (cl-block jreturn
        (setf l_abPathData (AbPathData.jm_getInstance_0))
        (setf l_pathStringBuffer (StringMaker.jnew_0))
        (setf l_list (BasicArrayListD.jnew_0))
        (setf l_nextParentCategoryInterface (jm_getParent_0 l_categoryHierarchyInterface))
        (if (not (eq this (jm_getProperties_0 l_nextParentCategoryInterface)))
            (progn
            (setf l_depthIndex 0)
            (cl-block jbreak (while (not (null l_nextParentCategoryInterface))
                    (cl-block jcontinue
                (if (jm_isRealRoot_0 (jm_getProperties_0 l_nextParentCategoryInterface))
                    (progn
                    (cl-return-from jbreak)))
                (if (jm_isRoot_0 (jm_getProperties_0 l_nextParentCategoryInterface))
                    (progn
                    (jm_addAt_2 l_list 0 (JR.toString (jm_getPath_0 l_nextParentCategoryInterface))))
                    (progn
                    (jm_delete_2 l_pathStringBuffer 0 (jm_length_0 l_pathStringBuffer))
                    (jm_addAt_2 l_list 0 (jm_toString_0 (jm_append_1 (jm_append_1 l_pathStringBuffer (slot-value l_abPathData 'f_SEPARATOR)) (jm_getValue_0 (jm_getProperties_0 l_nextParentCategoryInterface)))))))
                (if (eq l_nextParentCategoryInterface (jm_getParent_0 (jm_getHierarchy_0 l_nextParentCategoryInterface)))
                    (progn
                    (cl-return-from jbreak)))
                (setf l_nextParentCategoryInterface (jm_getParent_0 (jm_getHierarchy_0 l_nextParentCategoryInterface)))
                (setf l_depthIndex (JR.i32 (+ l_depthIndex 1)))
                (if (> l_depthIndex (CategoryProperties.jstatic_MAXDEPTH))
                    (progn
                    (JR.throw (JR.newException "Exception" "Probably Major Error")))))))))
        (jm_delete_2 l_pathStringBuffer 0 (jm_length_0 l_pathStringBuffer))
        (jm_append_1 (jm_append_1 l_pathStringBuffer (slot-value l_abPathData 'f_SEPARATOR)) (jm_getValue_0 this))
        (setf l_size (jm_size_0 l_list))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 l_pathStringBuffer (jm_get_1 l_list l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_append_1 l_pathStringBuffer (slot-value l_abPathData 'f_SEPARATOR))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "path = " (jm_toString_0 l_pathStringBuffer)) this "getPath")))
        (cl-return-from jreturn (AbPath.jnew_2 (jm_toString_0 l_pathStringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat (JR.concat (JR.str (jm_getValue_0 this)) (slot-value (AbPathData.jm_getInstance_0) 'f_EXTENSION_SEP)) (slot-value (CategoryData.jm_getInstance_0) 'f_UNCRYPTED_EXTENSION))))))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "Not Root")))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this CategoryProperties) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_category) l_value))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this CategoryProperties))
  (let (l_returnBoolean)
    (cl-block jreturn
        (setf l_returnBoolean nil)
        (if (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_category) 1 (AbSqlData.jstatic_MAXSTRING))
            (progn
            (setf l_returnBoolean t)))
        (cl-return-from jreturn l_returnBoolean))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this CategoryProperties))
  (let (l_categoryHashMap)
    (cl-block jreturn
        (setf l_categoryHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_categoryHashMap (slot-value (CategoryData.jm_getInstance_0) 'f_NAME) (JR.lexicalField this 'f_category))
        (cl-return-from jreturn l_categoryHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this CategoryProperties))
  (let (l_categoryVector)
    (cl-block jreturn
        (setf l_categoryVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_categoryVector (JR.lexicalField this 'f_category))
        (cl-return-from jreturn l_categoryVector))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this CategoryProperties) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this CategoryProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "CategoryProperties" "CategoryPropertiesInterface")


(JR.classPackage "CategoryProperties" "org.allbinary.business.category.properties")

