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

(defclass NoGyroSensor (AllBinaryOrientationSensor)
  ())

(JR.registerInterfaces (quote NoGyroSensor) (quote (AllBinarySensorListener )))

    
(defun NoGyroSensor.jnew_0 ()
  (let ((this (make-instance 'NoGyroSensor)))
    (NoGyroSensor.jinit_0 this)
    this))

(defun NoGyroSensor.jinit_0 (this)
  (JR.superInit "AllBinaryOrientationSensor" 0 this)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_getOrientation_0) (cl-defgeneric jm_getOrientation_0 (this)))
(cl-defmethod jm_getOrientation_0 ((this NoGyroSensor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Orientation.jstatic_NONE)))))

    
(unless (fboundp 'jm_onSensorChange_0) (cl-defgeneric jm_onSensorChange_0 (this)))
(cl-defmethod jm_onSensorChange_0 ((this NoGyroSensor))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NoGyroSensor" "AllBinaryOrientationSensor")
(JR.inheritStatics "NoGyroSensor" "AllBinarySensorListener")


(JR.classPackage "NoGyroSensor" "org.allbinary.input.gyro")

