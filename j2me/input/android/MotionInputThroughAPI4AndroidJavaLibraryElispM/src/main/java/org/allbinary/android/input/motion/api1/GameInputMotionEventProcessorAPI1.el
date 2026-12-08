;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2009 AllBinary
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
;;;; package org.allbinary.android.input.motion.api1

(defclass GameInputMotionEventProcessorAPI1 (BaseGameInputMotionEventProcessor)
  ((f_logUtil :initform nil)
   (f_motionRecognizer :initform nil)))

(defvar GameInputMotionEventProcessorAPI1.jcell_instance :jnone)
(defun GameInputMotionEventProcessorAPI1.jstatic_instance ()
  (when (eq GameInputMotionEventProcessorAPI1.jcell_instance :jnone) (setq GameInputMotionEventProcessorAPI1.jcell_instance nil) (setq GameInputMotionEventProcessorAPI1.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameInputMotionEventProcessorAPI1.jcell_instance)
(defun GameInputMotionEventProcessorAPI1.jset_instance (value) (setq GameInputMotionEventProcessorAPI1.jcell_instance value))
(gv-define-simple-setter GameInputMotionEventProcessorAPI1.jstatic_instance GameInputMotionEventProcessorAPI1.jset_instance)

    
(defun GameInputMotionEventProcessorAPI1.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameInputMotionEventProcessorAPI1.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameInputMotionEventProcessorAPI1.jstatic_instance) (GameInputMotionEventProcessorAPI1.jnew_0))))
        (cl-return-from jreturn (GameInputMotionEventProcessorAPI1.jstatic_instance)))))

    
(defun GameInputMotionEventProcessorAPI1.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionEventProcessorAPI1)))
    (GameInputMotionEventProcessorAPI1.jinit_0 this)
    this))

(defun GameInputMotionEventProcessorAPI1.jinit_0 (this)
  (JR.superInit "BaseGameInputMotionEventProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_motionRecognizer) (AllMotionRecognizer.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this GameInputMotionEventProcessorAPI1) l_motionEvent)
  (let (l_x l_y l_action)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_x (JR.i32 (jm_getX_0 l_motionEvent)))
            (setf l_y (JR.i32 (jm_getY_0 l_motionEvent)))
            (setf l_action (jm_getAction_0 l_motionEvent))
            (if (= l_action (MotionEvent.jstatic_ACTION_DOWN))
                (progn
                (jm_processStartMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0))
                (if (or (= l_action (MotionEvent.jstatic_ACTION_UP)) (= l_action (MotionEvent.jstatic_ACTION_CANCEL)))
                (progn
                (jm_processEndMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0))
                (if (= l_action (MotionEvent.jstatic_ACTION_MOVE))
                (progn
                (jm_processDraggedMotionEvent_4 (JR.lexicalField this 'f_motionRecognizer) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameInputMotionEventProcessorAPI1" "BaseGameInputMotionEventProcessor")


(JR.classPackage "GameInputMotionEventProcessorAPI1" "org.allbinary.android.input.motion.api1")

