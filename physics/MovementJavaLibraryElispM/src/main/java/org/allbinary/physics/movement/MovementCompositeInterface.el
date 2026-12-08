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

(defclass MovementCompositeInterface (JObject)
  ())

(defun MovementCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'MovementCompositeInterface)))
    (MovementCompositeInterface.jinit_0 this)
    this))

(defun MovementCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMovement_0) (cl-defgeneric jm_getMovement_0 (this)))
(cl-defmethod jm_getMovement_0 ((this MovementCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMovement")))


(JR.classPackage "MovementCompositeInterface" "org.allbinary.physics.movement")

