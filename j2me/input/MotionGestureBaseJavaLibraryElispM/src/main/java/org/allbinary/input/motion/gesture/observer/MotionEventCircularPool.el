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
;;;; package org.allbinary.input.motion.gesture.observer

(defclass MotionEventCircularPool (JObject)
  ((f_MIN :initform 0)
   (f_eventPool :initform nil)))

    
(defun MotionEventCircularPool.jm_createPool_1 (l_id)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MotionEventCircularPool.jnew_1 l_id)))))

    
(defun MotionEventCircularPool.jnew_1 (l_id)
  (let ((this (make-instance 'MotionEventCircularPool)))
    (MotionEventCircularPool.jinit_1 this l_id)
    this))

(defun MotionEventCircularPool.jinit_1 (this l_id)
    (setf (slot-value this 'f_MIN) (jm_getId_0 (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_LAST_MOTION)))
    (setf (slot-value this 'f_eventPool) (AllBinaryEventCircularPool.jnew_1 (JR.i32 (- (JR.i32 (- (slot-value (InputFactory.jm_getInstance_0) 'f_MAX) 1)) (JR.lexicalField this 'f_MIN)))))
  (let ()
    (cl-block jreturn
        (jm_initAllBinaryEventCircularPool_1 (JR.lexicalField this 'f_eventPool) (MotionEventFactory.jnew_2 (JR.lexicalField this 'f_eventPool) l_id))))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this MotionEventCircularPool) l_motionGestureInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getInstance_1 (JR.lexicalField this 'f_eventPool) (JR.i32 (- (jm_getId_0 l_motionGestureInput) (JR.lexicalField this 'f_MIN))))))))


(JR.classPackage "MotionEventCircularPool" "org.allbinary.input.motion.gesture.observer")

