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
;;;; package org.allbinary.game.physics.friction

(defclass FrictionData (JObject)
  ())

(defvar FrictionData.jcell_FRICTION_DENOMINATOR :jnone)
(defun FrictionData.jstatic_FRICTION_DENOMINATOR ()
  (when (eq FrictionData.jcell_FRICTION_DENOMINATOR :jnone) (setq FrictionData.jcell_FRICTION_DENOMINATOR 0) (setq FrictionData.jcell_FRICTION_DENOMINATOR 100))
  FrictionData.jcell_FRICTION_DENOMINATOR)
(defun FrictionData.jset_FRICTION_DENOMINATOR (value) (setq FrictionData.jcell_FRICTION_DENOMINATOR value))
(gv-define-simple-setter FrictionData.jstatic_FRICTION_DENOMINATOR FrictionData.jset_FRICTION_DENOMINATOR)

    
(defun FrictionData.jnew_0 ()
  (let ((this (make-instance 'FrictionData)))
    (FrictionData.jinit_0 this)
    this))

(defun FrictionData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FrictionData.jm_getFrictionDenominator_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FrictionData.jstatic_FRICTION_DENOMINATOR)))))


(JR.classPackage "FrictionData" "org.allbinary.game.physics.friction")

