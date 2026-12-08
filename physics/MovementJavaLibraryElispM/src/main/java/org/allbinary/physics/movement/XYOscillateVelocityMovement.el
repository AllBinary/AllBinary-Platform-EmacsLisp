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

(defclass XYOscillateVelocityMovement (BasicConstantVelocityMovement)
  ((f_oscillateMin :initform 0)
   (f_oscillateMax :initform 0)
   (f_oscillate :initform 0)
   (f_oscillatePositive :initform nil)))

    
(defun XYOscillateVelocityMovement.jnew_3 (l_speedBasicDecimal l_oscillateMin l_oscillateMax)
  (let ((this (make-instance 'XYOscillateVelocityMovement)))
    (XYOscillateVelocityMovement.jinit_3 this l_speedBasicDecimal l_oscillateMin l_oscillateMax)
    this))

(defun XYOscillateVelocityMovement.jinit_3 (this l_speedBasicDecimal l_oscillateMin l_oscillateMax)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this l_speedBasicDecimal (VelocityProperties.jnew_2 (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal)) (JR.i32 (jm_getUnscaled_0 l_speedBasicDecimal))))
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_oscillateMin) l_oscillateMin)
        (setf (JR.lexicalField this 'f_oscillateMax) l_oscillateMax)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this XYOscillateVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicConstantVelocityMovement) (function jm_process_1) this l_layer)
        (if (< (JR.lexicalField this 'f_oscillate) (JR.lexicalField this 'f_oscillateMin))
            (progn
            (setf (JR.lexicalField this 'f_oscillatePositive) t)
            (jm_addint_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 this)) 3000))
            (if (> (JR.lexicalField this 'f_oscillate) (JR.lexicalField this 'f_oscillateMax))
            (progn
            (setf (JR.lexicalField this 'f_oscillatePositive) nil)
            (jm_subtractint_1 (jm_getVelocityYBasicDecimalP_0 (jm_getVelocityProperties_0 this)) 3000))))
        (if (JR.lexicalField this 'f_oscillatePositive)
            (progn
            (setf (JR.lexicalField this 'f_oscillate) (JR.i32 (+ (JR.lexicalField this 'f_oscillate) 1)))
            (jm_addint_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 this)) 5000))
            (progn
            (setf (JR.lexicalField this 'f_oscillate) (JR.i32 (- (JR.lexicalField this 'f_oscillate) 1)))
            (jm_subtractint_1 (jm_getVelocityXBasicDecimalP_0 (jm_getVelocityProperties_0 this)) 5000)))))))
(JR.inheritStatics "XYOscillateVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "XYOscillateVelocityMovement" "org.allbinary.physics.movement")

