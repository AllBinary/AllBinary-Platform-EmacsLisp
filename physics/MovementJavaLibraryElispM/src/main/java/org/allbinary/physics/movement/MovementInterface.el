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

(defclass MovementInterface (JObject)
  ())

(defun MovementInterface.jnew_0 ()
  (let ((this (make-instance 'MovementInterface)))
    (MovementInterface.jinit_0 this)
    this))

(defun MovementInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_init_3) (cl-defgeneric jm_init_3 (this p1 p2 p3)))
(cl-defmethod jm_init_3 ((this MovementInterface) l_speedBasicDecimal l_angle l_otherAngle)
  (JR.throw (JR.newException "AbstractMethodError" "init")))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this MovementInterface) l_layer)
  (JR.throw (JR.newException "AbstractMethodError" "process")))

    
(unless (fboundp 'jm_stop_0) (cl-defgeneric jm_stop_0 (this)))
(cl-defmethod jm_stop_0 ((this MovementInterface))
  (JR.throw (JR.newException "AbstractMethodError" "stop")))


(JR.classPackage "MovementInterface" "org.allbinary.physics.movement")

