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

(defclass DelayedConstantVelocityMovement (BasicConstantVelocityMovement)
  ((f_timeDelayHelper :initform nil)))

    
(defun DelayedConstantVelocityMovement.jnew_2 (l_basicDecimal l_velocityProperties)
  (let ((this (make-instance 'DelayedConstantVelocityMovement)))
    (DelayedConstantVelocityMovement.jinit_2 this l_basicDecimal l_velocityProperties)
    this))

(defun DelayedConstantVelocityMovement.jinit_2 (this l_basicDecimal l_velocityProperties)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this l_basicDecimal l_velocityProperties)
    (setf (slot-value this 'f_timeDelayHelper) (TimeDelayHelper.jnew_1 60)) nil)))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this DelayedConstantVelocityMovement) l_speedBasicDecimal l_angle l_otherAngle)
  (if (or (and l_speedBasicDecimal (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicDecimal) (not (JR.instanceOf l_speedBasicDecimal 'BasicDecimal)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this DelayedConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isTime_1 (JR.lexicalField this 'f_timeDelayHelper) (slot-value (GameTickTimeDelayHelperFactory.jm_getInstance_0) 'f_startTime))
            (progn
            (JR.superCall (quote BasicConstantVelocityMovement) (function jm_process_1) this l_layer)))))))
(JR.inheritStatics "DelayedConstantVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "DelayedConstantVelocityMovement" "org.allbinary.physics.movement")

