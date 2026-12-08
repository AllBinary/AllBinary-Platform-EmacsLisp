;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.physics.movement

(defclass PreciseConstantVelocityMovement (BasicConstantVelocityMovement)
  ((f_accumulatedX :initform 0)
   (f_accumulatedY :initform 0)
   (f_accumulatedZ :initform 0)
   (f_factorValue :initform 0)))

    
(defun PreciseConstantVelocityMovement.jnew_2 (l_basicDecimal l_velocityProperties)
  (let ((this (make-instance 'PreciseConstantVelocityMovement)))
    (PreciseConstantVelocityMovement.jinit_2 this l_basicDecimal l_velocityProperties)
    this))

(defun PreciseConstantVelocityMovement.jinit_2 (this l_basicDecimal l_velocityProperties)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this l_basicDecimal l_velocityProperties)
    
    
    
    (setf (slot-value this 'f_factorValue) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_VALUE)) nil)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this PreciseConstantVelocityMovement) l_speedBasicDecimal l_angle l_otherAngle)
  (if (or (and l_speedBasicDecimal (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicDecimal) (not (JR.instanceOf l_speedBasicDecimal 'BasicDecimal)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this PreciseConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let (l_mathUtil l_velocityProperties)
    (cl-block jreturn
        (setf l_mathUtil (MathUtil.jm_getInstance_0))
        (setf l_velocityProperties (jm_getVelocityProperties_0 this))
        (setf (JR.lexicalField this 'f_accumulatedX) (JR.i32 (JR.i64 (+ (JR.i64 (JR.lexicalField this 'f_accumulatedX)) (jm_getUnscaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties))))))
        (setf (JR.lexicalField this 'f_accumulatedY) (JR.i32 (JR.i64 (+ (JR.i64 (JR.lexicalField this 'f_accumulatedY)) (jm_getUnscaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties))))))
        (setf (JR.lexicalField this 'f_accumulatedZ) (JR.i32 (JR.i64 (+ (JR.i64 (JR.lexicalField this 'f_accumulatedZ)) (jm_getUnscaled_0 (jm_getVelocityZBasicDecimalP_0 l_velocityProperties))))))
        (jm_moveDXYZ_3 l_layer (JR.idiv (JR.lexicalField this 'f_accumulatedX) (JR.lexicalField this 'f_factorValue)) (JR.idiv (JR.lexicalField this 'f_accumulatedY) (JR.lexicalField this 'f_factorValue)) (JR.idiv (JR.lexicalField this 'f_accumulatedZ) (JR.lexicalField this 'f_factorValue)))
        (if (> (jm_abs_1 l_mathUtil (JR.lexicalField this 'f_accumulatedX)) (JR.lexicalField this 'f_factorValue))
            (progn
            (setf (JR.lexicalField this 'f_accumulatedX) 0)))
        (if (> (jm_abs_1 l_mathUtil (JR.lexicalField this 'f_accumulatedY)) (JR.lexicalField this 'f_factorValue))
            (progn
            (setf (JR.lexicalField this 'f_accumulatedY) 0)))
        (if (> (jm_abs_1 l_mathUtil (JR.lexicalField this 'f_accumulatedZ)) (JR.lexicalField this 'f_factorValue))
            (progn
            (setf (JR.lexicalField this 'f_accumulatedZ) 0)))))))
(JR.inheritStatics "PreciseConstantVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "PreciseConstantVelocityMovement" "org.allbinary.physics.movement")

