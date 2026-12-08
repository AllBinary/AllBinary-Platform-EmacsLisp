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
;;;; package org.allbinary.game.configuration

(defclass GameSpeed (JObject)
  ())

(defvar GameSpeed.jcell_instance :jnone)
(defun GameSpeed.jstatic_instance ()
  (when (eq GameSpeed.jcell_instance :jnone) (setq GameSpeed.jcell_instance nil) (setq GameSpeed.jcell_instance (GameSpeed.jnew_0)))
  GameSpeed.jcell_instance)
(defun GameSpeed.jset_instance (value) (setq GameSpeed.jcell_instance value))
(gv-define-simple-setter GameSpeed.jstatic_instance GameSpeed.jset_instance)

(defun GameSpeed.jnew_0 ()
  (let ((this (make-instance 'GameSpeed)))
    (GameSpeed.jinit_0 this)
    this))

(defun GameSpeed.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getSpeed_0) (cl-defgeneric jm_getSpeed_0 (this)))
(cl-defmethod jm_getSpeed_0 ((this GameSpeed))
  (let (l_speedGameConfiguration)
    (cl-block jreturn
        (setf l_speedGameConfiguration (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_SPEED))
        (cl-return-from jreturn (JR.i32 (+ (JR.i32 (- (jm_intValue_0 (jm_getMaxValue_0 l_speedGameConfiguration)) (jm_intValue_0 (jm_getValue_0 l_speedGameConfiguration)))) 1))))))

    
(unless (fboundp 'jm_getDelay_0) (cl-defgeneric jm_getDelay_0 (this)))
(cl-defmethod jm_getDelay_0 ((this GameSpeed))
  (let (l_speedGameConfiguration)
    (cl-block jreturn
        (setf l_speedGameConfiguration (slot-value (GameConfigurationCentral.jm_getInstance_0) 'f_SPEED))
        (cl-return-from jreturn (JR.i32 (* 19 (JR.i32 (- (jm_intValue_0 (jm_getMaxValue_0 l_speedGameConfiguration)) (jm_intValue_0 (jm_getValue_0 l_speedGameConfiguration))))))))))

    
(defun GameSpeed.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameSpeed.jstatic_instance)))))


(JR.classPackage "GameSpeed" "org.allbinary.game.configuration")

