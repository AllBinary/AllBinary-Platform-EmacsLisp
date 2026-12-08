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

(defclass BasicColorCompositeSetterInterface (JObject)
  ())

(defun BasicColorCompositeSetterInterface.jnew_0 ()
  (let ((this (make-instance 'BasicColorCompositeSetterInterface)))
    (BasicColorCompositeSetterInterface.jinit_0 this)
    this))

(defun BasicColorCompositeSetterInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this BasicColorCompositeSetterInterface) l_basicColor)
  (JR.throw (JR.newException "AbstractMethodError" "setBasicColorP")))


(JR.classPackage "BasicColorCompositeSetterInterface" "org.allbinary.graphics.color")

