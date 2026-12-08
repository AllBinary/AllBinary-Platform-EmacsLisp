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

(defclass MovedMotionGesturesHandler (BasicEventHandler)
  ())

(defvar MovedMotionGesturesHandler.jcell_SINGLETON :jnone)
(defun MovedMotionGesturesHandler.jstatic_SINGLETON ()
  (when (eq MovedMotionGesturesHandler.jcell_SINGLETON :jnone) (setq MovedMotionGesturesHandler.jcell_SINGLETON nil) (setq MovedMotionGesturesHandler.jcell_SINGLETON (MovedMotionGesturesHandler.jnew_0)))
  MovedMotionGesturesHandler.jcell_SINGLETON)
(defun MovedMotionGesturesHandler.jset_SINGLETON (value) (setq MovedMotionGesturesHandler.jcell_SINGLETON value))
(gv-define-simple-setter MovedMotionGesturesHandler.jstatic_SINGLETON MovedMotionGesturesHandler.jset_SINGLETON)

    
(defun MovedMotionGesturesHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (MovedMotionGesturesHandler.jstatic_SINGLETON)))))

    
(defun MovedMotionGesturesHandler.jnew_0 ()
  (let ((this (make-instance 'MovedMotionGesturesHandler)))
    (MovedMotionGesturesHandler.jinit_0 this)
    this))

(defun MovedMotionGesturesHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this MovedMotionGesturesHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_baseMotionGestureEventListener)
    (cl-block jreturn
        (setf l_baseMotionGestureEventListener l_eventListenerInterface)
        (jm_onMotionGestureEvent_1 l_baseMotionGestureEventListener l_eventObject)))))
(JR.inheritStatics "MovedMotionGesturesHandler" "BasicEventHandler")


(JR.classPackage "MovedMotionGesturesHandler" "org.allbinary.input.motion.gesture.observer")

