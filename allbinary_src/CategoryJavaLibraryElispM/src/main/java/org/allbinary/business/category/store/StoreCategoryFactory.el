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
;;;; package org.allbinary.business.category.store

(defclass StoreCategoryFactory (CategoryAbstractFactory)
  ((f_logUtil :initform nil)
   (f_transformInfoInterface :initform nil)))

(JR.registerInterfaces (quote StoreCategoryFactory) (quote (CategoryFactoryInterface )))

    
(defun StoreCategoryFactory.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'StoreCategoryFactory)))
    (StoreCategoryFactory.jinit_1 this l_transformInfoInterface)
    this))

(defun StoreCategoryFactory.jinit_1 (this l_transformInfoInterface)
  (JR.superInit "CategoryAbstractFactory" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_CATEGORY))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")))
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)))
  this)

    
(unless (fboundp 'jm_getRootInstance_0) (cl-defgeneric jm_getRootInstance_0 (this)))
(cl-defmethod jm_getRootInstance_0 ((this StoreCategoryFactory))
  (let (l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_1 (JR.lexicalField this 'f_transformInfoInterface)))
            (cl-return-from jreturn (Category.jnew_1 l_categoryPropertiesFactoryInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getRootInstance_1) (cl-defgeneric jm_getRootInstance_1 (this p1)))
(cl-defmethod jm_getRootInstance_1 ((this StoreCategoryFactory) l_categoryPath)
  (if (or (and l_categoryPath (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbPath) (not (JR.instanceOf l_categoryPath 'AbPath)))) (cl-call-next-method)
  (let (l_level l_categoryPropertiesFactoryInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_level (CategoryUtil.jm_getPathLevel_1 l_categoryPath))
            (setf l_categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_2 (JR.lexicalField this 'f_transformInfoInterface) l_categoryPath))
            (cl-return-from jreturn (Category.jnew_2 l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_getRootInstanceFromNode_1) (cl-defgeneric jm_getRootInstanceFromNode_1 (this p1)))
(cl-defmethod jm_getRootInstanceFromNode_1 ((this StoreCategoryFactory) l_node)
  (if (or (and l_node (with-no-warnings (cl-next-method-p)) (cl-find-class 'Node) (not (JR.instanceOf l_node 'Node)))) (cl-call-next-method)
  (let (l_categoryPropertiesFactoryInterface l_categoryPath l_level)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_categoryPropertiesFactoryInterface (RootStoreCategoryPropertiesFactory.jnew_2 (JR.lexicalField this 'f_transformInfoInterface) l_node))
            (setf l_categoryPath (AbPath.jnew_2 (CategoryUtil.jm_getNameFromNode_1 l_node) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (setf l_level (CategoryUtil.jm_getPathLevel_1 l_categoryPath))
            (cl-return-from jreturn (Category.jnew_2 l_categoryPropertiesFactoryInterface l_level))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(String, int)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught))))))))))
(JR.inheritStatics "StoreCategoryFactory" "CategoryAbstractFactory")
(JR.inheritStatics "StoreCategoryFactory" "CategoryFactoryInterface")


(JR.classPackage "StoreCategoryFactory" "org.allbinary.business.category.store")

