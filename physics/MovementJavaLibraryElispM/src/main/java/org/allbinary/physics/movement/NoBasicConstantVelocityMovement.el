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

(defclass NoBasicConstantVelocityMovement (BasicConstantVelocityMovement)
  ())

    
(defun NoBasicConstantVelocityMovement.jnew_0 ()
  (let ((this (make-instance 'NoBasicConstantVelocityMovement)))
    (NoBasicConstantVelocityMovement.jinit_0 this)
    this))

(defun NoBasicConstantVelocityMovement.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicConstantVelocityMovement" 2 this (BasicDecimal.jstatic_ZERO_BIGDECIMAL) (BasicVelocityProperties.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this NoBasicConstantVelocityMovement) l_layer)
  (if (or (and l_layer (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryGameLayer) (not (JR.instanceOf l_layer 'AllBinaryGameLayer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "NoBasicConstantVelocityMovement" "BasicConstantVelocityMovement")


(JR.classPackage "NoBasicConstantVelocityMovement" "org.allbinary.physics.movement")

