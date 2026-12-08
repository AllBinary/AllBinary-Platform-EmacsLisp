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
;;;; package org.allbinary.business.category

(defclass Category (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_categoryHierarchyInterface :initform nil)
   (f_categoryPropertiesInterface :initform nil)
   (f_childCategoryVector :initform nil)
   (f_typeVector :initform nil)
   (f_PROPERTIES :initform nil)
   (f_CATEGORY :initform nil)))

(JR.registerInterfaces (quote Category) (quote (CategoryInterface )))

(defvar Category.jcell_NOT_ROOT :jnone)
(defun Category.jstatic_NOT_ROOT ()
  (when (eq Category.jcell_NOT_ROOT :jnone) (setq Category.jcell_NOT_ROOT nil) (setq Category.jcell_NOT_ROOT "This is not the root so it has no file path."))
  Category.jcell_NOT_ROOT)
(defun Category.jset_NOT_ROOT (value) (setq Category.jcell_NOT_ROOT value))
(gv-define-simple-setter Category.jstatic_NOT_ROOT Category.jset_NOT_ROOT)

    
(defun Category.jnew_1 (l_categoryPropertiesFactoryInterface)
  (let ((this (make-instance 'Category)))
    (Category.jinit_1 this l_categoryPropertiesFactoryInterface)
    this))

(defun Category.jinit_1 (this l_categoryPropertiesFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_childCategoryVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_typeVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_PROPERTIES) 1)
    (setf (slot-value this 'f_CATEGORY) 0)
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this "Category(CategoryPropertiesFactoryInterface)")))
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (jm_getInstance_0 l_categoryPropertiesFactoryInterface))
        (setf (JR.lexicalField this 'f_categoryHierarchyInterface) (CategoryHierarchy.jnew_2 this this))
        (jm_log_0 this)))
  this)

    
