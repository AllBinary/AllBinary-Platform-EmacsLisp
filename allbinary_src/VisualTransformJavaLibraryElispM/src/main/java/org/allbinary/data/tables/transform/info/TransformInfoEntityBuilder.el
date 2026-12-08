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
;;;; package org.allbinary.data.tables.transform.info

(defclass TransformInfoEntityBuilder (JObject)
  ())

(defun TransformInfoEntityBuilder.jnew_0 ()
  (let ((this (make-instance 'TransformInfoEntityBuilder)))
    (TransformInfoEntityBuilder.jinit_0 this)
    this))

(defun TransformInfoEntityBuilder.jinit_0 (this)
  this)

    
(defun TransformInfoEntityBuilder.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoEntityFactory.jm_getInstance_3 (TransformInfoObjectConfigGeneratorFactory.jm_getInstance_0) (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (TransformInfoHttpStoreFactory.jm_getInstance_0))))))


(JR.classPackage "TransformInfoEntityBuilder" "org.allbinary.data.tables.transform.info")

