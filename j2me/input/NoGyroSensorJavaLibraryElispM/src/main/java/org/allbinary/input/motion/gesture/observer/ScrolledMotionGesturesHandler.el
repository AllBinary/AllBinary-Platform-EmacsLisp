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

(defclass ScrolledMotionGesturesHandler (BasicEventHandler)
  ())

(defvar ScrolledMotionGesturesHandler.jcell_SINGLETON :jnone)
(defun ScrolledMotionGesturesHandler.jstatic_SINGLETON ()
  (when (eq ScrolledMotionGesturesHandler.jcell_SINGLETON :jnone) (setq ScrolledMotionGesturesHandler.jcell_SINGLETON nil) (setq ScrolledMotionGesturesHandler.jcell_SINGLETON (ScrolledMotionGesturesHandler.jnew_0)))
  ScrolledMotionGesturesHandler.jcell_SINGLETON)
(defun ScrolledMotionGesturesHandler.jset_SINGLETON (value) (setq ScrolledMotionGesturesHandler.jcell_SINGLETON value))
(gv-define-simple-setter ScrolledMotionGesturesHandler.jstatic_SINGLETON ScrolledMotionGesturesHandler.jset_SINGLETON)

    
(defun ScrolledMotionGesturesHandler.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScrolledMotionGesturesHandler.jstatic_SINGLETON)))))

    
(defun ScrolledMotionGesturesHandler.jnew_0 ()
  (let ((this (make-instance 'ScrolledMotionGesturesHandler)))
    (ScrolledMotionGesturesHandler.jinit_0 this)
    this))

(defun ScrolledMotionGesturesHandler.jinit_0 (this)
  (JR.superInit "BasicEventHandler" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this ScrolledMotionGesturesHandler) l_eventObject l_eventListenerInterface)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let (l_baseMotionGestureEventListener)
    (cl-block jreturn
        (setf l_baseMotionGestureEventListener l_eventListenerInterface)
        (jm_onScrolledMotionGestureEvent_1 l_baseMotionGestureEventListener l_eventObject)))))
(JR.inheritStatics "ScrolledMotionGesturesHandler" "BasicEventHandler")


(JR.classPackage "ScrolledMotionGesturesHandler" "org.allbinary.input.motion.gesture.observer")

