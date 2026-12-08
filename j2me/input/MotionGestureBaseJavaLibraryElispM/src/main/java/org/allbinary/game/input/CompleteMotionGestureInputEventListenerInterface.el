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
;;;; package org.allbinary.game.input

(defclass CompleteMotionGestureInputEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote CompleteMotionGestureInputEventListenerInterface) (quote (EventListenerInterface )))

(defun CompleteMotionGestureInputEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'CompleteMotionGestureInputEventListenerInterface)))
    (CompleteMotionGestureInputEventListenerInterface.jinit_0 this)
    this))

(defun CompleteMotionGestureInputEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onCompleteMotionGestureInputEvent_1) (cl-defgeneric jm_onCompleteMotionGestureInputEvent_1 (this p1)))
(cl-defmethod jm_onCompleteMotionGestureInputEvent_1 ((this CompleteMotionGestureInputEventListenerInterface) l_completeMotionGestureInputEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onCompleteMotionGestureInputEvent")))
(JR.inheritStatics "CompleteMotionGestureInputEventListenerInterface" "EventListenerInterface")


(JR.classPackage "CompleteMotionGestureInputEventListenerInterface" "org.allbinary.game.input")

