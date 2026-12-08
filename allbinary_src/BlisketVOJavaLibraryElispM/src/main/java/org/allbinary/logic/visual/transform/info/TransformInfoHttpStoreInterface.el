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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoHttpStoreInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoHttpStoreInterface) (quote (TransformInfoHttpInterface )))

(defun TransformInfoHttpStoreInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoHttpStoreInterface)))
    (TransformInfoHttpStoreInterface.jinit_0 this)
    this))

(defun TransformInfoHttpStoreInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setStoreName_1) (cl-defgeneric jm_setStoreName_1 (this p1)))
(cl-defmethod jm_setStoreName_1 ((this TransformInfoHttpStoreInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setStoreName")))

    
(unless (fboundp 'jm_getStoreName_0) (cl-defgeneric jm_getStoreName_0 (this)))
(cl-defmethod jm_getStoreName_0 ((this TransformInfoHttpStoreInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getStoreName")))
(JR.inheritStatics "TransformInfoHttpStoreInterface" "TransformInfoHttpInterface")


(JR.classPackage "TransformInfoHttpStoreInterface" "org.allbinary.logic.visual.transform.info")

