;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input

(defclass CompleteMotionGestureInputEventListener (JObject)
  ())

(JR.registerInterfaces (quote CompleteMotionGestureInputEventListener) (quote (CompleteMotionGestureInputEventListenerInterface )))

(defun CompleteMotionGestureInputEventListener.jnew_0 ()
  (let ((this (make-instance 'CompleteMotionGestureInputEventListener)))
    (CompleteMotionGestureInputEventListener.jinit_0 this)
    this))

(defun CompleteMotionGestureInputEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this CompleteMotionGestureInputEventListener) l_eventObject)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onCompleteMotionGestureInputEvent_1) (cl-defgeneric jm_onCompleteMotionGestureInputEvent_1 (this p1)))
(cl-defmethod jm_onCompleteMotionGestureInputEvent_1 ((this CompleteMotionGestureInputEventListener) l_completeMotionGestureInputEvent)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "CompleteMotionGestureInputEventListener" "CompleteMotionGestureInputEventListenerInterface")


(JR.classPackage "CompleteMotionGestureInputEventListener" "org.allbinary.game.input")

