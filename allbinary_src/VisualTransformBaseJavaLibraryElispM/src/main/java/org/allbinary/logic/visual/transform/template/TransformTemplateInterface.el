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
;;;; package org.allbinary.logic.visual.transform.template

(defclass TransformTemplateInterface (JObject)
  ())

(defun TransformTemplateInterface.jnew_0 ()
  (let ((this (make-instance 'TransformTemplateInterface)))
    (TransformTemplateInterface.jinit_0 this)
    this))

(defun TransformTemplateInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformTemplateInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))


(JR.classPackage "TransformTemplateInterface" "org.allbinary.logic.visual.transform.template")

