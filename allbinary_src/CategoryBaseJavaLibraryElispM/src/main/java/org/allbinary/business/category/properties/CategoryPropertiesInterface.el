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

(defclass CategoryPropertiesInterface (JObject)
  ())

(JR.registerInterfaces (quote CategoryPropertiesInterface) (quote (TableMappingInterface ValidationInterface )))

(defun CategoryPropertiesInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryPropertiesInterface)))
    (CategoryPropertiesInterface.jinit_0 this)
    this))

(defun CategoryPropertiesInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this CategoryPropertiesInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setValue")))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this CategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getValue")))

    
(unless (fboundp 'jm_getWebAppPath_0) (cl-defgeneric jm_getWebAppPath_0 (this)))
(cl-defmethod jm_getWebAppPath_0 ((this CategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWebAppPath")))

    
(unless (fboundp 'jm_getPath_1) (cl-defgeneric jm_getPath_1 (this p1)))
(cl-defmethod jm_getPath_1 ((this CategoryPropertiesInterface) l_categoryHierarchyInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getPath")))

    
(unless (fboundp 'jm_getFileName_0) (cl-defgeneric jm_getFileName_0 (this)))
(cl-defmethod jm_getFileName_0 ((this CategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFileName")))

    
(unless (fboundp 'jm_isRoot_0) (cl-defgeneric jm_isRoot_0 (this)))
(cl-defmethod jm_isRoot_0 ((this CategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRoot")))

    
(unless (fboundp 'jm_isRealRoot_0) (cl-defgeneric jm_isRealRoot_0 (this)))
(cl-defmethod jm_isRealRoot_0 ((this CategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRealRoot")))
(JR.inheritStatics "CategoryPropertiesInterface" "TableMappingInterface")
(JR.inheritStatics "CategoryPropertiesInterface" "ValidationInterface")


(JR.classPackage "CategoryPropertiesInterface" "org.allbinary.business.category.properties")

