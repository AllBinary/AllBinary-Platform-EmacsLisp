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

(defclass CategoryInterface (JObject)
  ())

(JR.registerInterfaces (quote CategoryInterface) (quote (TableMappingInterface ValidationInterface )))

(defun CategoryInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryInterface)))
    (CategoryInterface.jinit_0 this)
    this))

(defun CategoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getChildNodes_0) (cl-defgeneric jm_getChildNodes_0 (this)))
(cl-defmethod jm_getChildNodes_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getChildNodes")))

    
(unless (fboundp 'jm_addChildProperty_1) (cl-defgeneric jm_addChildProperty_1 (this p1)))
(cl-defmethod jm_addChildProperty_1 ((this CategoryInterface) l_categoryPropertiesInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addChildProperty")))

    
(unless (fboundp 'jm_addChild_1) (cl-defgeneric jm_addChild_1 (this p1)))
(cl-defmethod jm_addChild_1 ((this CategoryInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "addChild")))

    
(unless (fboundp 'jm_removeChild_1) (cl-defgeneric jm_removeChild_1 (this p1)))
(cl-defmethod jm_removeChild_1 ((this CategoryInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "removeChild")))

    
(unless (fboundp 'jm_isLeaf_0) (cl-defgeneric jm_isLeaf_0 (this)))
(cl-defmethod jm_isLeaf_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isLeaf")))

    
(unless (fboundp 'jm_getProperties_0) (cl-defgeneric jm_getProperties_0 (this)))
(cl-defmethod jm_getProperties_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getProperties")))

    
(unless (fboundp 'jm_setProperties_1) (cl-defgeneric jm_setProperties_1 (this p1)))
(cl-defmethod jm_setProperties_1 ((this CategoryInterface) l_categoryPropertiesInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setProperties")))

    
(unless (fboundp 'jm_getHierarchy_0) (cl-defgeneric jm_getHierarchy_0 (this)))
(cl-defmethod jm_getHierarchy_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getHierarchy")))

    
(unless (fboundp 'jm_setHierarchy_1) (cl-defgeneric jm_setHierarchy_1 (this p1)))
(cl-defmethod jm_setHierarchy_1 ((this CategoryInterface) l_categoryHierarchyInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setHierarchy")))

    
(unless (fboundp 'jm_getPath_0) (cl-defgeneric jm_getPath_0 (this)))
(cl-defmethod jm_getPath_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPath")))

    
(unless (fboundp 'jm_getFilePath_0) (cl-defgeneric jm_getFilePath_0 (this)))
(cl-defmethod jm_getFilePath_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFilePath")))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWebAppPath")))

    
(unless (fboundp 'jm_getRootFilePath_0) (cl-defgeneric jm_getRootFilePath_0 (this)))
(cl-defmethod jm_getRootFilePath_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRootFilePath")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this CategoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))
(JR.inheritStatics "CategoryInterface" "TableMappingInterface")
(JR.inheritStatics "CategoryInterface" "ValidationInterface")


(JR.classPackage "CategoryInterface" "org.allbinary.business.category")

