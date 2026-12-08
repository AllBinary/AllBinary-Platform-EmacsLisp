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

(defclass GyroSensorFactory (JObject)
  ())

(defvar GyroSensorFactory.jcell_allBinaryGyroSensor :jnone)
(defun GyroSensorFactory.jstatic_allBinaryGyroSensor ()
  (when (eq GyroSensorFactory.jcell_allBinaryGyroSensor :jnone) (setq GyroSensorFactory.jcell_allBinaryGyroSensor nil) (setq GyroSensorFactory.jcell_allBinaryGyroSensor (AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR)))
  GyroSensorFactory.jcell_allBinaryGyroSensor)
(defun GyroSensorFactory.jset_allBinaryGyroSensor (value) (setq GyroSensorFactory.jcell_allBinaryGyroSensor value))
(gv-define-simple-setter GyroSensorFactory.jstatic_allBinaryGyroSensor GyroSensorFactory.jset_allBinaryGyroSensor)

(defun GyroSensorFactory.jnew_0 ()
  (let ((this (make-instance 'GyroSensorFactory)))
    (GyroSensorFactory.jinit_0 this)
    this))

(defun GyroSensorFactory.jinit_0 (this)
  this)

    
(defun GyroSensorFactory.jm_init_0 ()
  (let ()
    (cl-block jreturn
        (setf (GyroSensorFactory.jstatic_allBinaryGyroSensor) (NoGyroSensor.jnew_0)))))

    
(defun GyroSensorFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GyroSensorFactory.jstatic_allBinaryGyroSensor)))))


(JR.classPackage "GyroSensorFactory" "org.allbinary.input.gyro")