(defun Category.jnew_2 (l_categoryPropertiesFactoryInterface l_level)
  (let ((this (make-instance 'Category)))
    (Category.jinit_2 this l_categoryPropertiesFactoryInterface l_level)
    this))

(defun Category.jinit_2 (this l_categoryPropertiesFactoryInterface l_level)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_childCategoryVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_typeVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_PROPERTIES) 1)
    (setf (slot-value this 'f_CATEGORY) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (jm_getInstance_0 l_categoryPropertiesFactoryInterface))
        (setf (JR.lexicalField this 'f_categoryHierarchyInterface) (CategoryHierarchy.jnew_3 this this l_level))
        (jm_log_0 this)))
  this)

    
(defun Category.jnew_3 (l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
  (let ((this (make-instance 'Category)))
    (Category.jinit_3 this l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    this))

(defun Category.jinit_3 (this l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_childCategoryVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_typeVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_PROPERTIES) 1)
    (setf (slot-value this 'f_CATEGORY) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (jm_getInstance_0 l_categoryPropertiesFactoryInterface))
        (setf (JR.lexicalField this 'f_categoryHierarchyInterface) (CategoryHierarchy.jnew_2 l_rootCategoryInterface l_parentCategoryInterface))
        (jm_log_0 this)))
  this)

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getKey_0 (JR.lexicalField this 'f_categoryPropertiesInterface))))))

    
(unless (fboundp 'jm_getRootFilePath_0) (cl-defgeneric jm_getRootFilePath_0 (this)))
(cl-defmethod jm_getRootFilePath_0 ((this Category))
  (let (l_rootAbPath l_categoryInterface l_rootCategoryPropertiesInterface)
    (cl-block jreturn
        (setf l_rootAbPath (AbPath.jnew_2 (Category.jstatic_NOT_ROOT) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_categoryInterface (jm_getRoot_0 (JR.lexicalField this 'f_categoryHierarchyInterface)))
        (if (jm_isRoot_0 (jm_getProperties_0 l_categoryInterface))
            (progn
            (setf l_rootCategoryPropertiesInterface (jm_getProperties_0 l_categoryInterface))
            (setf l_rootAbPath (jm_getRootFilePath_0 l_rootCategoryPropertiesInterface))))
        (cl-return-from jreturn l_rootAbPath))))

    
(unless (fboundp 'jm_getFilePath_0) (cl-defgeneric jm_getFilePath_0 (this)))
(cl-defmethod jm_getFilePath_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (JR.concat (jm_toString_0 (jm_getRootFilePath_0 this)) (JR.toString (jm_getPath_1 (jm_getProperties_0 this) (jm_getHierarchy_0 this)))) (jm_getFileName_0 (jm_getProperties_0 this)))))))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this Category))
  (let (l_categoryInterface)
    (cl-block jreturn
        (setf l_categoryInterface (jm_getRoot_0 (JR.lexicalField this 'f_categoryHierarchyInterface)))
        (cl-return-from jreturn (jm_getWebAppPath_0 (jm_getProperties_0 l_categoryInterface))))))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPath_1 (JR.lexicalField this 'f_categoryPropertiesInterface) (JR.lexicalField this 'f_categoryHierarchyInterface))))))

    
(unless (fboundp 'jm_addChildProperty_1) (cl-defgeneric jm_addChildProperty_1 (this p1)))
(cl-defmethod jm_addChildProperty_1 ((this Category) l_categoryPropertiesInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_typeVector) (JR.lexicalField this 'f_PROPERTIES))
        (cl-return-from jreturn (jm_add_1 (JR.lexicalField this 'f_childCategoryVector) l_categoryPropertiesInterface)))))

    
(unless (fboundp 'jm_addChild_1) (cl-defgeneric jm_addChild_1 (this p1)))
(cl-defmethod jm_addChild_1 ((this Category) l_categoryInterface)
  (let (l_childCategoryHierarchyInterface)
    (cl-block jreturn
        (jm_removeDuplicateChild_1 this l_categoryInterface)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "adding" this "addChild")))
        (setf l_childCategoryHierarchyInterface (jm_getHierarchy_0 l_categoryInterface))
        (jm_setParent_1 l_childCategoryHierarchyInterface this)
        (jm_setRoot_1 l_childCategoryHierarchyInterface (jm_getRoot_0 (jm_getHierarchy_0 this)))
        (jm_setHierarchy_1 l_categoryInterface l_childCategoryHierarchyInterface)
        (jm_add_1 (JR.lexicalField this 'f_typeVector) (JR.lexicalField this 'f_CATEGORY))
        (cl-return-from jreturn (jm_add_1 (JR.lexicalField this 'f_childCategoryVector) l_categoryInterface)))))

    
(unless (fboundp 'jm_getChildNodes_0) (cl-defgeneric jm_getChildNodes_0 (this)))
(cl-defmethod jm_getChildNodes_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_childCategoryVector)))))

    
(unless (fboundp 'jm_removeChild_1) (cl-defgeneric jm_removeChild_1 (this p1)))
(cl-defmethod jm_removeChild_1 ((this Category) l_categoryInterface)
  (let (l_removalVector l_bool_return l_size l_anyType l_currentCategoryInterface l_index)
    (cl-block jreturn
        (setf l_removalVector (BasicArrayListD.jnew_0))
        (setf l_bool_return nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_childCategoryVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (eq (JR.lexicalField this 'f_CATEGORY) (jm_get_1 (JR.lexicalField this 'f_typeVector) l_index))
                (progn
                (setf l_anyType (jm_get_1 (JR.lexicalField this 'f_childCategoryVector) l_index))
                (setf l_currentCategoryInterface l_anyType)
                (if (= (jm_compareTo_1 (jm_getValue_0 (jm_getProperties_0 l_currentCategoryInterface)) (jm_getValue_0 (jm_getProperties_0 l_categoryInterface))) 0)
                    (progn
                    (jm_add_1 l_removalVector l_currentCategoryInterface)
                    (setf l_bool_return t))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_removal_1 this l_removalVector)
        (cl-return-from jreturn l_bool_return))))

    
(unless (fboundp 'jm_removal_1) (cl-defgeneric jm_removal_1 (this p1)))
(cl-defmethod jm_removal_1 ((this Category) l_removalVector)
  (let (l_removalSize l_anyType l_objectIndex l_index)
    (cl-block jreturn
        (setf l_removalSize (jm_size_0 l_removalVector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_removalSize)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 l_removalVector l_index))
            (setf l_objectIndex (jm_indexOf_1 (JR.lexicalField this 'f_childCategoryVector) l_anyType))
            (jm_remove_1 (JR.lexicalField this 'f_typeVector) l_objectIndex)
            (jm_remove_1 (JR.lexicalField this 'f_childCategoryVector) l_objectIndex))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_removeDuplicateChild_1) (cl-defgeneric jm_removeDuplicateChild_1 (this p1)))
(cl-defmethod jm_removeDuplicateChild_1 ((this Category) l_categoryInterface)
  (let (l_removalVector l_bool_return l_size l_anyType l_existingCategoryInterface l_categoryPropertiesInterface l_index)
    (cl-block jreturn
        (setf l_removalVector (BasicArrayListD.jnew_0))
        (setf l_bool_return nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_childCategoryVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 (JR.lexicalField this 'f_childCategoryVector) l_index))
            (if (eq (JR.lexicalField this 'f_PROPERTIES) (jm_get_1 (JR.lexicalField this 'f_typeVector) l_index))
                (progn
                (setf l_categoryPropertiesInterface l_anyType)
                (if (= (jm_compareTo_1 (jm_getValue_0 (jm_getProperties_0 l_categoryInterface)) (jm_getValue_0 l_categoryPropertiesInterface)) 0)
                    (progn
                    (jm_add_1 l_removalVector l_categoryPropertiesInterface)
                    (setf l_bool_return t)
                    (cl-return-from jbreak))))
                (if (eq (JR.lexicalField this 'f_CATEGORY) (jm_get_1 (JR.lexicalField this 'f_typeVector) l_index))
                (progn
                (setf l_existingCategoryInterface l_anyType)
                (setf l_categoryPropertiesInterface (jm_getProperties_0 l_existingCategoryInterface))
                (if (= (jm_compareTo_1 (jm_getValue_0 (jm_getProperties_0 l_categoryInterface)) (jm_getValue_0 l_categoryPropertiesInterface)) 0)
                    (progn
                    (jm_add_1 l_removalVector l_existingCategoryInterface)
                    (setf l_bool_return t)
                    (cl-return-from jbreak)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_removal_1 this l_removalVector)
        (cl-return-from jreturn l_bool_return))))

    
(unless (fboundp 'jm_isLeaf_0) (cl-defgeneric jm_isLeaf_0 (this)))
(cl-defmethod jm_isLeaf_0 ((this Category))
  (let ()
    (cl-block jreturn
        (if (null (JR.lexicalField this 'f_childCategoryVector))
            (progn
            (JR.throw (JR.newException "Exception" "Category Error"))))
        (if (= (jm_size_0 (JR.lexicalField this 'f_childCategoryVector)) 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getProperties_0) (cl-defgeneric jm_getProperties_0 (this)))
(cl-defmethod jm_getProperties_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_categoryPropertiesInterface)))))

    
(unless (fboundp 'jm_setProperties_1) (cl-defgeneric jm_setProperties_1 (this p1)))
(cl-defmethod jm_setProperties_1 ((this Category) l_categoryPropertiesInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) l_categoryPropertiesInterface))))

    
(unless (fboundp 'jm_getHierarchy_0) (cl-defgeneric jm_getHierarchy_0 (this)))
(cl-defmethod jm_getHierarchy_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_categoryHierarchyInterface)))))

    
(unless (fboundp 'jm_setHierarchy_1) (cl-defgeneric jm_setHierarchy_1 (this p1)))
(cl-defmethod jm_setHierarchy_1 ((this Category) l_categoryHierarchyInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryHierarchyInterface) l_categoryHierarchyInterface))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this Category))
  (let (l_size l_anyType l_categoryInterface l_categoryPropertiesInterface l_index)
    (cl-block jreturn
        (if (not (jm_booleanValue_0 (jm_isValid_0 (JR.lexicalField this 'f_categoryPropertiesInterface))))
            (progn
            (cl-return-from jreturn nil)))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_childCategoryVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_anyType (jm_get_1 (JR.lexicalField this 'f_childCategoryVector) l_index))
            (if (eq (JR.lexicalField this 'f_PROPERTIES) (jm_get_1 (JR.lexicalField this 'f_typeVector) l_index))
                (progn
                (setf l_categoryPropertiesInterface l_anyType)
                (if (not (jm_booleanValue_0 (jm_isValid_0 l_categoryPropertiesInterface)))
                    (progn
                    (cl-return-from jreturn nil))))
                (if (eq (JR.lexicalField this 'f_CATEGORY) (jm_get_1 (JR.lexicalField this 'f_typeVector) l_index))
                (progn
                (setf l_categoryInterface l_anyType)
                (if (not (jm_booleanValue_0 (jm_isValid_0 l_categoryInterface)))
                    (progn
                    (cl-return-from jreturn nil)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this Category) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this Category))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this Category))
  (let (l_categoryHashMap)
    (cl-block jreturn
        (setf l_categoryHashMap (jm_toHashMap_0 (JR.lexicalField this 'f_categoryPropertiesInterface)))
        (cl-return-from jreturn l_categoryHashMap))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this Category))
  (let (l_categoryVector)
    (cl-block jreturn
        (setf l_categoryVector (jm_toVector_0 (JR.lexicalField this 'f_categoryPropertiesInterface)))
        (jm_add_1 l_categoryVector (JR.lexicalField this 'f_childCategoryVector))
        (cl-return-from jreturn l_categoryVector))))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this Category))
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Category Name: ")
            (jm_append_1 l_stringBuffer (jm_getValue_0 (JR.lexicalField this 'f_categoryPropertiesInterface)))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nPath = "))
            (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getPath_0 this)))
            (jm_append_1 l_stringBuffer (JR.unescape "\\nFile Path: "))
            (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getFilePath_0 this)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "log()"))))))
(JR.inheritStatics "Category" "CategoryInterface")


(JR.classPackage "Category" "org.allbinary.business.category")

