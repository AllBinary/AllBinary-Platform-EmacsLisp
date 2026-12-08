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

(defclass NullCompleteMotionGestureReceiver (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote NullCompleteMotionGestureReceiver) (quote (CompleteMotionGestureListenerInterface )))

    
(defun NullCompleteMotionGestureReceiver.jnew_0 ()
  (let ((this (make-instance 'NullCompleteMotionGestureReceiver)))
    (NullCompleteMotionGestureReceiver.jinit_0 this)
    this))

(defun NullCompleteMotionGestureReceiver.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Null Gesture Reciever" this (slot-value l_commonStrings 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_onMotionGestureCompleted_1) (cl-defgeneric jm_onMotionGestureCompleted_1 (this p1)))
(cl-defmethod jm_onMotionGestureCompleted_1 ((this NullCompleteMotionGestureReceiver) l_list)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullCompleteMotionGestureReceiver" "CompleteMotionGestureListenerInterface")


(JR.classPackage "NullCompleteMotionGestureReceiver" "org.allbinary.input.motion.gesture.observer")

