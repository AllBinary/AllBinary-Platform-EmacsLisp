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
;;;; package org.allbinary.game.physics

(defclass FrictionProperties (JObject)
  ())

    
(defun FrictionProperties.jnew_0 ()
  (let ((this (make-instance 'FrictionProperties)))
    (FrictionProperties.jinit_0 this)
    this))

(defun FrictionProperties.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_friction_2) (cl-defgeneric jm_friction_2 (this p1 p2)))
(cl-defmethod jm_friction_2 ((this FrictionProperties) l_velocityProperties l_nominator)
  (let ()
    (cl-block jreturn
        (jm_reduce_3 (DragVelocityBehavior.jstatic_instance) l_velocityProperties l_nominator (FrictionData.jm_getFrictionDenominator_0)))))


(JR.classPackage "FrictionProperties" "org.allbinary.game.physics")

