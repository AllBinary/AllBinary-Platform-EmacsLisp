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
;;;; package org.allbinary.physics.movement

(defclass BasicConstantVelocityMovement (Movement)
  ((f_velocityProperties :initform nil)
   (f_speedBasicDecimal :initform nil)
   (f_axisMathVectorUtil :initform nil)))

(JR.registerInterfaces (quote BasicConstantVelocityMovement) (quote (VelocityInterfaceCompositeInterface )))

    
(defun BasicConstantVelocityMovement.jnew_2 (l_basicDecimal l_velocityProperties)
  (let ((this (make-instance 'BasicConstantVelocityMovement)))
    (BasicConstantVelocityMovement.jinit_2 this l_basicDecimal l_velocityProperties)
    this))

(defun BasicConstantVelocityMovement.jinit_2 (this l_basicDecimal l_velocityProperties)
  (JR.superInit "Movement" 0 this)
    
    (setf (slot-value this 'f_speedBasicDecimal) (BasicDecimal.jstatic_ZERO_BIGDECIMAL))
    (setf (slot-value this 'f_axisMathVectorUtil) (AxisMathVectorUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (jm_setSpeedBasicDecimal_1 this l_basicDecimal)
        (setf (JR.lexicalField this 'f_velocityProperties) l_velocityProperties)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this BasicConstantVelocityMovement) l_speedBasicDecimal l_angle l_otherAngle)
  (if (or (and l_speedBasicDecimal (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicDecimal) (not (JR.instanceOf l_speedBasicDecimal 'BasicDecimal)))) (cl-call-next-method)
  (let (l_angleFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_speedBasicDecimal) l_speedBasicDecimal)
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (jm_setVelocityWithBigDecimal_3 (JR.lexicalField this 'f_velocityProperties) l_speedBasicDecimal (jm_getAt_1 l_angleFactory l_angle) (jm_getAt_1 l_angleFactory l_otherAngle))))))

    
(unless (fboundp 'jm_moveOutsideRadius_4) (cl-defgeneric jm_moveOutsideRadius_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_moveOutsideRadius_4 ((this BasicConstantVelocityMovement) l_layer l_radius l_angle l_otherAngle)
  (let (l_scaleFactorValue l_xVector l_yVector l_zVector)
    (cl-block jreturn
        (setf l_scaleFactorValue (jm_getScaledFactorValue_0 (JR.lexicalField this 'f_speedBasicDecimal)))
        (setf l_xVector (JR.i32 (JR.ldiv (jm_calculateX_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_radius l_angle) (JR.i64 l_scaleFactorValue))))
        (setf l_yVector (JR.i32 (JR.ldiv (jm_calculateY_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_radius l_angle) (JR.i64 l_scaleFactorValue))))
        (setf l_zVector (JR.i32 (JR.ldiv (jm_calculateZ_2 (JR.lexicalField this 'f_axisMathVectorUtil) l_radius l_otherAngle) (JR.i64 l_scaleFactorValue))))
        (jm_moveDXYZ_3 l_layer l_xVector l_yVector l_zVector))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BasicConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_moveDXYZ_3 l_layer (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 (JR.lexicalField this 'f_velocityProperties))) (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 (JR.lexicalField this 'f_velocityProperties))) (jm_getScaled_0 (jm_getVelocityZBasicDecimalP_0 (JR.lexicalField this 'f_velocityProperties))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicConstantVelocityMovement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_velocityProperties))))))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this BasicConstantVelocityMovement))
  (let ()
    (cl-block jreturn
        (jm_zero_0 (JR.lexicalField this 'f_velocityProperties)))))

    
(unless (fboundp 'jm_getVelocityProperties_0) (cl-defgeneric jm_getVelocityProperties_0 (this)))
(cl-defmethod jm_getVelocityProperties_0 ((this BasicConstantVelocityMovement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_velocityProperties)))))

    
(unless (fboundp 'jm_setVelocityProperties_1) (cl-defgeneric jm_setVelocityProperties_1 (this p1)))
(cl-defmethod jm_setVelocityProperties_1 ((this BasicConstantVelocityMovement) l_velocityProperties)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_velocityProperties) l_velocityProperties))))

    
(unless (fboundp 'jm_setSpeedBasicDecimal_1) (cl-defgeneric jm_setSpeedBasicDecimal_1 (this p1)))
(cl-defmethod jm_setSpeedBasicDecimal_1 ((this BasicConstantVelocityMovement) l_speedBasicDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_speedBasicDecimal) l_speedBasicDecimal))))

    
(unless (fboundp 'jm_getSpeedBasicDecimal_0) (cl-defgeneric jm_getSpeedBasicDecimal_0 (this)))
(cl-defmethod jm_getSpeedBasicDecimal_0 ((this BasicConstantVelocityMovement))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_speedBasicDecimal)))))
(JR.inheritStatics "BasicConstantVelocityMovement" "Movement")
(JR.inheritStatics "BasicConstantVelocityMovement" "VelocityInterfaceCompositeInterface")


(JR.classPackage "BasicConstantVelocityMovement" "org.allbinary.physics.movement")

