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

(defclass OrientationToGameKeyEvent (JObject)
  ((f_allBinaryGyroSensor :initform nil)
   (f_MIN :initform 0)))

    
(defun OrientationToGameKeyEvent.jnew_0 ()
  (let ((this (make-instance 'OrientationToGameKeyEvent)))
    (OrientationToGameKeyEvent.jinit_0 this)
    this))

(defun OrientationToGameKeyEvent.jinit_0 (this)
    
    (setf (slot-value this 'f_MIN) 15)
  (let ()
    (cl-block jreturn
        (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (SensorFeatureFactory.jm_getInstance_0) 'f_NO_ORIENTATION))
            (progn
            (setf (JR.lexicalField this 'f_allBinaryGyroSensor) (NoGyroSensor.jnew_0)))
            (progn
            (JR.throw (JR.newException "Exception" "Not Such Feature"))))))
  this)

    
(unless (fboundp 'jm_setAllBinaryGyroSensor_1) (cl-defgeneric jm_setAllBinaryGyroSensor_1 (this p1)))
(cl-defmethod jm_setAllBinaryGyroSensor_1 ((this OrientationToGameKeyEvent) l_allBinaryGyroSensor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGyroSensor) l_allBinaryGyroSensor))))

    
(unless (fboundp 'jm_getAllBinaryGyroSensor_0) (cl-defgeneric jm_getAllBinaryGyroSensor_0 (this)))
(cl-defmethod jm_getAllBinaryGyroSensor_0 ((this OrientationToGameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_allBinaryGyroSensor)))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this OrientationToGameKeyEvent))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateGameKeyEvents_4) (cl-defgeneric jm_updateGameKeyEvents_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_updateGameKeyEvents_4 ((this OrientationToGameKeyEvent) l_orientation l_yaw l_pitch l_roll)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "OrientationToGameKeyEvent" "org.allbinary.input.gyro")

