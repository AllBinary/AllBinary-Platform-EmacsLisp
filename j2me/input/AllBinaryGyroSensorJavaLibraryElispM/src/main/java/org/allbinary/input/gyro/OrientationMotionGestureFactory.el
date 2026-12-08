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
;;;; package org.allbinary.input.gyro

(defclass OrientationMotionGestureFactory (JObject)
  ((f_LEFT :initform nil)
   (f_RIGHT :initform nil)
   (f_UP :initform nil)
   (f_DOWN :initform nil)
   (f_ROLL_LEFT :initform nil)
   (f_ROLL_RIGHT :initform nil)))

(defvar OrientationMotionGestureFactory.jcell_instance :jnone)
(defun OrientationMotionGestureFactory.jstatic_instance ()
  (when (eq OrientationMotionGestureFactory.jcell_instance :jnone) (setq OrientationMotionGestureFactory.jcell_instance nil) (setq OrientationMotionGestureFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  OrientationMotionGestureFactory.jcell_instance)
(defun OrientationMotionGestureFactory.jset_instance (value) (setq OrientationMotionGestureFactory.jcell_instance value))
(gv-define-simple-setter OrientationMotionGestureFactory.jstatic_instance OrientationMotionGestureFactory.jset_instance)

    
(defun OrientationMotionGestureFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (OrientationMotionGestureFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (OrientationMotionGestureFactory.jstatic_instance) (OrientationMotionGestureFactory.jnew_0))))
        (cl-return-from jreturn (OrientationMotionGestureFactory.jstatic_instance)))))

    
(defun OrientationMotionGestureFactory.jnew_0 ()
  (let ((this (make-instance 'OrientationMotionGestureFactory)))
    (OrientationMotionGestureFactory.jinit_0 this)
    this))

(defun OrientationMotionGestureFactory.jinit_0 (this)
    
    
    
    
    
    
  (let (l_MAX)
    (cl-block jreturn
        (setf l_MAX (slot-value (InputFactory.jm_getInstance_0) 'f_MAX))
        (setf (JR.lexicalField this 'f_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 20)) "Left Orient"))
        (setf (JR.lexicalField this 'f_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 21)) "Right Orient"))
        (setf (JR.lexicalField this 'f_UP) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 22)) "Up Orient"))
        (setf (JR.lexicalField this 'f_DOWN) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 23)) "Down Orient"))
        (setf (JR.lexicalField this 'f_ROLL_LEFT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 24)) "Roll Left"))
        (setf (JR.lexicalField this 'f_ROLL_RIGHT) (MotionGestureInput.jnew_2 (JR.i32 (- l_MAX 25)) "Roll Right"))))
  this)


(JR.classPackage "OrientationMotionGestureFactory" "org.allbinary.input.gyro")

