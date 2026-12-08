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
;;;; package org.allbinary.game.input.motion.action

(defclass GameKeyFromMotionGestureEventListener (CompleteMotionGestureInputEventListener)
  ((f_logUtil :initform nil)
   (f_previousGameKeyEvent :initform nil)))

(defun GameKeyFromMotionGestureEventListener.jnew_0 ()
  (let ((this (make-instance 'GameKeyFromMotionGestureEventListener)))
    (GameKeyFromMotionGestureEventListener.jinit_0 this)
    this))

(defun GameKeyFromMotionGestureEventListener.jinit_0 (this)
  (JR.superInit "CompleteMotionGestureInputEventListener" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_previousGameKeyEvent) (GameKeyEvent.jstatic_NONE))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this GameKeyFromMotionGestureEventListener) l_eventObject)
  (if (or (and l_eventObject (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryEventObject) (not (JR.instanceOf l_eventObject 'AllBinaryEventObject)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this)))))

    
(unless (fboundp 'jm_onCompleteMotionGestureInputEvent_1) (cl-defgeneric jm_onCompleteMotionGestureInputEvent_1 (this p1)))
(cl-defmethod jm_onCompleteMotionGestureInputEvent_1 ((this GameKeyFromMotionGestureEventListener) l_completeMotionGestureInputEvent)
  (if (or (and l_completeMotionGestureInputEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'CompleteMotionGestureInputEvent) (not (JR.instanceOf l_completeMotionGestureInputEvent 'CompleteMotionGestureInputEvent)))) (cl-call-next-method)
  (let (l_gameKeyCompleteMotionGestureInputEvent l_gameKeyEvent l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKeyCompleteMotionGestureInputEvent l_completeMotionGestureInputEvent)
            (setf l_gameKeyEvent (jm_getGameKeyEvent_0 l_gameKeyCompleteMotionGestureInputEvent))
            (if (not (eq l_gameKeyEvent (JR.lexicalField this 'f_previousGameKeyEvent)))
                (progn
                (if (not (eq (JR.lexicalField this 'f_previousGameKeyEvent) (GameKeyEvent.jstatic_NONE)))
                    (progn
                    (jm_fireEvent_1 (UpGameKeyEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_previousGameKeyEvent))))
                (setf (JR.lexicalField this 'f_previousGameKeyEvent) l_gameKeyEvent)
                (if (and (not (null l_gameKeyEvent)) (not (eq l_gameKeyEvent (GameKeyEvent.jstatic_NONE))))
                    (progn
                    (jm_fireEvent_1 (DownGameKeyEventHandler.jm_getInstance_0) l_gameKeyEvent)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "onCompleteMotionGestureInputEvent" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
(JR.inheritStatics "GameKeyFromMotionGestureEventListener" "CompleteMotionGestureInputEventListener")


(JR.classPackage "GameKeyFromMotionGestureEventListener" "org.allbinary.game.input.motion.action")

