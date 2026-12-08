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

(defclass VehicleFrictionProperties (FrictionProperties)
  ((f_TIRE_FRICTION_NOMINATOR :initform 0)
   (f_BRAKE_FRICTION_NOMINATOR :initform 0)
   (f_AIR_FRICTION_NOMINATOR :initform 0)
   (f_CRASH_FRICTION_NOMINATOR :initform 0)))

    
(defun VehicleFrictionProperties.jnew_4 (l_tireFriction l_brakeFriction l_airFriction l_crashFriction)
  (let ((this (make-instance 'VehicleFrictionProperties)))
    (VehicleFrictionProperties.jinit_4 this l_tireFriction l_brakeFriction l_airFriction l_crashFriction)
    this))

(defun VehicleFrictionProperties.jinit_4 (this l_tireFriction l_brakeFriction l_airFriction l_crashFriction)
  (JR.superInit "FrictionProperties" 0 this)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_TIRE_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_tireFriction)))
        (setf (JR.lexicalField this 'f_BRAKE_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_brakeFriction)))
        (setf (JR.lexicalField this 'f_AIR_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_airFriction)))
        (setf (JR.lexicalField this 'f_CRASH_FRICTION_NOMINATOR) (JR.i32 (- (FrictionData.jm_getFrictionDenominator_0) l_crashFriction)))))
  this)

    
(unless (fboundp 'jm_getTireFrictionNominator_0) (cl-defgeneric jm_getTireFrictionNominator_0 (this)))
(cl-defmethod jm_getTireFrictionNominator_0 ((this VehicleFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_TIRE_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getBrakeFrictionNominator_0) (cl-defgeneric jm_getBrakeFrictionNominator_0 (this)))
(cl-defmethod jm_getBrakeFrictionNominator_0 ((this VehicleFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_BRAKE_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getAirFrictionNominator_0) (cl-defgeneric jm_getAirFrictionNominator_0 (this)))
(cl-defmethod jm_getAirFrictionNominator_0 ((this VehicleFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_AIR_FRICTION_NOMINATOR)))))

    
(unless (fboundp 'jm_getCrashFrictionNominator_0) (cl-defgeneric jm_getCrashFrictionNominator_0 (this)))
(cl-defmethod jm_getCrashFrictionNominator_0 ((this VehicleFrictionProperties))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_CRASH_FRICTION_NOMINATOR)))))
(JR.inheritStatics "VehicleFrictionProperties" "FrictionProperties")


(JR.classPackage "VehicleFrictionProperties" "org.allbinary.game.layer")

