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
;;;; package org.allbinary.game.physics.acceleration

(defclass AccelerateableInterface (JObject)
  ())

(defun AccelerateableInterface.jnew_0 ()
  (let ((this (make-instance 'AccelerateableInterface)))
    (AccelerateableInterface.jinit_0 this)
    this))

(defun AccelerateableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_accelerate_1) (cl-defgeneric jm_accelerate_1 (this p1)))
(cl-defmethod jm_accelerate_1 ((this AccelerateableInterface) l_accelerate)
  (JR.throw (JR.newException "AbstractMethodError" "accelerate")))


(JR.classPackage "AccelerateableInterface" "org.allbinary.game.physics.acceleration")

