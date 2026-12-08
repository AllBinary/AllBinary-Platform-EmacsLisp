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
;;;; package org.allbinary.graphics.color

(defclass ColorCompositeInterface (JObject)
  ())

(JR.registerInterfaces (quote ColorCompositeInterface) (quote (BasicColorCompositeSetterInterface )))

(defun ColorCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'ColorCompositeInterface)))
    (ColorCompositeInterface.jinit_0 this)
    this))

(defun ColorCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this ColorCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getBasicColorP")))
(JR.inheritStatics "ColorCompositeInterface" "BasicColorCompositeSetterInterface")


(JR.classPackage "ColorCompositeInterface" "org.allbinary.graphics.color")

