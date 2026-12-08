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

(defclass FrameUtil (JObject)
  ())

(defvar FrameUtil.jcell_instance :jnone)
(defun FrameUtil.jstatic_instance ()
  (when (eq FrameUtil.jcell_instance :jnone) (setq FrameUtil.jcell_instance nil) (setq FrameUtil.jcell_instance (FrameUtil.jnew_0)))
  FrameUtil.jcell_instance)
(defun FrameUtil.jset_instance (value) (setq FrameUtil.jcell_instance value))
(gv-define-simple-setter FrameUtil.jstatic_instance FrameUtil.jset_instance)

    
(defun FrameUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FrameUtil.jstatic_instance)))))

    
(defun FrameUtil.jnew_0 ()
  (let ((this (make-instance 'FrameUtil)))
    (FrameUtil.jinit_0 this)
    this))

(defun FrameUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFrameForAngle_2) (cl-defgeneric jm_getFrameForAngle_2 (this p1 p2)))
(cl-defmethod jm_getFrameForAngle_2 ((this FrameUtil) l_angle l_angleIncrement)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.idiv (jm_adjustAngleToFrameAngle_1 this (JR.i32 l_angle)) l_angleIncrement)))))

    
(unless (fboundp 'jm_getFrameAngle_2) (cl-defgeneric jm_getFrameAngle_2 (this p1 p2)))
(cl-defmethod jm_getFrameAngle_2 ((this FrameUtil) l_frame l_angleIncrement)
  (let (l_frameAngle)
    (cl-block jreturn
        (setf l_frameAngle (JR.i32 (- (JR.i32 (* l_angleIncrement l_frame)) 90)))
        (cl-return-from jreturn (jm_adjustAngleToFrameAngle_1 this l_frameAngle)))))

    
(unless (fboundp 'jm_adjustAngleToFrameAngle_1) (cl-defgeneric jm_adjustAngleToFrameAngle_1 (this p1)))
(cl-defmethod jm_adjustAngleToFrameAngle_1 ((this FrameUtil) l_currentAngle)
  (let (l_angleFactory)
    (cl-block jreturn
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (if (> l_currentAngle 359)
            (progn
            (setf l_currentAngle (JR.i32 (- l_currentAngle (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE)))))
            (cl-block jbreak (while (> l_currentAngle 359)
                    (cl-block jcontinue
                (setf l_currentAngle (JR.i32 (- l_currentAngle (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE))))))))))
        (if (< l_currentAngle 0)
            (progn
            (setf l_currentAngle (JR.i32 (+ l_currentAngle (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE)))))
            (cl-block jbreak (while (< l_currentAngle 0)
                    (cl-block jcontinue
                (setf l_currentAngle (JR.i32 (+ l_currentAngle (JR.i32 (slot-value l_angleFactory 'f_TOTAL_ANGLE))))))))))
        (cl-return-from jreturn l_currentAngle))))


(JR.classPackage "FrameUtil" "org.allbinary.math")

