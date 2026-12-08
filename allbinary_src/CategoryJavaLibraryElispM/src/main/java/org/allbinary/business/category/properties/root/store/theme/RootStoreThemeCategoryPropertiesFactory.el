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
;;;; package org.allbinary.business.category.properties.root.store.theme

(defclass RootStoreThemeCategoryPropertiesFactory (JObject)
  ((f_logUtil :initform nil)
   (f_categoryPropertiesInterface :initform nil)))

(JR.registerInterfaces (quote RootStoreThemeCategoryPropertiesFactory) (quote (CategoryPropertiesFactoryInterface )))

    
(defun RootStoreThemeCategoryPropertiesFactory.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'RootStoreThemeCategoryPropertiesFactory)))
    (RootStoreThemeCategoryPropertiesFactory.jinit_1 this l_transformInfoInterface)
    this))

(defun RootStoreThemeCategoryPropertiesFactory.jinit_1 (this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (RootStoreThemeCategoryProperties.jnew_1 l_transformInfoInterface))))
  this)

    
(defun RootStoreThemeCategoryPropertiesFactory.jnew_2 (l_transformInfoInterface l_abPath)
  (let ((this (make-instance 'RootStoreThemeCategoryPropertiesFactory)))
    (RootStoreThemeCategoryPropertiesFactory.jinit_2 this l_transformInfoInterface l_abPath)
    this))

(defun RootStoreThemeCategoryPropertiesFactory.jinit_2 (this l_transformInfoInterface l_abPath)
  (JR.overload (list
    (list (function RootStoreThemeCategoryPropertiesFactory.jinit_2__1) (list "?" "L:TransformInfoInterface" "L:AbPath"))
    (list (function RootStoreThemeCategoryPropertiesFactory.jinit_2__2) (list "?" "L:TransformInfoInterface" "L:Node"))
    (list (function RootStoreThemeCategoryPropertiesFactory.jinit_2__3) (list "?" "L:TransformInfoInterface" "L:HashMap"))) this l_transformInfoInterface l_abPath))

(defun RootStoreThemeCategoryPropertiesFactory.jinit_2__1 (this l_transformInfoInterface l_abPath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (RootStoreThemeCategoryProperties.jnew_2 l_transformInfoInterface l_abPath))))
  this)

    
(defun RootStoreThemeCategoryPropertiesFactory.jinit_2__2 (this l_transformInfoInterface l_node)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (RootStoreThemeCategoryProperties.jnew_2 l_transformInfoInterface l_node))))
  this)

    
(defun RootStoreThemeCategoryPropertiesFactory.jinit_2__3 (this l_transformInfoInterface l_categoryPropertiesHashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPropertiesInterface) (RootStoreThemeCategoryProperties.jnew_2 l_transformInfoInterface l_categoryPropertiesHashMap))))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this RootStoreThemeCategoryPropertiesFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_categoryPropertiesInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "RootStoreThemeCategoryPropertiesFactory" "CategoryPropertiesFactoryInterface")


(JR.classPackage "RootStoreThemeCategoryPropertiesFactory" "org.allbinary.business.category.properties.root.store.theme")

