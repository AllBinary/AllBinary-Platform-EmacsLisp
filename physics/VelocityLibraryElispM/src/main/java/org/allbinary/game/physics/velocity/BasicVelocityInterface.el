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
;;;; package org.allbinary.game.physics.velocity

(defclass BasicVelocityInterface (JObject)
  ())

(defun BasicVelocityInterface.jnew_0 ()
  (let ((this (make-instance 'BasicVelocityInterface)))
    (BasicVelocityInterface.jinit_0 this)
    this))

(defun BasicVelocityInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getVelocityXBasicDecimalP_0) (cl-defgeneric jm_getVelocityXBasicDecimalP_0 (this)))
(cl-defmethod jm_getVelocityXBasicDecimalP_0 ((this BasicVelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVelocityXBasicDecimalP")))

    
(unless (fboundp 'jm_getVelocityYBasicDecimalP_0) (cl-defgeneric jm_getVelocityYBasicDecimalP_0 (this)))
(cl-defmethod jm_getVelocityYBasicDecimalP_0 ((this BasicVelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVelocityYBasicDecimalP")))

    
(unless (fboundp 'jm_zero_0) (cl-defgeneric jm_zero_0 (this)))
(cl-defmethod jm_zero_0 ((this BasicVelocityInterface))
  (JR.throw (JR.newException "AbstractMethodError" "zero")))

    
(unless (fboundp 'jm_setVelocityWithBigDecimalAndDirection_3) (cl-defgeneric jm_setVelocityWithBigDecimalAndDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithBigDecimalAndDirection_3 ((this BasicVelocityInterface) l_magnitudeBasicDecimal l_direction l_otherDirection)
  (JR.throw (JR.newException "AbstractMethodError" "setVelocityWithBigDecimalAndDirection")))

    
(unless (fboundp 'jm_addVelocityWithBigDecimalAndDirection_3) (cl-defgeneric jm_addVelocityWithBigDecimalAndDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithBigDecimalAndDirection_3 ((this BasicVelocityInterface) l_magnitudeBasicDecimal l_direction l_otherDirection)
  (JR.throw (JR.newException "AbstractMethodError" "addVelocityWithBigDecimalAndDirection")))

    
(unless (fboundp 'jm_setVelocityWithDirection_3) (cl-defgeneric jm_setVelocityWithDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithDirection_3 ((this BasicVelocityInterface) l_magnitude l_direction l_otherDirection)
  (JR.throw (JR.newException "AbstractMethodError" "setVelocityWithDirection")))

    
(unless (fboundp 'jm_addVelocityWithDirection_3) (cl-defgeneric jm_addVelocityWithDirection_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithDirection_3 ((this BasicVelocityInterface) l_magnitude l_direction l_otherDirection)
  (JR.throw (JR.newException "AbstractMethodError" "addVelocityWithDirection")))

    
(unless (fboundp 'jm_setVelocityWithBigDecimal_3) (cl-defgeneric jm_setVelocityWithBigDecimal_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocityWithBigDecimal_3 ((this BasicVelocityInterface) l_magnitudeBasicDecimal l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "setVelocityWithBigDecimal")))

    
(unless (fboundp 'jm_addVelocityWithBigDecimal_3) (cl-defgeneric jm_addVelocityWithBigDecimal_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityWithBigDecimal_3 ((this BasicVelocityInterface) l_magnitudeBasicDecimal l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "addVelocityWithBigDecimal")))

    
(unless (fboundp 'jm_setVelocity_3) (cl-defgeneric jm_setVelocity_3 (this p1 p2 p3)))
(cl-defmethod jm_setVelocity_3 ((this BasicVelocityInterface) l_magnitude l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "setVelocity")))

    
(unless (fboundp 'jm_addVelocity_3) (cl-defgeneric jm_addVelocity_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocity_3 ((this BasicVelocityInterface) l_magnitude l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "addVelocity")))

    
(unless (fboundp 'jm_addVelocityi_3) (cl-defgeneric jm_addVelocityi_3 (this p1 p2 p3)))
(cl-defmethod jm_addVelocityi_3 ((this BasicVelocityInterface) l_magnitude l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "addVelocityi")))


(JR.classPackage "BasicVelocityInterface" "org.allbinary.game.physics.velocity")

