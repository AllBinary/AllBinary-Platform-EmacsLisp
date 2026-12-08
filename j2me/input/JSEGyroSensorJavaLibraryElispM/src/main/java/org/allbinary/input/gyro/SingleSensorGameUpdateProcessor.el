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

(defclass SingleSensorGameUpdateProcessor (SensorGameUpdateProcessor)
  ((f_accelerometerSensorUpdateProcessor :initform nil)
   (f_gyroSensorUpdateProcessor :initform nil)))

(defun SingleSensorGameUpdateProcessor.jnew_0 ()
  (let ((this (make-instance 'SingleSensorGameUpdateProcessor)))
    (SingleSensorGameUpdateProcessor.jinit_0 this)
    this))

(defun SingleSensorGameUpdateProcessor.jinit_0 (this)
  (JR.superInit "SensorGameUpdateProcessor" 0 this)
    (setf (slot-value this 'f_accelerometerSensorUpdateProcessor) (AccelerometerSensorUpdateProcessor.jnew_0))
    (setf (slot-value this 'f_gyroSensorUpdateProcessor) (GyroSensorUpdateProcessor.jnew_0))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this SingleSensorGameUpdateProcessor) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_setNoSensors_0 this))))

    
(unless (fboundp 'jm_sendNotifications_1) (cl-defgeneric jm_sendNotifications_1 (this p1)))
(cl-defmethod jm_sendNotifications_1 ((this SingleSensorGameUpdateProcessor) l_anyType)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SingleSensorGameUpdateProcessor" "SensorGameUpdateProcessor")


(JR.classPackage "SingleSensorGameUpdateProcessor" "org.allbinary.input.gyro")

