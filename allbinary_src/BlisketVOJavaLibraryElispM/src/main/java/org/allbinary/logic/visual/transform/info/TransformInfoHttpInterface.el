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

(defclass TransformInfoHttpInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoHttpInterface) (quote (TransformInfoInterface )))

(defun TransformInfoHttpInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoHttpInterface)))
    (TransformInfoHttpInterface.jinit_0 this)
    this))

(defun TransformInfoHttpInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getWeblisketSession_0) (cl-defgeneric jm_getWeblisketSession_0 (this)))
(cl-defmethod jm_getWeblisketSession_0 ((this TransformInfoHttpInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWeblisketSession")))

    
(unless (fboundp 'jm_getPageContext_0) (cl-defgeneric jm_getPageContext_0 (this)))
(cl-defmethod jm_getPageContext_0 ((this TransformInfoHttpInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPageContext")))

    
(unless (fboundp 'jm_getPropertiesHashMap_0) (cl-defgeneric jm_getPropertiesHashMap_0 (this)))
(cl-defmethod jm_getPropertiesHashMap_0 ((this TransformInfoHttpInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPropertiesHashMap")))
(JR.inheritStatics "TransformInfoHttpInterface" "TransformInfoInterface")


(JR.classPackage "TransformInfoHttpInterface" "org.allbinary.logic.visual.transform.info")

