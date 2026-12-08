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
;;;; package org.allbinary.logic.math

(defclass BasicDecimal (JObject)
  ((f_units :initform 0)
   (f_scaled :initform 0)
   (f_factor :initform 0)
   (f_factorValue :initform 0)))

(defvar BasicDecimal.jcell_ZERO_BIGDECIMAL :jnone)
(defun BasicDecimal.jstatic_ZERO_BIGDECIMAL ()
  (when (eq BasicDecimal.jcell_ZERO_BIGDECIMAL :jnone) (setq BasicDecimal.jcell_ZERO_BIGDECIMAL nil) (setq BasicDecimal.jcell_ZERO_BIGDECIMAL (BasicDecimal.jnew_1 0)))
  BasicDecimal.jcell_ZERO_BIGDECIMAL)
(defun BasicDecimal.jset_ZERO_BIGDECIMAL (value) (setq BasicDecimal.jcell_ZERO_BIGDECIMAL value))
(gv-define-simple-setter BasicDecimal.jstatic_ZERO_BIGDECIMAL BasicDecimal.jset_ZERO_BIGDECIMAL)

    
(defun BasicDecimal.jm_createBigDecimal_1 (l_bigDecimal)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicDecimal.jnew_1 (jm_getUnscaled_0 l_bigDecimal))))))

    
(defun BasicDecimal.jnew_1 (l_units)
  (let ((this (make-instance 'BasicDecimal)))
    (BasicDecimal.jinit_1 this l_units)
    this))

(defun BasicDecimal.jinit_1 (this l_units)
    
    
    (setf (slot-value this 'f_factor) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_FACTOR))
    (setf (slot-value this 'f_factorValue) (slot-value (ScaleFactorFactory.jm_getInstance_0) 'f_DEFAULT_SCALE_VALUE))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) l_units)
        (jm_updateScaled_0 this)))
  this)

    
(unless (fboundp 'jm_setint_1) (cl-defgeneric jm_setint_1 (this p1)))
(cl-defmethod jm_setint_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 l_value))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_setlong_1) (cl-defgeneric jm_setlong_1 (this p1)))
(cl-defmethod jm_setlong_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) l_value)
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this BasicDecimal) l_bigDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (jm_getUnscaled_0 l_bigDecimal))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_addint_1) (cl-defgeneric jm_addint_1 (this p1)))
(cl-defmethod jm_addint_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (+ (JR.lexicalField this 'f_units) (JR.i64 l_value))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_addlong_1) (cl-defgeneric jm_addlong_1 (this p1)))
(cl-defmethod jm_addlong_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (+ (JR.lexicalField this 'f_units) l_value)))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this BasicDecimal) l_bigDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (+ (JR.lexicalField this 'f_units) (jm_getUnscaled_0 l_bigDecimal))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_subtractint_1) (cl-defgeneric jm_subtractint_1 (this p1)))
(cl-defmethod jm_subtractint_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (- (JR.lexicalField this 'f_units) (JR.i64 l_value))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_subtractlong_1) (cl-defgeneric jm_subtractlong_1 (this p1)))
(cl-defmethod jm_subtractlong_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (- (JR.lexicalField this 'f_units) l_value)))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_subtract_1) (cl-defgeneric jm_subtract_1 (this p1)))
(cl-defmethod jm_subtract_1 ((this BasicDecimal) l_bigDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (- (JR.lexicalField this 'f_units) (jm_getUnscaled_0 l_bigDecimal))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_multiplyint_1) (cl-defgeneric jm_multiplyint_1 (this p1)))
(cl-defmethod jm_multiplyint_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (* (JR.lexicalField this 'f_units) (JR.i64 l_value))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_multiplylong_1) (cl-defgeneric jm_multiplylong_1 (this p1)))
(cl-defmethod jm_multiplylong_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (* (JR.lexicalField this 'f_units) l_value)))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_multiply_1) (cl-defgeneric jm_multiply_1 (this p1)))
(cl-defmethod jm_multiply_1 ((this BasicDecimal) l_bigDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.i64 (* (JR.lexicalField this 'f_units) (jm_getUnscaled_0 l_bigDecimal))))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_divideint_1) (cl-defgeneric jm_divideint_1 (this p1)))
(cl-defmethod jm_divideint_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.ldiv (JR.lexicalField this 'f_units) (JR.i64 l_value)))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_dividelong_1) (cl-defgeneric jm_dividelong_1 (this p1)))
(cl-defmethod jm_dividelong_1 ((this BasicDecimal) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.ldiv (JR.lexicalField this 'f_units) l_value))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_divide_1) (cl-defgeneric jm_divide_1 (this p1)))
(cl-defmethod jm_divide_1 ((this BasicDecimal) l_bigDecimal)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_units) (JR.ldiv (JR.lexicalField this 'f_units) (jm_getUnscaled_0 l_bigDecimal)))
        (jm_updateScaled_0 this))))

    
(unless (fboundp 'jm_getUnscaled_0) (cl-defgeneric jm_getUnscaled_0 (this)))
(cl-defmethod jm_getUnscaled_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_units)))))

    
(unless (fboundp 'jm_updateScaled_0) (cl-defgeneric jm_updateScaled_0 (this)))
(cl-defmethod jm_updateScaled_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scaled) (JR.i32 (JR.ldiv (JR.lexicalField this 'f_units) (JR.i64 (JR.lexicalField this 'f_factorValue))))))))

    
(unless (fboundp 'jm_getScaled_0) (cl-defgeneric jm_getScaled_0 (this)))
(cl-defmethod jm_getScaled_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scaled)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.str (JR.lexicalField this 'f_units))))))

    
(unless (fboundp 'jm_getScaledFactor_0) (cl-defgeneric jm_getScaledFactor_0 (this)))
(cl-defmethod jm_getScaledFactor_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_factor)))))

    
(unless (fboundp 'jm_getScaledFactorValue_0) (cl-defgeneric jm_getScaledFactorValue_0 (this)))
(cl-defmethod jm_getScaledFactorValue_0 ((this BasicDecimal))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_factorValue)))))


(JR.classPackage "BasicDecimal" "org.allbinary.logic.math")

