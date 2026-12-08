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
;;;; package org.allbinary.android.input.motion

(defclass TrackballGameInputMotionEventProcessor (MotionEventProcessor)
  ((f_logUtil :initform nil)
   (f_listener :initform nil)
   (f_commonStrings :initform nil)))

(defvar TrackballGameInputMotionEventProcessor.jcell_PROCESSOR :jnone)
(defun TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR ()
  (when (eq TrackballGameInputMotionEventProcessor.jcell_PROCESSOR :jnone) (setq TrackballGameInputMotionEventProcessor.jcell_PROCESSOR nil) (setq TrackballGameInputMotionEventProcessor.jcell_PROCESSOR (TrackballGameInputMotionEventProcessor.jnew_0)))
  TrackballGameInputMotionEventProcessor.jcell_PROCESSOR)
(defun TrackballGameInputMotionEventProcessor.jset_PROCESSOR (value) (setq TrackballGameInputMotionEventProcessor.jcell_PROCESSOR value))
(gv-define-simple-setter TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR TrackballGameInputMotionEventProcessor.jset_PROCESSOR)

    
(defun TrackballGameInputMotionEventProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrackballGameInputMotionEventProcessor.jstatic_PROCESSOR)))))

    
(defun TrackballGameInputMotionEventProcessor.jnew_0 ()
  (let ((this (make-instance 'TrackballGameInputMotionEventProcessor)))
    (TrackballGameInputMotionEventProcessor.jinit_0 this)
    this))

(defun TrackballGameInputMotionEventProcessor.jinit_0 (this)
  (JR.superInit "MotionEventProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_listener) (SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this TrackballGameInputMotionEventProcessor) l_motionEvent)
  (let (l_x l_y)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_x (jm_getX_0 l_motionEvent))
            (setf l_y (jm_getY_0 l_motionEvent))
            (if (< l_x 0.0)
                (progn
                (jm_onCompleteMotionGestureInputEvent_1 (JR.lexicalField this 'f_listener) (LeftTrackballInputToGameKeyEventAction.jm_getInstance_0)))
                (if (> l_x 0.0)
                (progn
                (jm_onCompleteMotionGestureInputEvent_1 (JR.lexicalField this 'f_listener) (RightTrackballInputToGameKeyEventAction.jm_getInstance_0)))))
            (if (< l_y 0.0)
                (progn
                (jm_onCompleteMotionGestureInputEvent_1 (JR.lexicalField this 'f_listener) (UpTrackballInputToGameKeyEventAction.jm_getInstance_0)))
                (if (> l_y 0.0)
                (progn
                (jm_onCompleteMotionGestureInputEvent_1 (JR.lexicalField this 'f_listener) (DownTrackballInputToGameKeyEventAction.jm_getInstance_0)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "TrackballGameInputMotionEventProcessor" "MotionEventProcessor")


(JR.classPackage "TrackballGameInputMotionEventProcessor" "org.allbinary.android.input.motion")

