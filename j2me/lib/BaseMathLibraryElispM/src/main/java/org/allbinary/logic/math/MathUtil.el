;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.math

(defclass MathUtil (JObject)
  ((f_ACCURACY :initform 0)))

(defvar MathUtil.jcell_instance :jnone)
(defun MathUtil.jstatic_instance ()
  (when (eq MathUtil.jcell_instance :jnone) (setq MathUtil.jcell_instance nil) (setq MathUtil.jcell_instance (MathUtil.jnew_0)))
  MathUtil.jcell_instance)
(defun MathUtil.jset_instance (value) (setq MathUtil.jcell_instance value))
(gv-define-simple-setter MathUtil.jstatic_instance MathUtil.jset_instance)

(defun MathUtil.jnew_0 ()
  (let ((this (make-instance 'MathUtil)))
    (MathUtil.jinit_0 this)
    this))

(defun MathUtil.jinit_0 (this)
    (setf (slot-value this 'f_ACCURACY) 100)
  this)

    
(defun MathUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MathUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getTotalDigits_1) (cl-defgeneric jm_getTotalDigits_1 (this p1)))
(cl-defmethod jm_getTotalDigits_1 ((this MathUtil) l_digits)
  (let (l_total)
    (cl-block jreturn
        (setf l_total 0)
        (cl-block jbreak (while (> l_digits 0)
                (cl-block jcontinue
            (setf l_digits (JR.idiv l_digits 10))
            (setf l_total (JR.i32 (+ l_total 1))))))
        (cl-return-from jreturn l_total))))

    
(unless (fboundp 'jm_sqrt_1) (cl-defgeneric jm_sqrt_1 (this p1)))
(cl-defmethod jm_sqrt_1 ((this MathUtil) l_value)
  (let (l_accumulated l_result)
    (cl-block jreturn
        (if (<= l_value 1)
            (progn
            (cl-return-from jreturn l_value)))
        (setf l_accumulated (ash l_value (- (logand 1 31))))
        (setf l_result (ash (JR.i32 (+ l_accumulated (JR.idiv l_value l_accumulated))) (- (logand 1 31))))
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_accumulated l_result)
            (setf l_result (ash (JR.i32 (+ l_accumulated (JR.idiv l_value l_accumulated))) (- (logand 1 31)))))
                (unless (> l_accumulated l_result) (cl-return-from jbreak))))
        (cl-return-from jreturn l_accumulated))))

    
(unless (fboundp 'jm_sqrtd_1) (cl-defgeneric jm_sqrtd_1 (this p1)))
(cl-defmethod jm_sqrtd_1 ((this MathUtil) l_x)
  (let (l_result l_index)
    (cl-block jreturn
        (if (= l_x 0)
            (progn
            (cl-return-from jreturn (float 0.0))))
        (if (< l_x 0)
            (progn
            (cl-return-from jreturn (float (- 1.0)))))
        (setf l_result (float l_x))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_ACCURACY))
                (cl-block jcontinue
            (setf l_result (/ (+ l_result (/ (float l_x) l_result)) 2.0)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_result))))

    
(unless (fboundp 'jm_abs_1) (cl-defgeneric jm_abs_1 (this p1)))
(cl-defmethod jm_abs_1 ((this MathUtil) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (< l_value 0) (JR.i32 (- l_value)) l_value)))))

    
(unless (fboundp 'jm_abslong_1) (cl-defgeneric jm_abslong_1 (this p1)))
(cl-defmethod jm_abslong_1 ((this MathUtil) l_value)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (< l_value 0) (JR.i64 (- l_value)) l_value)))))

    
(unless (fboundp 'jm_min_2) (cl-defgeneric jm_min_2 (this p1 p2)))
(cl-defmethod jm_min_2 ((this MathUtil) l_value l_value2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (<= l_value l_value2) l_value l_value2)))))

    
(unless (fboundp 'jm_max_2) (cl-defgeneric jm_max_2 (this p1 p2)))
(cl-defmethod jm_max_2 ((this MathUtil) l_value l_value2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (if (>= l_value l_value2) l_value l_value2)))))


(JR.classPackage "MathUtil" "org.allbinary.logic.math")

