;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(defclass TransformInfoObjectConfigGenerator (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote TransformInfoObjectConfigGenerator) (quote (TransformInfoObjectConfigGeneratorInterface )))

(defun TransformInfoObjectConfigGenerator.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigGenerator)))
    (TransformInfoObjectConfigGenerator.jinit_0 this)
    this))

(defun TransformInfoObjectConfigGenerator.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this TransformInfoObjectConfigGenerator) l_input)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "TransformInfoObjectConfigGenerator" "TransformInfoObjectConfigGeneratorInterface")


(JR.classPackage "TransformInfoObjectConfigGenerator" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

