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

(defclass ReleaseControlledMotionGestureListener (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_currentMotionGesture :initform nil)
   (f_isMouseGestureOccurring :initform nil)
   (f_motionGestureCollection :initform nil)
   (f_signed :initform nil)))

(JR.registerInterfaces (quote ReleaseControlledMotionGestureListener) (quote (MotionGestureEventListener )))

    
(defun ReleaseControlledMotionGestureListener.jnew_1 (l_signed)
  (let ((this (make-instance 'ReleaseControlledMotionGestureListener)))
    (ReleaseControlledMotionGestureListener.jinit_1 this l_signed)
    this))

(defun ReleaseControlledMotionGestureListener.jinit_1 (this l_signed)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_currentMotionGesture) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION))
    (setf (slot-value this 'f_isMouseGestureOccurring) nil)
    (setf (slot-value this 'f_motionGestureCollection) (BasicArrayListD.jnew_0))
    
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_signed) l_signed)))
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this ReleaseControlledMotionGestureListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this))))

    
(unless (fboundp 'jm_onUpMotionGestureEvent_1) (cl-defgeneric jm_onUpMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onUpMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onDownMotionGestureEvent_1) (cl-defgeneric jm_onDownMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onDownMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onLeftMotionGestureEvent_1) (cl-defgeneric jm_onLeftMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onLeftMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onRightMotionGestureEvent_1) (cl-defgeneric jm_onRightMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onRightMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onDiagonalDownRightMotionGestureEvent_1) (cl-defgeneric jm_onDiagonalDownRightMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onDiagonalDownRightMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onDiagonalDownLeftMotionGestureEvent_1) (cl-defgeneric jm_onDiagonalDownLeftMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onDiagonalDownLeftMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onDiagonalUpRightMotionGestureEvent_1) (cl-defgeneric jm_onDiagonalUpRightMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onDiagonalUpRightMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onDiagonalUpLeftMotionGestureEvent_1) (cl-defgeneric jm_onDiagonalUpLeftMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onDiagonalUpLeftMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onPressedMotionGestureEvent_1) (cl-defgeneric jm_onPressedMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onPressedMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_isMouseGestureOccurring) t)
        (setf (JR.lexicalField this 'f_currentMotionGesture) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION))
        (jm_onMotionGestureEvent_1 this l_ev))))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (cl-defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onScrolledMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_motionGestureEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_released_1) (cl-defgeneric jm_released_1 (this p1)))
(cl-defmethod jm_released_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_isMouseGestureOccurring) nil)
                (progn
                (cl-return-from jreturn)))
            (setf (JR.lexicalField this 'f_isMouseGestureOccurring) nil)
            (jm_onMotionGestureCompleted_1 (JR.lexicalField this 'f_signed) (JR.lexicalField this 'f_motionGestureCollection))
            (jm_clear_0 (JR.lexicalField this 'f_motionGestureCollection))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL)) (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getMotionGesture_0 l_ev)))) this "release" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this ReleaseControlledMotionGestureListener) l_ev)
  (let (l_motionGestureInput)
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_isMouseGestureOccurring) nil)
            (progn
            (cl-return-from jreturn)))
        (setf l_motionGestureInput (jm_getMotionGesture_0 l_ev))
        (if (eq l_motionGestureInput (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_PRESSED))
            (progn
            (jm_onPressedMotionGestureEvent_1 this l_ev))
            (if (eq l_motionGestureInput (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_RELEASED))
            (progn
            (jm_released_1 this l_ev))
            (progn
            (if (not (eq (JR.lexicalField this 'f_currentMotionGesture) l_motionGestureInput))
                (progn
                (setf (JR.lexicalField this 'f_currentMotionGesture) l_motionGestureInput)
                (jm_add_1 (JR.lexicalField this 'f_motionGestureCollection) (jm_getMotionGesture_0 l_ev))))))))))
(JR.inheritStatics "ReleaseControlledMotionGestureListener" "MotionGestureEventListener")


(JR.classPackage "ReleaseControlledMotionGestureListener" "org.allbinary.input.motion.gesture.observer")

