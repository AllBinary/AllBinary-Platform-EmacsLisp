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

(defclass SensorGameUpdateProcessor (JObject)
  ((f_inputSensor :initform nil)))

(defun SensorGameUpdateProcessor.jnew_0 ()
  (let ((this (make-instance 'SensorGameUpdateProcessor)))
    (SensorGameUpdateProcessor.jinit_0 this)
    this))

(defun SensorGameUpdateProcessor.jinit_0 (this)
    
  this)

    
(unless (fboundp 'jm_setInputSensor_1) (cl-defgeneric jm_setInputSensor_1 (this p1)))
(cl-defmethod jm_setInputSensor_1 ((this SensorGameUpdateProcessor) l_inputSensor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputSensor) l_inputSensor))))

    
(unless (fboundp 'jm_getInputSensor_0) (cl-defgeneric jm_getInputSensor_0 (this)))
(cl-defmethod jm_getInputSensor_0 ((this SensorGameUpdateProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputSensor)))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this SensorGameUpdateProcessor) l_anyType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_sendNotifications_1) (cl-defgeneric jm_sendNotifications_1 (this p1)))
(cl-defmethod jm_sendNotifications_1 ((this SensorGameUpdateProcessor) l_anyType)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isAnySensor_0) (cl-defgeneric jm_isAnySensor_0 (this)))
(cl-defmethod jm_isAnySensor_0 ((this SensorGameUpdateProcessor))
  (let ()
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_inputSensor) (NoAllBinarySensor.jm_getInstance_0))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_setNoSensors_0) (cl-defgeneric jm_setNoSensors_0 (this)))
(cl-defmethod jm_setNoSensors_0 ((this SensorGameUpdateProcessor))
  (let ()
    (cl-block jreturn
        (jm_setCompleteMotionGestureInputEventListener_1 (GyroSensorFactory.jm_getInstance_0) (NoCompleteMotionGestureInputEventListener.jm_getInstance_0))
        (jm_setCompleteMotionGestureInputEventListener_1 (AccelerometerSensorFactory.jm_getInstance_0) (NoCompleteMotionGestureInputEventListener.jm_getInstance_0))
        (jm_setInputSensor_1 this (NoAllBinarySensor.jm_getInstance_0)))))


(JR.classPackage "SensorGameUpdateProcessor" "org.allbinary.input.gyro")

