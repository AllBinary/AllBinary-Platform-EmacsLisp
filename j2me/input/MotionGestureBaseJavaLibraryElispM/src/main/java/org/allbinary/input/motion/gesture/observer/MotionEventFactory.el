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

(defclass MotionEventFactory (JObject)
  ((f_source :initform nil)
   (f_id :initform 0)))

(JR.registerInterfaces (quote MotionEventFactory) (quote (AllBinaryEventObjectFactoryInterface )))

(defvar MotionEventFactory.jcell_index :jnone)
(defun MotionEventFactory.jstatic_index ()
  (when (eq MotionEventFactory.jcell_index :jnone) (setq MotionEventFactory.jcell_index 0) (setq MotionEventFactory.jcell_index 0))
  MotionEventFactory.jcell_index)
(defun MotionEventFactory.jset_index (value) (setq MotionEventFactory.jcell_index value))
(gv-define-simple-setter MotionEventFactory.jstatic_index MotionEventFactory.jset_index)

    
(defun MotionEventFactory.jnew_2 (l_source l_id)
  (let ((this (make-instance 'MotionEventFactory)))
    (MotionEventFactory.jinit_2 this l_source l_id)
    this))

(defun MotionEventFactory.jinit_2 (this l_source l_id)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_source) l_source)
        (setf (JR.lexicalField this 'f_id) l_id)
        (setf (MotionEventFactory.jstatic_index) (jm_getId_0 (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_LAST_MOTION)))))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this MotionEventFactory))
  (let (l_inputFactory l_input)
    (cl-block jreturn
        (setf l_inputFactory (InputFactory.jm_getInstance_0))
        (setf l_input (jm_getInstanceById_1 l_inputFactory (prog1 (MotionEventFactory.jstatic_index) (setf (MotionEventFactory.jstatic_index) (JR.i32 (+ (MotionEventFactory.jstatic_index) 1))))))
        (if (eq l_input (slot-value l_inputFactory 'f_NO_INPUT))
            (progn
            (cl-return-from jreturn (MotionGestureEvent.jnew_3 (JR.lexicalField this 'f_source) (JR.lexicalField this 'f_id) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION))))
            (progn
            (cl-return-from jreturn (MotionGestureEvent.jnew_3 (JR.lexicalField this 'f_source) (JR.lexicalField this 'f_id) l_input)))))))
(JR.inheritStatics "MotionEventFactory" "AllBinaryEventObjectFactoryInterface")


(JR.classPackage "MotionEventFactory" "org.allbinary.input.motion.gesture.observer")

