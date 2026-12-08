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

(defclass AllBinaryOrientationSensor (AllBinarySensor)
  ((f_sensorDataFloatArray :initform nil)
   (f_listener :initform nil)))

(defvar AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR :jnone)
(defun AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR ()
  (when (eq AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR :jnone) (setq AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR nil) (setq AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR (AllBinaryOrientationSensor.jnew_0)))
  AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR)
(defun AllBinaryOrientationSensor.jset_NULL_ALLBINARY_ORIENTATION_SENSOR (value) (setq AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR value))
(gv-define-simple-setter AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR AllBinaryOrientationSensor.jset_NULL_ALLBINARY_ORIENTATION_SENSOR)

    
(unless (fboundp 'jm_setCompleteMotionGestureInputEventListener_1) (cl-defgeneric jm_setCompleteMotionGestureInputEventListener_1 (this p1)))
(cl-defmethod jm_setCompleteMotionGestureInputEventListener_1 ((this AllBinaryOrientationSensor) l_completeMotionGestureInputEventListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_listener) l_completeMotionGestureInputEventListenerInterface))))

    
(defun AllBinaryOrientationSensor.jnew_0 ()
  (let ((this (make-instance 'AllBinaryOrientationSensor)))
    (AllBinaryOrientationSensor.jinit_0 this)
    this))

(defun AllBinaryOrientationSensor.jinit_0 (this)
  (JR.superInit "AllBinarySensor" 0 this)
    (setf (slot-value this 'f_sensorDataFloatArray) (PrimitiveFloatUtil.jm_getArrayInstance_0))
    (setf (slot-value this 'f_listener) (NoCompleteMotionGestureInputEventListener.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOrientation_0) (cl-defgeneric jm_getOrientation_0 (this)))
(cl-defmethod jm_getOrientation_0 ((this AllBinaryOrientationSensor))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))
(JR.inheritStatics "AllBinaryOrientationSensor" "AllBinarySensor")


(JR.classPackage "AllBinaryOrientationSensor" "org.allbinary.input.gyro")

