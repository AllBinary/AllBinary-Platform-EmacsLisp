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

(defclass VehiclePropertiesCompositeInterface (JObject)
  ())

(defun VehiclePropertiesCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'VehiclePropertiesCompositeInterface)))
    (VehiclePropertiesCompositeInterface.jinit_0 this)
    this))

(defun VehiclePropertiesCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getVehicleProperties_0) (cl-defgeneric jm_getVehicleProperties_0 (this)))
(cl-defmethod jm_getVehicleProperties_0 ((this VehiclePropertiesCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVehicleProperties")))


(JR.classPackage "VehiclePropertiesCompositeInterface" "org.allbinary.game.layer")

