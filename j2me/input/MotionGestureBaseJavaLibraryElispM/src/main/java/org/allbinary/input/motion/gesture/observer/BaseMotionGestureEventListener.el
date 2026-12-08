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

(defclass BaseMotionGestureEventListener (JObject)
  ())

(JR.registerInterfaces (quote BaseMotionGestureEventListener) (quote (EventListenerInterface )))

(defun BaseMotionGestureEventListener.jnew_0 ()
  (let ((this (make-instance 'BaseMotionGestureEventListener)))
    (BaseMotionGestureEventListener.jinit_0 this)
    this))

(defun BaseMotionGestureEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this BaseMotionGestureEventListener) l_motionGestureEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onMotionGestureEvent")))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (cl-defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onScrolledMotionGestureEvent_1 ((this BaseMotionGestureEventListener) l_motionGestureEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onScrolledMotionGestureEvent")))
(JR.inheritStatics "BaseMotionGestureEventListener" "EventListenerInterface")


(JR.classPackage "BaseMotionGestureEventListener" "org.allbinary.input.motion.gesture.observer")

