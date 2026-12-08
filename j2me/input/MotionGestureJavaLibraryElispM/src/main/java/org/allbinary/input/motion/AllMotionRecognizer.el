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

(defclass AllMotionRecognizer (MotionRecognizer)
  ((f_logUtil :initform nil)
   (f_motionGestureRecognizer :initform nil)
   (f_touchButtonProcessing :initform nil)
   (f_touchButtonRecognizer :initform nil)
   (f_id :initform 0)
   (f_lastX :initform 0)
   (f_lastY :initform 0)))

(defvar AllMotionRecognizer.jcell_index :jnone)
(defun AllMotionRecognizer.jstatic_index ()
  (when (eq AllMotionRecognizer.jcell_index :jnone) (setq AllMotionRecognizer.jcell_index 0) (setq AllMotionRecognizer.jcell_index 0))
  AllMotionRecognizer.jcell_index)
(defun AllMotionRecognizer.jset_index (value) (setq AllMotionRecognizer.jcell_index value))
(gv-define-simple-setter AllMotionRecognizer.jstatic_index AllMotionRecognizer.jset_index)

(defvar AllMotionRecognizer.jcell_pointCircularPool :jnone)
(defun AllMotionRecognizer.jstatic_pointCircularPool ()
  (when (eq AllMotionRecognizer.jcell_pointCircularPool :jnone) (setq AllMotionRecognizer.jcell_pointCircularPool nil) (setq AllMotionRecognizer.jcell_pointCircularPool (GPointCircularPool.jnew_1 40)))
  AllMotionRecognizer.jcell_pointCircularPool)
(defun AllMotionRecognizer.jset_pointCircularPool (value) (setq AllMotionRecognizer.jcell_pointCircularPool value))
(gv-define-simple-setter AllMotionRecognizer.jstatic_pointCircularPool AllMotionRecognizer.jset_pointCircularPool)

    
(defun AllMotionRecognizer.jnew_0 ()
  (let ((this (make-instance 'AllMotionRecognizer)))
    (AllMotionRecognizer.jinit_0 this)
    this))

(defun AllMotionRecognizer.jinit_0 (this)
  (JR.superInit "MotionRecognizer" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_touchButtonProcessing) nil)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_id) (prog1 (AllMotionRecognizer.jstatic_index) (setf (AllMotionRecognizer.jstatic_index) (JR.i32 (+ (AllMotionRecognizer.jstatic_index) 1)))))
        (setf (JR.lexicalField this 'f_motionGestureRecognizer) (MotionGestureRecognizer.jnew_1 (JR.lexicalField this 'f_id)))
        (setf (JR.lexicalField this 'f_touchButtonRecognizer) (TouchButtonRecognizer.jnew_0))))
  this)

    
(unless (fboundp 'jm_processStartMotionEvent_4) (cl-defgeneric jm_processStartMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processStartMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (if (jm_pressTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId)
            (progn
            (setf (JR.lexicalField this 'f_touchButtonProcessing) t)))
        (if (not (JR.lexicalField this 'f_touchButtonProcessing))
            (progn
            (setf l_point (jm_getNextInstance_0 (AllMotionRecognizer.jstatic_pointCircularPool)))
            (jm_setX_1 l_point l_x)
            (jm_setY_1 l_point l_y)
            (jm_processPressedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))))

    
(unless (fboundp 'jm_processEndMotionEvent_4) (cl-defgeneric jm_processEndMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processEndMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (if (jm_releaseTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId)
            (progn
            nil))
        (if (not (JR.lexicalField this 'f_touchButtonProcessing))
            (progn
            (setf l_point (jm_getNextInstance_0 (AllMotionRecognizer.jstatic_pointCircularPool)))
            (jm_setX_1 l_point l_x)
            (jm_setY_1 l_point l_y)
            (jm_processReleasedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers)))
        (if (JR.lexicalField this 'f_touchButtonProcessing)
            (progn
            (setf (JR.lexicalField this 'f_touchButtonProcessing) nil))))))

    
(unless (fboundp 'jm_processDraggedMotionEvent_4) (cl-defgeneric jm_processDraggedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processDraggedMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (if (JR.lexicalField this 'f_touchButtonProcessing)
            (progn
            (jm_pressTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId)))
        (if (not (JR.lexicalField this 'f_touchButtonProcessing))
            (progn
            (setf l_point (jm_getNextInstance_0 (AllMotionRecognizer.jstatic_pointCircularPool)))
            (jm_setX_1 l_point l_x)
            (jm_setY_1 l_point l_y)
            (jm_processDraggedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))))

    
(unless (fboundp 'jm_processMovedMotionEvent_4) (cl-defgeneric jm_processMovedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processMovedMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (if (or (/= l_x (JR.lexicalField this 'f_lastX)) (/= l_y (JR.lexicalField this 'f_lastY)))
            (progn
            (setf (JR.lexicalField this 'f_lastX) l_x)
            (setf (JR.lexicalField this 'f_lastY) l_y)
            (setf l_point (jm_getNextInstance_0 (AllMotionRecognizer.jstatic_pointCircularPool)))
            (jm_setX_1 l_point l_x)
            (jm_setY_1 l_point l_y)
            (jm_processMovedMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))))

    
(unless (fboundp 'jm_processScrolledMotionEvent_4) (cl-defgeneric jm_processScrolledMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processScrolledMotionEvent_4 ((this AllMotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getNextInstance_0 (AllMotionRecognizer.jstatic_pointCircularPool)))
        (jm_setX_1 l_point l_x)
        (jm_setY_1 l_point l_y)
        (jm_processScrolledMotionEvent_3 (JR.lexicalField this 'f_motionGestureRecognizer) l_point l_deviceId l_modifiers))))

    
(unless (fboundp 'jm_getMotionGestureRecognizer_0) (cl-defgeneric jm_getMotionGestureRecognizer_0 (this)))
(cl-defmethod jm_getMotionGestureRecognizer_0 ((this AllMotionRecognizer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGestureRecognizer)))))
(JR.inheritStatics "AllMotionRecognizer" "MotionRecognizer")


(JR.classPackage "AllMotionRecognizer" "org.allbinary.input.motion")

