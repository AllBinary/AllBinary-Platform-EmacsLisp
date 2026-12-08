;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(defclass PGUtil (JObject)
  ())

(defvar PGUtil.jcell_instance :jnone)
(defun PGUtil.jstatic_instance ()
  (when (eq PGUtil.jcell_instance :jnone) (setq PGUtil.jcell_instance nil) (setq PGUtil.jcell_instance (PGUtil.jnew_0)))
  PGUtil.jcell_instance)
(defun PGUtil.jset_instance (value) (setq PGUtil.jcell_instance value))
(gv-define-simple-setter PGUtil.jstatic_instance PGUtil.jset_instance)

(defun PGUtil.jnew_0 ()
  (let ((this (make-instance 'PGUtil)))
    (PGUtil.jinit_0 this)
    this))

(defun PGUtil.jinit_0 (this)
  this)

    
(defun PGUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PGUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_flattenCubicBezier_12) (cl-defgeneric jm_flattenCubicBezier_12 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12)))
(cl-defmethod jm_flattenCubicBezier_12 ((this PGUtil) l_x0 l_y0 l_x1 l_y1 l_x2 l_y2 l_x3 l_y3 l_outX l_outY l_count l_maxPoints)
  (let (l_fixedPoint l_steps l_t l_mt l_mt3 l_mt2t3 l_mtt23 l_t3 l_x l_y l_i)
    (cl-block jreturn
        (setf l_fixedPoint (FixedPoint.jm_getInstance_0))
        (setf l_steps 10)
        (progn
            (setf l_i 1)
            (cl-block jbreak (while (<= l_i l_steps)
                (cl-block jcontinue
            (setf l_t (jm_div_2 l_fixedPoint (jm_toFixed_1 l_fixedPoint (float l_i)) (jm_toFixed_1 l_fixedPoint l_steps)))
            (setf l_mt (JR.i32 (- (slot-value l_fixedPoint 'f_ONE) l_t)))
            (setf l_mt3 (jm_mul_2 l_fixedPoint (jm_mul_2 l_fixedPoint l_mt l_mt) l_mt))
            (setf l_mt2t3 (JR.i32 (* 3 (jm_mul_2 l_fixedPoint (jm_mul_2 l_fixedPoint l_mt l_mt) l_t))))
            (setf l_mtt23 (JR.i32 (* 3 (jm_mul_2 l_fixedPoint (jm_mul_2 l_fixedPoint l_mt l_t) l_t))))
            (setf l_t3 (jm_mul_2 l_fixedPoint (jm_mul_2 l_fixedPoint l_t l_t) l_t))
            (setf l_x (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_mul_2 l_fixedPoint l_mt3 l_x0) (jm_mul_2 l_fixedPoint l_mt2t3 l_x1))) (jm_mul_2 l_fixedPoint l_mtt23 l_x2))) (jm_mul_2 l_fixedPoint l_t3 l_x3))))
            (setf l_y (JR.i32 (+ (JR.i32 (+ (JR.i32 (+ (jm_mul_2 l_fixedPoint l_mt3 l_y0) (jm_mul_2 l_fixedPoint l_mt2t3 l_y1))) (jm_mul_2 l_fixedPoint l_mtt23 l_y2))) (jm_mul_2 l_fixedPoint l_t3 l_y3))))
            (if (< (aref l_count 0) l_maxPoints)
                (progn
                (setf (aref l_outX (aref l_count 0)) l_x)
                (setf (aref l_outY (aref l_count 0)) l_y)
                (setf (aref l_count 0) (JR.i32 (+ (aref l_count 0) 1))))))
                (setf l_i (JR.i32 (+ l_i 1)))))))))


(JR.classPackage "PGUtil" "org.allbinary.animation")

