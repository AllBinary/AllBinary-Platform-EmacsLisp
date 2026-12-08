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

(defclass StoreThemeCategoryFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_transformInfoInterface :initform nil)))

(JR.registerInterfaces (quote StoreThemeCategoryFactory) (quote (CategoryFactoryInterface )))

    
(defun StoreThemeCategoryFactory.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'StoreThemeCategoryFactory)))
    (StoreThemeCategoryFactory.jinit_1 this l_transformInfoInterface)
    this))

(defun StoreThemeCategoryFactory.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")))
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)))
  this)

    
(unless (fboundp 'jm_getRootInstance_0) (cl-defgeneric jm_getRootInstance_0 (this)))
(cl-defmethod jm_getRootInstance_0 ((this StoreThemeCategoryFactory))
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_1 (JR.lexicalField this 'f_transformInfoInterface)))
            (cl-return-from jreturn (StoreThemeCategory.jnew_3 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPropertiesFactoryInterface 0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getRootInstance()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRootInstance_1) (cl-defgeneric jm_getRootInstance_1 (this p1)))
(cl-defmethod jm_getRootInstance_1 ((this StoreThemeCategoryFactory) l_categoryAbPath)
  (let (l_level l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_level (CategoryUtil.jm_getPathLevel_1 l_categoryAbPath))
            (setf l_categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_2 (JR.lexicalField this 'f_transformInfoInterface) l_categoryAbPath))
            (cl-return-from jreturn (StoreThemeCategory.jnew_3 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getRootInstance(String)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRootInstanceFromNode_1) (cl-defgeneric jm_getRootInstanceFromNode_1 (this p1)))
(cl-defmethod jm_getRootInstanceFromNode_1 ((this StoreThemeCategoryFactory) l_node)
  (let (l_categoryPropertiesFactoryInterface l_categoryPath l_level)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.jnew_2 (JR.lexicalField this 'f_transformInfoInterface) l_node))
            (setf l_categoryPath (AbPath.jnew_2 (CategoryUtil.jm_getNameFromNode_1 l_node) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (setf l_level (CategoryUtil.jm_getPathLevel_1 l_categoryPath))
            (cl-return-from jreturn (StoreThemeCategory.jnew_4 (JR.lexicalField this 'f_transformInfoInterface) l_node l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getRootInstance(node)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(JR.defmethod jm_getInstance_2 ((this StoreThemeCategoryFactory) l_categoryPath l_level)
  (JR.overload (list
    (list (lambda ( l_categoryPath l_level) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryPath))
            (cl-return-from jreturn (StoreThemeCategory.jnew_3 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S" "I"))
    (list (lambda ( l_node l_level) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_node))
            (cl-return-from jreturn (StoreThemeCategory.jnew_3 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(Node, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:Node" "I"))
    (list (lambda ( l_categoryPropertiesHashMap l_level) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryPropertiesHashMap))
            (cl-return-from jreturn (StoreThemeCategory.jnew_3 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(HashMap)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:HashMap" "I"))) l_categoryPath l_level))

    
(JR.defmethod jm_getInstance_3 ((this StoreThemeCategoryFactory) l_rootCategoryInterface l_parentCategoryInterface l_categoryPath)
  (JR.overload (list
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_categoryPath) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryPath))
            (cl-return-from jreturn (StoreThemeCategory.jnew_4 (JR.lexicalField this 'f_transformInfoInterface) l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface , String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "S"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_node) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_node))
            (cl-return-from jreturn (StoreThemeCategory.jnew_4 (JR.lexicalField this 'f_transformInfoInterface) l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "L:Node"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesHashMap) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryPropertiesHashMap))
            (cl-return-from jreturn (StoreThemeCategory.jnew_4 (JR.lexicalField this 'f_transformInfoInterface) l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "L:HashMap"))) l_rootCategoryInterface l_parentCategoryInterface l_categoryPath))

    
    
    
    (JR.inheritStatics "StoreThemeCategoryFactory" "CategoryFactoryInterface")


(JR.classPackage "StoreThemeCategoryFactory" "org.allbinary.business.category.store.theme")

