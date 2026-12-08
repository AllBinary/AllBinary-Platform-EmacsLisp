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

(defclass Movement (JObject)
  ())

(JR.registerInterfaces (quote Movement) (quote (MovementInterface )))

    
(defun Movement.jnew_0 ()
  (let ((this (make-instance 'Movement)))
    (Movement.jinit_0 this)
    this))

(defun Movement.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this Movement) l_speedBasicDecimal l_angle l_otherAngle)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this Movement) l_layer)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this Movement))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "Movement" "MovementInterface")


(JR.classPackage "Movement" "org.allbinary.physics.movement")

