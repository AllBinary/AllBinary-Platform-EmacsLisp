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

(defclass BasicGravityConstantVelocityMovement (BasicConstantVelocityMovement)
  ((f_gravityUtil :initform nil)))

    
(defun BasicGravityConstantVelocityMovement.jnew_1 (l_speedBasicDecimal)
  (let ((this (make-instance 'BasicGravityConstantVelocityMovement)))
    (BasicGravityConstantVelocityMovement.jinit_1 this l_speedBasicDecimal)
    this))

(defun BasicGravityConstantVelocityMovement.jinit_1 (this l_speedBasicDecimal)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this l_speedBasicDecimal (VelocityProperties.jnew_2 (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal)) (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal))))
    (setf (slot-value this 'f_gravityUtil) (GravityUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this BasicGravityConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicConstantVelocityMovement) (function jm_process_1) this l_layer)
        (jm_process_2 (JR.lexicalField this 'f_gravityUtil) (jm_getVelocityProperties_0 this) (slot-value (JR.lexicalField this 'f_gravityUtil) 'f_GAME_GRAVITY_VELOCITY))))))
(JR.inheritStatics "BasicGravityConstantVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "BasicGravityConstantVelocityMovement" "org.allbinary.physics.movement")

