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
;;;; package org.allbinary.input.motion

(defclass GestureOnlyMotionRecognizer (MotionRecognizer)
  ((f_motionGestureRecognizer :initform nil)
   (f_id :initform 0)))

(defvar GestureOnlyMotionRecognizer.jcell_index :jnone)
(defun GestureOnlyMotionRecognizer.jstatic_index ()
  (when (eq GestureOnlyMotionRecognizer.jcell_index :jnone) (setq GestureOnlyMotionRecognizer.jcell_index 0) (setq GestureOnlyMotionRecognizer.jcell_index 0))
  GestureOnlyMotionRecognizer.jcell_index)
(defun GestureOnlyMotionRecognizer.jset_index (value) (setq GestureOnlyMotionRecognizer.jcell_index value))
(gv-define-simple-setter GestureOnlyMotionRecognizer.jstatic_index GestureOnlyMotionRecognizer.jset_index)

(defvar GestureOnlyMotionRecognizer.jcell_pointCircularPool :jnone)
(defun GestureOnlyMotionRecognizer.jstatic_pointCircularPool ()
  (when (eq GestureOnlyMotionRecognizer.jcell_pointCircularPool :jnone) (setq GestureOnlyMotionRecognizer.jcell_pointCircularPool nil) (setq GestureOnlyMotionRecognizer.jcell_pointCircularPool (GPointCircularPool.jnew_1 40)))
  GestureOnlyMotionRecognizer.jcell_pointCircularPool)
(defun GestureOnlyMotionRecognizer.jset_pointCircularPool (value) (setq GestureOnlyMotionRecognizer.jcell_pointCircularPool value))
(gv-define-simple-setter GestureOnlyMotionRecognizer.jstatic_pointCircularPool GestureOnlyMotionRecognizer.jset_pointCircularPool)

    
(defun GestureOnlyMotionRecognizer.jnew_0 ()
  (let ((this (make-instance 'GestureOnlyMotionRecognizer)))
    (GestureOnlyMotionRecognizer.jinit_0 this)
    this))

(defun GestureOnlyMotionRecognizer.jinit_0 (this)
  (JR.superInit "MotionRecognizer" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (prog1 (GestureOnlyMotionRecognizer.jstatic_index) (setf (GestureOnlyMotionRecognizer.jstatic_index) (JR.i32 (+ (GestureOnlyMotionRecognizer.jstatic_index) 1)))))
        (setf (JR.lexicalField this 'f_motionGestureRecognizer) (MotionGestureRecognizer.jnew_1 (JR.lexicalField this 'f_id)))))
  this)

    
(unless (fboundp 'jm_processStartMotionEvent_4) (cl-defgeneric jm_processStartMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processStartMotionEvent_4 ((this GestureOnlyMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getNextInstance_0 (GestureOnlyMotionRecognizer.jstatic_pointCircularPool)))
        (jm_setX_1 l_point l_x)
        (jm_setY_1 l_point l_y)
        (jm_processPressedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))

    
(unless (fboundp 'jm_processEndMotionEvent_4) (cl-defgeneric jm_processEndMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processEndMotionEvent_4 ((this GestureOnlyMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getNextInstance_0 (GestureOnlyMotionRecognizer.jstatic_pointCircularPool)))
        (jm_setX_1 l_point l_x)
        (jm_setY_1 l_point l_y)
        (jm_processReleasedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))

    
(unless (fboundp 'jm_processDraggedMotionEvent_4) (cl-defgeneric jm_processDraggedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processDraggedMotionEvent_4 ((this GestureOnlyMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getNextInstance_0 (GestureOnlyMotionRecognizer.jstatic_pointCircularPool)))
        (jm_setX_1 l_point l_x)
        (jm_setY_1 l_point l_y)
        (jm_processDraggedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))
(JR.inheritStatics "GestureOnlyMotionRecognizer" "MotionRecognizer")


(JR.classPackage "GestureOnlyMotionRecognizer" "org.allbinary.input.motion")

