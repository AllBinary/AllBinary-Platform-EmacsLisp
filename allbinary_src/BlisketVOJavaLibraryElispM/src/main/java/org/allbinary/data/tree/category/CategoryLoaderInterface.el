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
;;;; package org.allbinary.data.tree.category

(defclass CategoryLoaderInterface (JObject)
  ())

(JR.registerInterfaces (quote CategoryLoaderInterface) (quote (CategoryModifierTreeInterface )))

(defun CategoryLoaderInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryLoaderInterface)))
    (CategoryLoaderInterface.jinit_0 this)
    this))

(defun CategoryLoaderInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDoc_1) (cl-defgeneric jm_getDoc_1 (this p1)))
(cl-defmethod jm_getDoc_1 ((this CategoryLoaderInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getDoc")))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this CategoryLoaderInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "get")))

    
(unless (fboundp 'jm_getAll_1) (cl-defgeneric jm_getAll_1 (this p1)))
(cl-defmethod jm_getAll_1 ((this CategoryLoaderInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getAll")))
(JR.inheritStatics "CategoryLoaderInterface" "CategoryModifierTreeInterface")


(JR.classPackage "CategoryLoaderInterface" "org.allbinary.data.tree.category")

