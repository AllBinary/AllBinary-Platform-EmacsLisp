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
;;;; package org.allbinary.business.category.properties.root

(defclass RootCategoryPropertiesInterface (JObject)
  ())

(defun RootCategoryPropertiesInterface.jnew_0 ()
  (let ((this (make-instance 'RootCategoryPropertiesInterface)))
    (RootCategoryPropertiesInterface.jinit_0 this)
    this))

(defun RootCategoryPropertiesInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setRootFilePath_1) (cl-defgeneric jm_setRootFilePath_1 (this p1)))
(cl-defmethod jm_setRootFilePath_1 ((this RootCategoryPropertiesInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setRootFilePath")))

    
(unless (fboundp 'jm_getRootFilePath_0) (cl-defgeneric jm_getRootFilePath_0 (this)))
(cl-defmethod jm_getRootFilePath_0 ((this RootCategoryPropertiesInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRootFilePath")))


(JR.classPackage "RootCategoryPropertiesInterface" "org.allbinary.business.category.properties.root")

