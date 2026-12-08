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
;;;; package org.allbinary.game.physics.velocity

(defclass VelocityInterfaceCompositeInterface (JObject)
  ())

(defun VelocityInterfaceCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'VelocityInterfaceCompositeInterface)))
    (VelocityInterfaceCompositeInterface.jinit_0 this)
    this))

(defun VelocityInterfaceCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getVelocityProperties_0) (cl-defgeneric jm_getVelocityProperties_0 (this)))
(cl-defmethod jm_getVelocityProperties_0 ((this VelocityInterfaceCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getVelocityProperties")))


(JR.classPackage "VelocityInterfaceCompositeInterface" "org.allbinary.game.physics.velocity")

