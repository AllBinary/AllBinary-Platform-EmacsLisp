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
;;;; package org.allbinary.android.input.motion.api5

(defclass GameInputMotionEventProcessorAPI5 (BaseGameInputMotionEventProcessor)
  ((f_logUtil :initform nil)
   (f_displayInfo :initform nil)
   (f_motionRecognizerArray :initform nil)
   (f_TOTAL_MINUS_ONE :initform 0)))

(defvar GameInputMotionEventProcessorAPI5.jcell_instance :jnone)
(defun GameInputMotionEventProcessorAPI5.jstatic_instance ()
  (when (eq GameInputMotionEventProcessorAPI5.jcell_instance :jnone) (setq GameInputMotionEventProcessorAPI5.jcell_instance nil) (setq GameInputMotionEventProcessorAPI5.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameInputMotionEventProcessorAPI5.jcell_instance)
(defun GameInputMotionEventProcessorAPI5.jset_instance (value) (setq GameInputMotionEventProcessorAPI5.jcell_instance value))
(gv-define-simple-setter GameInputMotionEventProcessorAPI5.jstatic_instance GameInputMotionEventProcessorAPI5.jset_instance)

    
(defun GameInputMotionEventProcessorAPI5.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameInputMotionEventProcessorAPI5.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameInputMotionEventProcessorAPI5.jstatic_instance) (GameInputMotionEventProcessorAPI5.jnew_0))))
        (cl-return-from jreturn (GameInputMotionEventProcessorAPI5.jstatic_instance)))))

    
(defun GameInputMotionEventProcessorAPI5.jnew_0 ()
  (let ((this (make-instance 'GameInputMotionEventProcessorAPI5)))
    (GameInputMotionEventProcessorAPI5.jinit_0 this)
    this))

(defun GameInputMotionEventProcessorAPI5.jinit_0 (this)
  (JR.superInit "BaseGameInputMotionEventProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    
    
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (slot-value (GameInputMotionInfoAPI5.jm_getInstance_0) 'f_MAX_POINTERS))
        (setf (JR.lexicalField this 'f_motionRecognizerArray) (JR.newArray nil l_size))
        (setf (JR.lexicalField this 'f_TOTAL_MINUS_ONE) l_size)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_motionRecognizerArray) l_index) (AllMotionRecognizer.jnew_0)))
                (setf l_index (JR.i32 (+ l_index 1))))))))
  this)

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this GameInputMotionEventProcessorAPI5) l_pointerId)
  (let (l_message)
    (cl-block jreturn
        (if (> l_pointerId (JR.lexicalField this 'f_TOTAL_MINUS_ONE))
            (progn
            (setf l_message "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ")
            (ForcedLogUtil.jm_log_2 (JR.concat l_message (JR.str l_pointerId)) this)
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this GameInputMotionEventProcessorAPI5) l_motionEvent)
  (let (l_action l_total l_message l_totalMinusOne l_pointerId l_scalableListener l_x l_y l_pointerIndex)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_action (jm_getAction_0 l_motionEvent))
            (setf l_total (length (JR.lexicalField this 'f_motionRecognizerArray)))
            (if (> l_total (jm_getPointerCount_0 l_motionEvent))
                (progn
                (setf l_total (jm_getPointerCount_0 l_motionEvent)))
                (progn
                (setf l_message "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ")
                (ForcedLogUtil.jm_log_2 (JR.concat l_message (JR.str (jm_getPointerCount_0 l_motionEvent))) this)))
            (setf l_totalMinusOne (JR.i32 (- l_total 1)))
            (if (= l_action (MotionEvent.jstatic_ACTION_DOWN))
                (progn
                (progn
                    (setf l_pointerIndex l_totalMinusOne)
                    (cl-block jbreak (while (>= l_pointerIndex 0)
                        (cl-block jcontinue
                    (setf l_pointerId (jm_getPointerId_1 l_motionEvent l_pointerIndex))
                    (if (jm_isValid_1 this l_pointerId)
                        (progn
                        (setf l_scalableListener (jm_getScalableListener_0 (JR.lexicalField this 'f_displayInfo)))
                        (setf l_x (JR.i32 (/ (JR.i32 (- (jm_getX_1 l_motionEvent l_pointerIndex) (jm_getLeft_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (setf l_y (JR.i32 (/ (JR.i32 (- (jm_getY_1 l_motionEvent l_pointerIndex) (jm_getTop_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (jm_processStartMotionEvent_4 (aref (JR.lexicalField this 'f_motionRecognizerArray) l_pointerId) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0))))
                        (setf l_pointerIndex (JR.i32 (- l_pointerIndex 1)))))))
                (if (or (= l_action (MotionEvent.jstatic_ACTION_UP)) (= l_action (MotionEvent.jstatic_ACTION_CANCEL)))
                (progn
                (progn
                    (setf l_pointerIndex l_totalMinusOne)
                    (cl-block jbreak (while (>= l_pointerIndex 0)
                        (cl-block jcontinue
                    (setf l_pointerId (jm_getPointerId_1 l_motionEvent l_pointerIndex))
                    (if (jm_isValid_1 this l_pointerId)
                        (progn
                        (setf l_scalableListener (jm_getScalableListener_0 (JR.lexicalField this 'f_displayInfo)))
                        (setf l_x (JR.i32 (/ (JR.i32 (- (jm_getX_1 l_motionEvent l_pointerIndex) (jm_getLeft_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (setf l_y (JR.i32 (/ (JR.i32 (- (jm_getY_1 l_motionEvent l_pointerIndex) (jm_getTop_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (jm_processEndMotionEvent_4 (aref (JR.lexicalField this 'f_motionRecognizerArray) l_pointerId) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0))))
                        (setf l_pointerIndex (JR.i32 (- l_pointerIndex 1)))))))
                (if (= l_action (MotionEvent.jstatic_ACTION_MOVE))
                (progn
                (progn
                    (setf l_pointerIndex l_totalMinusOne)
                    (cl-block jbreak (while (>= l_pointerIndex 0)
                        (cl-block jcontinue
                    (setf l_pointerId (jm_getPointerId_1 l_motionEvent l_pointerIndex))
                    (if (jm_isValid_1 this l_pointerId)
                        (progn
                        (setf l_scalableListener (jm_getScalableListener_0 (JR.lexicalField this 'f_displayInfo)))
                        (setf l_x (JR.i32 (/ (JR.i32 (- (jm_getX_1 l_motionEvent l_pointerIndex) (jm_getLeft_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (setf l_y (JR.i32 (/ (JR.i32 (- (jm_getY_1 l_motionEvent l_pointerIndex) (jm_getTop_0 (JR.lexicalField this 'f_displayInfo)))) (jm_getRatio_1 l_scalableListener (jm_getRatio_0 (JR.lexicalField this 'f_displayInfo))))))
                        (jm_processDraggedMotionEvent_4 (aref (JR.lexicalField this 'f_motionRecognizerArray) l_pointerId) l_x l_y (jm_getDeviceId_0 l_motionEvent) 0))))
                        (setf l_pointerIndex (JR.i32 (- l_pointerIndex 1))))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameInputMotionEventProcessorAPI5" "BaseGameInputMotionEventProcessor")


(JR.classPackage "GameInputMotionEventProcessorAPI5" "org.allbinary.android.input.motion.api5")

