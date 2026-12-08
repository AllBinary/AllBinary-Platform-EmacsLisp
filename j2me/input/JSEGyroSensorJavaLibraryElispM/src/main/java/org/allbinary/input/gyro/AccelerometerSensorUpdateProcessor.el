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

(defclass AccelerometerSensorUpdateProcessor (Processor)
  ())

(defun AccelerometerSensorUpdateProcessor.jnew_0 ()
  (let ((this (make-instance 'AccelerometerSensorUpdateProcessor)))
    (AccelerometerSensorUpdateProcessor.jinit_0 this)
    this))

(defun AccelerometerSensorUpdateProcessor.jinit_0 (this)
  (JR.superInit "Processor" 0 this)
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this AccelerometerSensorUpdateProcessor))
  (let (l_sensorFeatureFactory)
    (cl-block jreturn
        (setf l_sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value l_sensorFeatureFactory 'f_ORIENTATION_SENSORS))
            (progn
            (jm_setCompleteMotionGestureInputEventListener_1 (AccelerometerSensorFactory.jm_getInstance_0) (SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0)))
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value l_sensorFeatureFactory 'f_SIMULATED_ORIENTATION_SENSORS))
            (progn
            (jm_setCompleteMotionGestureInputEventListener_1 (AccelerometerSensorFactory.jm_getInstance_0) (SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0)))
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value l_sensorFeatureFactory 'f_NO_ORIENTATION))
            (progn
            (jm_setCompleteMotionGestureInputEventListener_1 (AccelerometerSensorFactory.jm_getInstance_0) (NoCompleteMotionGestureInputEventListener.jm_getInstance_0)))
            (progn
            (JR.throw (JR.newException "Exception" "Sensor Feature Not Set")))))))))
(JR.inheritStatics "AccelerometerSensorUpdateProcessor" "Processor")


(JR.classPackage "AccelerometerSensorUpdateProcessor" "org.allbinary.input.gyro")

