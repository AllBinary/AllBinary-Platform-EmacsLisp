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
;;;; package org.allbinary.math

(defclass DistanceUtil (JObject)
  ((f_mathUtil :initform nil)))

(defvar DistanceUtil.jcell_instance :jnone)
(defun DistanceUtil.jstatic_instance ()
  (when (eq DistanceUtil.jcell_instance :jnone) (setq DistanceUtil.jcell_instance nil) (setq DistanceUtil.jcell_instance (DistanceUtil.jnew_0)))
  DistanceUtil.jcell_instance)
(defun DistanceUtil.jset_instance (value) (setq DistanceUtil.jcell_instance value))
(gv-define-simple-setter DistanceUtil.jstatic_instance DistanceUtil.jset_instance)

(defun DistanceUtil.jnew_0 ()
  (let ((this (make-instance 'DistanceUtil)))
    (DistanceUtil.jinit_0 this)
    this))

(defun DistanceUtil.jinit_0 (this)
    (setf (slot-value this 'f_mathUtil) (MathUtil.jm_getInstance_0))
  this)

    
(defun DistanceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DistanceUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getDistance_4) (cl-defgeneric jm_getDistance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getDistance_4 ((this DistanceUtil) l_x1 l_y1 l_x2 l_y2)
  (let (l_dx l_dy)
    (cl-block jreturn
        (setf l_dx (JR.i32 (- l_x1 l_x2)))
        (setf l_dy (JR.i32 (- l_y1 l_y2)))
        (cl-return-from jreturn (jm_sqrt_1 (JR.lexicalField this 'f_mathUtil) (JR.i32 (+ (JR.i32 (* l_dx l_dx)) (JR.i32 (* l_dy l_dy)))))))))


(JR.classPackage "DistanceUtil" "org.allbinary.math")

