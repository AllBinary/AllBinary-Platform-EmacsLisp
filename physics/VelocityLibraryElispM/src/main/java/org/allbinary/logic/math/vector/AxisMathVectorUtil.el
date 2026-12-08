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
;;;; package org.allbinary.logic.math.vector

(defclass AxisMathVectorUtil (JObject)
  ((f_noDecimalTrigTable :initform nil)))

(defvar AxisMathVectorUtil.jcell_instance :jnone)
(defun AxisMathVectorUtil.jstatic_instance ()
  (when (eq AxisMathVectorUtil.jcell_instance :jnone) (setq AxisMathVectorUtil.jcell_instance nil) (setq AxisMathVectorUtil.jcell_instance (AxisMathVectorUtil.jnew_0)))
  AxisMathVectorUtil.jcell_instance)
(defun AxisMathVectorUtil.jset_instance (value) (setq AxisMathVectorUtil.jcell_instance value))
(gv-define-simple-setter AxisMathVectorUtil.jstatic_instance AxisMathVectorUtil.jset_instance)

(defun AxisMathVectorUtil.jnew_0 ()
  (let ((this (make-instance 'AxisMathVectorUtil)))
    (AxisMathVectorUtil.jinit_0 this)
    this))

(defun AxisMathVectorUtil.jinit_0 (this)
    (setf (slot-value this 'f_noDecimalTrigTable) (NoDecimalTrigTable.jm_getInstance_0))
  this)

    
(defun AxisMathVectorUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AxisMathVectorUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_calculateX_2) (cl-defgeneric jm_calculateX_2 (this p1 p2)))
(cl-defmethod jm_calculateX_2 ((this AxisMathVectorUtil) l_magnitude l_angle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (JR.i64 (* l_magnitude (jm_cos_1 (JR.lexicalField this 'f_noDecimalTrigTable) l_angle))) 10)))))

    
(unless (fboundp 'jm_calculateY_2) (cl-defgeneric jm_calculateY_2 (this p1 p2)))
(cl-defmethod jm_calculateY_2 ((this AxisMathVectorUtil) l_magnitude l_angle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (JR.i64 (* l_magnitude (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) l_angle))) 10)))))

    
(unless (fboundp 'jm_calculateZ_2) (cl-defgeneric jm_calculateZ_2 (this p1 p2)))
(cl-defmethod jm_calculateZ_2 ((this AxisMathVectorUtil) l_magnitude l_otherAngle)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (JR.i64 (* l_magnitude (jm_sin_1 (JR.lexicalField this 'f_noDecimalTrigTable) l_otherAngle))) 10)))))


(JR.classPackage "AxisMathVectorUtil" "org.allbinary.logic.math.vector")

