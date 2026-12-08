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
;;;; package org.allbinary.direction

(defclass DirectionalCompositeInterface (JObject)
  ())

(defun DirectionalCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'DirectionalCompositeInterface)))
    (DirectionalCompositeInterface.jinit_0 this)
    this))

(defun DirectionalCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDirectionalInterface_0) (cl-defgeneric jm_getDirectionalInterface_0 (this)))
(cl-defmethod jm_getDirectionalInterface_0 ((this DirectionalCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDirectionalInterface")))


(JR.classPackage "DirectionalCompositeInterface" "org.allbinary.direction")

