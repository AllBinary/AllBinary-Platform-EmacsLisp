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

(defclass CategoryAbstractFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(JR.registerInterfaces (quote CategoryAbstractFactory) (quote (CategoryFactoryInterface )))

    
(defun CategoryAbstractFactory.jnew_0 ()
  (let ((this (make-instance 'CategoryAbstractFactory)))
    (CategoryAbstractFactory.jinit_0 this)
    this))

(defun CategoryAbstractFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getRootInstance_0) (cl-defgeneric jm_getRootInstance_0 (this)))
(cl-defmethod jm_getRootInstance_0 ((this CategoryAbstractFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRootInstance_1) (cl-defgeneric jm_getRootInstance_1 (this p1)))
(cl-defmethod jm_getRootInstance_1 ((this CategoryAbstractFactory) l_categoryAbPath)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getRootInstanceFromNode_1) (cl-defgeneric jm_getRootInstanceFromNode_1 (this p1)))
(cl-defmethod jm_getRootInstanceFromNode_1 ((this CategoryAbstractFactory) l_node)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(JR.defmethod jm_getInstance_1 ((this CategoryAbstractFactory) l_categoryName)
  (JR.overload (list
    (list (lambda ( l_categoryName) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstance(String)")))
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryName))
            (cl-return-from jreturn (Category.jnew_1 l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S"))
    (list (lambda ( l_node) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstance(Node)")))
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_node))
            (cl-return-from jreturn (Category.jnew_1 l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(Node, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:Node"))) l_categoryName))

    
(JR.defmethod jm_getInstance_3 ((this CategoryAbstractFactory) l_rootCategoryInterface l_parentCategoryInterface l_categoryName)
  (JR.overload (list
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_categoryName) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstance(CategoryInterface, CategoryInterface, String)")))
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryName))
            (cl-return-from jreturn (Category.jnew_3 l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface , String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "S"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_node) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstance(CategoryInterface, CategoryInterface, Node)")))
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_node))
            (cl-return-from jreturn (Category.jnew_3 l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "L:Node"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesHashMap) 
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "getInstance(CategoryInterface, CategoryInterface, HashMap)")))
            (setf l_categoryPropertiesFactoryInterface (CategoryPropertiesFactory.jnew_1 l_categoryPropertiesHashMap))
            (cl-return-from jreturn (Category.jnew_3 l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:CategoryInterface" "L:CategoryInterface" "L:HashMap"))) l_rootCategoryInterface l_parentCategoryInterface l_categoryName))

    
    
    (JR.inheritStatics "CategoryAbstractFactory" "CategoryFactoryInterface")


(JR.classPackage "CategoryAbstractFactory" "org.allbinary.business.category")

