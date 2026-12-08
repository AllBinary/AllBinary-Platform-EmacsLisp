;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass FixedPoint (JObject)
  ((f_ONE :initform 0)))

(defvar FixedPoint.jcell_instance :jnone)
(defun FixedPoint.jstatic_instance ()
  (when (eq FixedPoint.jcell_instance :jnone) (setq FixedPoint.jcell_instance nil) (setq FixedPoint.jcell_instance (FixedPoint.jnew_0)))
  FixedPoint.jcell_instance)
(defun FixedPoint.jset_instance (value) (setq FixedPoint.jcell_instance value))
(gv-define-simple-setter FixedPoint.jstatic_instance FixedPoint.jset_instance)

(defun FixedPoint.jnew_0 ()
  (let ((this (make-instance 'FixedPoint)))
    (FixedPoint.jinit_0 this)
    this))

(defun FixedPoint.jinit_0 (this)
    (setf (slot-value this 'f_ONE) (JR.i32 (ash 1 (logand 16 31))))
  this)

    
(defun FixedPoint.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FixedPoint.jstatic_instance)))))

    
(JR.defmethod jm_toFixed_1 ((this FixedPoint) l_val)
  (JR.overload (list
    (list (lambda ( l_val) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* l_val 65536.0)))))) (list "D"))
    (list (lambda ( l_val) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (* l_val 65536.0)))))) (list "F"))) l_val))

    
    
(unless (fboundp 'jm_mul_2) (cl-defgeneric jm_mul_2 (this p1 p2)))
(cl-defmethod jm_mul_2 ((this FixedPoint) l_a l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (ash (JR.i64 (* (JR.i64 l_a) (JR.i64 l_b))) (- (logand 16 63))))))))

    
(unless (fboundp 'jm_div_2) (cl-defgeneric jm_div_2 (this p1 p2)))
(cl-defmethod jm_div_2 ((this FixedPoint) l_a l_b)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (JR.ldiv (JR.i64 (ash (JR.i64 l_a) (logand 16 63))) (JR.i64 l_b)))))))

    
(unless (fboundp 'jm_toInt_1) (cl-defgeneric jm_toInt_1 (this p1)))
(cl-defmethod jm_toInt_1 ((this FixedPoint) l_fixed)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ash l_fixed (- (logand 16 31)))))))


(JR.classPackage "FixedPoint" "org.allbinary.animation")

