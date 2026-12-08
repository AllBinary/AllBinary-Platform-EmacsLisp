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
;;;; package org.allbinary.game.layer

(defclass VehicleProperties (JObject)
  ((f_velocityProperties :initform nil)
   (f_vehicleFrictionProperties :initform nil)))

    
(defun VehicleProperties.jnew_2 (l_velocityProperties l_vehicleFrictionProperties)
  (let ((this (make-instance 'VehicleProperties)))
    (VehicleProperties.jinit_2 this l_velocityProperties l_vehicleFrictionProperties)
    this))

(defun VehicleProperties.jinit_2 (this l_velocityProperties l_vehicleFrictionProperties)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_velocityProperties) l_velocityProperties)
        (setf (JR.lexicalField this 'f_vehicleFrictionProperties) l_vehicleFrictionProperties)))
  this)

    
(unless (fboundp 'jm_getVehicleFrictionProperties_0) (cl-defgeneric jm_getVehicleFrictionProperties_0 (this)))
(cl-defmethod jm_getVehicleFrictionProperties_0 ((this VehicleProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vehicleFrictionProperties)))))

    
(unless (fboundp 'jm_setVehicleFrictionProperties_1) (cl-defgeneric jm_setVehicleFrictionProperties_1 (this p1)))
(cl-defmethod jm_setVehicleFrictionProperties_1 ((this VehicleProperties) l_vehicleFrictionProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_vehicleFrictionProperties) l_vehicleFrictionProperties))))

    
(unless (fboundp 'jm_getVelocityProperties_0) (cl-defgeneric jm_getVelocityProperties_0 (this)))
(cl-defmethod jm_getVelocityProperties_0 ((this VehicleProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocityProperties)))))


(JR.classPackage "VehicleProperties" "org.allbinary.game.layer")

