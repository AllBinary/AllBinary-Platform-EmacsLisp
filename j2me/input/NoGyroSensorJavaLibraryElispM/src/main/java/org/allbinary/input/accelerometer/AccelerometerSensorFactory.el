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
;;;; package org.allbinary.input.accelerometer

(defclass AccelerometerSensorFactory (JObject)
  ())

(defvar AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor :jnone)
(defun AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor ()
  (when (eq AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor :jnone) (setq AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor nil) (setq AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor (AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR)))
  AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor)
(defun AccelerometerSensorFactory.jset_allBinaryAccelerometerSensor (value) (setq AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor value))
(gv-define-simple-setter AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor AccelerometerSensorFactory.jset_allBinaryAccelerometerSensor)

(defun AccelerometerSensorFactory.jnew_0 ()
  (let ((this (make-instance 'AccelerometerSensorFactory)))
    (AccelerometerSensorFactory.jinit_0 this)
    this))

(defun AccelerometerSensorFactory.jinit_0 (this)
  this)

    
(defun AccelerometerSensorFactory.jm_init_0 ()
  (let (l_features l_sensorFeatureFactory)
    (cl-block jreturn
        (setf l_features (Features.jm_getInstance_0))
        (setf l_sensorFeatureFactory (SensorFeatureFactory.jm_getInstance_0))
        (if (jm_isFeature_1 l_features (slot-value l_sensorFeatureFactory 'f_ORIENTATION_SENSORS))
            (progn
            (JR.throw (JR.newException "Exception" "No Orientation Sensors")))
            (if (jm_isFeature_1 l_features (slot-value l_sensorFeatureFactory 'f_SIMULATED_ORIENTATION_SENSORS))
            (progn
            (JR.throw (JR.newException "Exception" "No Simulation Sensors")))
            (if (jm_isFeature_1 l_features (slot-value l_sensorFeatureFactory 'f_NO_ORIENTATION))
            (progn
            (setf (AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor) (NoAccelerometerSensor.jnew_0)))
            (progn
            (JR.throw (JR.newException "Exception" "Not Such SensorFeature")))))))))

    
(defun AccelerometerSensorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor)))))


(JR.classPackage "AccelerometerSensorFactory" "org.allbinary.input.accelerometer")

