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

(defclass CustomGravityConstantVelocityMovement (BasicConstantVelocityMovement)
  ((f_customGravity :initform 0)
   (f_gravityUtil :initform nil)))

    
(defun CustomGravityConstantVelocityMovement.jnew_2 (l_speedBasicDecimal l_customGravity)
  (let ((this (make-instance 'CustomGravityConstantVelocityMovement)))
    (CustomGravityConstantVelocityMovement.jinit_2 this l_speedBasicDecimal l_customGravity)
    this))

(defun CustomGravityConstantVelocityMovement.jinit_2 (this l_speedBasicDecimal l_customGravity)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this l_speedBasicDecimal (VelocityProperties.jnew_2 (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal)) (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal))))
    
    (setf (slot-value this 'f_gravityUtil) (GravityUtil.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_customGravity) l_customGravity)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this CustomGravityConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let (l_velocityProperties)
    (cl-block jreturn
        (JR.superCall (quote BasicConstantVelocityMovement) (function jm_process_1) this l_layer)
        (jm_process_2 (JR.lexicalField this 'f_gravityUtil) (jm_getVelocityProperties_0 this) (JR.lexicalField this 'f_customGravity))
        (setf l_velocityProperties (jm_getVelocityProperties_0 this))
        (jm_limitMaxYForwardVelocity_0 l_velocityProperties)))))
(JR.inheritStatics "CustomGravityConstantVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "CustomGravityConstantVelocityMovement" "org.allbinary.physics.movement")

