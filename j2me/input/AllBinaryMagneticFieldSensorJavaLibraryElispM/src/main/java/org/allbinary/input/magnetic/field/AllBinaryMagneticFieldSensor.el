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
;;;; package org.allbinary.input.magnetic.field

(defclass AllBinaryMagneticFieldSensor (AllBinarySensor)
  ())

    
(defun AllBinaryMagneticFieldSensor.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMagneticFieldSensor)))
    (AllBinaryMagneticFieldSensor.jinit_0 this)
    this))

(defun AllBinaryMagneticFieldSensor.jinit_0 (this)
  (JR.superInit "AllBinarySensor" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)
(JR.inheritStatics "AllBinaryMagneticFieldSensor" "AllBinarySensor")


(JR.classPackage "AllBinaryMagneticFieldSensor" "org.allbinary.input.magnetic.field")

