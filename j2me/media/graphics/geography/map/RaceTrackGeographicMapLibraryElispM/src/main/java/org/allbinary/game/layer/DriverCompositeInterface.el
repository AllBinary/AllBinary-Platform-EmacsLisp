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
;;;; package org.allbinary.game.layer

(defclass DriverCompositeInterface (JObject)
  ())

(defun DriverCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'DriverCompositeInterface)))
    (DriverCompositeInterface.jinit_0 this)
    this))

(defun DriverCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDriver_0) (cl-defgeneric jm_getDriver_0 (this)))
(cl-defmethod jm_getDriver_0 ((this DriverCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDriver")))


(JR.classPackage "DriverCompositeInterface" "org.allbinary.game.layer")

