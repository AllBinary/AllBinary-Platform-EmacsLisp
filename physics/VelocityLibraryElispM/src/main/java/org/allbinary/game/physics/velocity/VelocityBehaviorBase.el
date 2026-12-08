;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass VelocityBehaviorBase (JObject)
  ())

(defun VelocityBehaviorBase.jnew_0 ()
  (let ((this (make-instance 'VelocityBehaviorBase)))
    (VelocityBehaviorBase.jinit_0 this)
    this))

(defun VelocityBehaviorBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_reduce_3) (cl-defgeneric jm_reduce_3 (this p1 p2 p3)))
(cl-defmethod jm_reduce_3 ((this VelocityBehaviorBase) l_velocityProperties l_nominator l_denominator)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reduceX_3) (cl-defgeneric jm_reduceX_3 (this p1 p2 p3)))
(cl-defmethod jm_reduceX_3 ((this VelocityBehaviorBase) l_velocityProperties l_nominator l_denominator)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_reduceY_3) (cl-defgeneric jm_reduceY_3 (this p1 p2 p3)))
(cl-defmethod jm_reduceY_3 ((this VelocityBehaviorBase) l_velocityProperties l_nominator l_denominator)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "VelocityBehaviorBase" "org.allbinary.game.physics.velocity")

