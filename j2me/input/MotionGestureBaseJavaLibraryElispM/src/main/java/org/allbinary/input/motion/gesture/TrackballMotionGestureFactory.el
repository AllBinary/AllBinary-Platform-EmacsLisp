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
;;;; package org.allbinary.input.motion.gesture

(defclass TrackballMotionGestureFactory (JObject)
  ((f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_UP :initform nil)
   (f_DOWN :initform nil)))

(defvar TrackballMotionGestureFactory.jcell_instance :jnone)
(defun TrackballMotionGestureFactory.jstatic_instance ()
  (when (eq TrackballMotionGestureFactory.jcell_instance :jnone) (setq TrackballMotionGestureFactory.jcell_instance nil) (setq TrackballMotionGestureFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  TrackballMotionGestureFactory.jcell_instance)
(defun TrackballMotionGestureFactory.jset_instance (value) (setq TrackballMotionGestureFactory.jcell_instance value))
(gv-define-simple-setter TrackballMotionGestureFactory.jstatic_instance TrackballMotionGestureFactory.jset_instance)

    
(defun TrackballMotionGestureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (TrackballMotionGestureFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (TrackballMotionGestureFactory.jstatic_instance) (TrackballMotionGestureFactory.jnew_0))))
        (cl-return-from jreturn (TrackballMotionGestureFactory.jstatic_instance)))))

    
(defun TrackballMotionGestureFactory.jnew_0 ()
  (let ((this (make-instance 'TrackballMotionGestureFactory)))
    (TrackballMotionGestureFactory.jinit_0 this)
    this))

(defun TrackballMotionGestureFactory.jinit_0 (this)
    
    
    
    
  (let (l_MAX)
    (cl-block jreturn
        (setf l_MAX (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (setf (JR.lexicalField this 'f_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 26)) "L Trackball"))
        (setf (JR.lexicalField this 'f_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 27)) "R Trackball"))
        (setf (JR.lexicalField this 'f_UP) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 28)) "Up Trackball"))
        (setf (JR.lexicalField this 'f_DOWN) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 29)) "D Trackball"))))
  this)


(JR.classPackage "TrackballMotionGestureFactory" "org.allbinary.input.motion.gesture")

