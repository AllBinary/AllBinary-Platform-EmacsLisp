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
;;;; package org.allbinary.input.gyro

(defclass GyroSensorUpdateProcessor (Processor)
  ())

(defun GyroSensorUpdateProcessor.jnew_0 ()
  (let ((this (make-instance 'GyroSensorUpdateProcessor)))
    (GyroSensorUpdateProcessor.jinit_0 this)
    this))

(defun GyroSensorUpdateProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this GyroSensorUpdateProcessor))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "GyroSensorUpdateProcessor" "Processor")


(JR.classPackage "GyroSensorUpdateProcessor" "org.allbinary.input.gyro")

