;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer

(defclass SensorActionFactory (JObject)
  ((f_ATTACK :initform nil)
   (f_EVADE :initform nil)))

(defvar SensorActionFactory.jcell_instance :jnone)
(defun SensorActionFactory.jstatic_instance ()
  (when (eq SensorActionFactory.jcell_instance :jnone) (setq SensorActionFactory.jcell_instance nil) (setq SensorActionFactory.jcell_instance (SensorActionFactory.jnew_0)))
  SensorActionFactory.jcell_instance)
(defun SensorActionFactory.jset_instance (value) (setq SensorActionFactory.jcell_instance value))
(gv-define-simple-setter SensorActionFactory.jstatic_instance SensorActionFactory.jset_instance)

    
(defun SensorActionFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SensorActionFactory.jstatic_instance)))))

    
(defun SensorActionFactory.jnew_0 ()
  (let ((this (make-instance 'SensorActionFactory)))
    (SensorActionFactory.jinit_0 this)
    this))

(defun SensorActionFactory.jinit_0 (this)
    (setf (slot-value this 'f_ATTACK) (SensorAction.jnew_1 "Attack"))
    (setf (slot-value this 'f_EVADE) (SensorAction.jnew_1 "Evade"))
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "SensorActionFactory" "org.allbinary.game.layer")

