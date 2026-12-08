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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig.generator

(defclass TransformInfoObjectConfigGeneratorInterface (JObject)
  ())

(defun TransformInfoObjectConfigGeneratorInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigGeneratorInterface)))
    (TransformInfoObjectConfigGeneratorInterface.jinit_0 this)
    this))

(defun TransformInfoObjectConfigGeneratorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this TransformInfoObjectConfigGeneratorInterface) l_input)
  (JR.throw (JR.newException "AbstractMethodError" "process")))


(JR.classPackage "TransformInfoObjectConfigGeneratorInterface" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

