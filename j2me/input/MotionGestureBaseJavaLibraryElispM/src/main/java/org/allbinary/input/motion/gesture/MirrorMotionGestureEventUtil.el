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

(defclass MirrorMotionGestureEventUtil (JObject)
  ((f_motionEventCircularPool :initform nil)))

(defvar MirrorMotionGestureEventUtil.jcell_instance :jnone)
(defun MirrorMotionGestureEventUtil.jstatic_instance ()
  (when (eq MirrorMotionGestureEventUtil.jcell_instance :jnone) (setq MirrorMotionGestureEventUtil.jcell_instance nil) (setq MirrorMotionGestureEventUtil.jcell_instance (MirrorMotionGestureEventUtil.jnew_0)))
  MirrorMotionGestureEventUtil.jcell_instance)
(defun MirrorMotionGestureEventUtil.jset_instance (value) (setq MirrorMotionGestureEventUtil.jcell_instance value))
(gv-define-simple-setter MirrorMotionGestureEventUtil.jstatic_instance MirrorMotionGestureEventUtil.jset_instance)

    
(defun MirrorMotionGestureEventUtil.jnew_0 ()
  (let ((this (make-instance 'MirrorMotionGestureEventUtil)))
    (MirrorMotionGestureEventUtil.jinit_0 this)
    this))

(defun MirrorMotionGestureEventUtil.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionEventCircularPool) (MotionEventCircularPool.jm_createPool_1 (Integer.jstatic_MAX_VALUE)))))
  this)

    
(unless (fboundp 'jm_mirrorVerticle_2) (cl-defgeneric jm_mirrorVerticle_2 (this p1 p2)))
(cl-defmethod jm_mirrorVerticle_2 ((this MirrorMotionGestureEventUtil) l_motionGestureEvent l_halfWidth)
  (let (l_event l_previousNewX l_currentNewX l_pointFactory l_mirroredPreviousPoint l_mirroredCurrentPoint)
    (cl-block jreturn
        (setf l_event (jm_getInstance_1 (JR.lexicalField this 'f_motionEventCircularPool) (jm_getMotionGesture_0 l_motionGestureEvent)))
        (setf l_previousNewX (jm_getNewX_2 this (jm_getX_0 (jm_getPreviousPoint_0 l_motionGestureEvent)) l_halfWidth))
        (setf l_currentNewX (jm_getNewX_2 this (jm_getX_0 (jm_getCurrentPoint_0 l_motionGestureEvent)) l_halfWidth))
        (setf l_pointFactory (PointFactory.jm_getInstance_0))
        (setf l_mirroredPreviousPoint (jm_createXY_2 l_pointFactory l_previousNewX (jm_getY_0 (jm_getPreviousPoint_0 l_motionGestureEvent))))
        (setf l_mirroredCurrentPoint (jm_createXY_2 l_pointFactory l_currentNewX (jm_getY_0 (jm_getCurrentPoint_0 l_motionGestureEvent))))
        (jm_setPreviousPoint_1 l_event l_mirroredPreviousPoint)
        (jm_setCurrentPoint_1 l_event l_mirroredCurrentPoint)
        (cl-return-from jreturn l_event))))

    
(unless (fboundp 'jm_getNewX_2) (cl-defgeneric jm_getNewX_2 (this p1 p2)))
(cl-defmethod jm_getNewX_2 ((this MirrorMotionGestureEventUtil) l_x l_halfWidth)
  (let (l_newX)
    (cl-block jreturn
        (setf l_newX 0)
        (if (> l_x l_halfWidth)
            (progn
            (setf l_newX (JR.i32 (- l_halfWidth (JR.i32 (- l_x l_halfWidth))))))
            (progn
            (setf l_newX (JR.i32 (+ l_halfWidth (JR.i32 (- l_halfWidth l_x)))))))
        (cl-return-from jreturn l_newX))))

    
(defun MirrorMotionGestureEventUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MirrorMotionGestureEventUtil.jstatic_instance)))))


(JR.classPackage "MirrorMotionGestureEventUtil" "org.allbinary.input.motion.gesture")

