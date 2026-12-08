;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.analog

(defclass AnalogLocationInput (JObject)
  ((f_playerId :initform 0)
   (f_customGPoint :initform nil)
   (f_rz :initform 0)
   (f_rightTrigger :initform 0)
   (f_leftTrigger :initform 0)))

(defvar AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT :jnone)
(defun AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT ()
  (when (eq AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT :jnone) (setq AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT nil) (setq AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT (AnalogLocationInput.jnew_1 (JR.i32 (- 1)))))
  AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT)
(defun AnalogLocationInput.jset_NULL_ANALOG_LOCATION_INPUT (value) (setq AnalogLocationInput.jcell_NULL_ANALOG_LOCATION_INPUT value))
(gv-define-simple-setter AnalogLocationInput.jstatic_NULL_ANALOG_LOCATION_INPUT AnalogLocationInput.jset_NULL_ANALOG_LOCATION_INPUT)

    
(defun AnalogLocationInput.jnew_1 (l_playerId)
  (let ((this (make-instance 'AnalogLocationInput)))
    (AnalogLocationInput.jinit_1 this l_playerId)
    this))

(defun AnalogLocationInput.jinit_1 (this l_playerId)
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_playerId) l_playerId)
        (setf (JR.lexicalField this 'f_customGPoint) (CustomGPoint.jnew_3 0 0 0))))
  this)

    
(unless (fboundp 'jm_getPlayerId_0) (cl-defgeneric jm_getPlayerId_0 (this)))
(cl-defmethod jm_getPlayerId_0 ((this AnalogLocationInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerId)))))

    
(unless (fboundp 'jm_getCustomGPoint_0) (cl-defgeneric jm_getCustomGPoint_0 (this)))
(cl-defmethod jm_getCustomGPoint_0 ((this AnalogLocationInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_customGPoint)))))

    
(unless (fboundp 'jm_getRz_0) (cl-defgeneric jm_getRz_0 (this)))
(cl-defmethod jm_getRz_0 ((this AnalogLocationInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rz)))))

    
(unless (fboundp 'jm_setRz_1) (cl-defgeneric jm_setRz_1 (this p1)))
(cl-defmethod jm_setRz_1 ((this AnalogLocationInput) l_rz)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rz) l_rz))))

    
(unless (fboundp 'jm_getRightTrigger_0) (cl-defgeneric jm_getRightTrigger_0 (this)))
(cl-defmethod jm_getRightTrigger_0 ((this AnalogLocationInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rightTrigger)))))

    
(unless (fboundp 'jm_setRightTrigger_1) (cl-defgeneric jm_setRightTrigger_1 (this p1)))
(cl-defmethod jm_setRightTrigger_1 ((this AnalogLocationInput) l_rightTrigger)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rightTrigger) l_rightTrigger))))

    
(unless (fboundp 'jm_getLeftTrigger_0) (cl-defgeneric jm_getLeftTrigger_0 (this)))
(cl-defmethod jm_getLeftTrigger_0 ((this AnalogLocationInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_leftTrigger)))))

    
(unless (fboundp 'jm_setLeftTrigger_1) (cl-defgeneric jm_setLeftTrigger_1 (this p1)))
(cl-defmethod jm_setLeftTrigger_1 ((this AnalogLocationInput) l_leftTrigger)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_leftTrigger) l_leftTrigger))))


(JR.classPackage "AnalogLocationInput" "org.allbinary.game.input.analog")

