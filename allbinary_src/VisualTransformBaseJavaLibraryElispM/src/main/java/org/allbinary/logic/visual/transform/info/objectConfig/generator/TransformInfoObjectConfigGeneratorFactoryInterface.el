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

(defclass TransformInfoObjectConfigGeneratorFactoryInterface (JObject)
  ())

(defun TransformInfoObjectConfigGeneratorFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigGeneratorFactoryInterface)))
    (TransformInfoObjectConfigGeneratorFactoryInterface.jinit_0 this)
    this))

(defun TransformInfoObjectConfigGeneratorFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this TransformInfoObjectConfigGeneratorFactoryInterface) l_transformInfoInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "TransformInfoObjectConfigGeneratorFactoryInterface" "org.allbinary.logic.visual.transform.info.objectConfig.generator")

