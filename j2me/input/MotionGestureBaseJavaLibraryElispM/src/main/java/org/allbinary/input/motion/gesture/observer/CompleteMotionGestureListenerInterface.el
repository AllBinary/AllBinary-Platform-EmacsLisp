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

(defclass CompleteMotionGestureListenerInterface (JObject)
  ())

(defun CompleteMotionGestureListenerInterface.jnew_0 ()
  (let ((this (make-instance 'CompleteMotionGestureListenerInterface)))
    (CompleteMotionGestureListenerInterface.jinit_0 this)
    this))

(defun CompleteMotionGestureListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onMotionGestureCompleted_1) (cl-defgeneric jm_onMotionGestureCompleted_1 (this p1)))
(cl-defmethod jm_onMotionGestureCompleted_1 ((this CompleteMotionGestureListenerInterface) l_list)
  (JR.throw (JR.newException "AbstractMethodError" "onMotionGestureCompleted")))


(JR.classPackage "CompleteMotionGestureListenerInterface" "org.allbinary.input.motion.gesture.observer")

