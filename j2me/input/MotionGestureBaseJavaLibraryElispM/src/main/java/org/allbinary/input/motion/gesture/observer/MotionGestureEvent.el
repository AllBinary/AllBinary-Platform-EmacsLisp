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

(defclass MotionGestureEvent (AllBinaryEventObject)
  ((f_motionGesture :initform nil)
   (f_id :initform 0)
   (f_previousPoint :initform nil)
   (f_currentPoint :initform nil)
   (f_commonLabels :initform nil)))

(defvar MotionGestureEvent.jcell_PREVIOUS :jnone)
(defun MotionGestureEvent.jstatic_PREVIOUS ()
  (when (eq MotionGestureEvent.jcell_PREVIOUS :jnone) (setq MotionGestureEvent.jcell_PREVIOUS nil) (setq MotionGestureEvent.jcell_PREVIOUS " Previous: "))
  MotionGestureEvent.jcell_PREVIOUS)
(defun MotionGestureEvent.jset_PREVIOUS (value) (setq MotionGestureEvent.jcell_PREVIOUS value))
(gv-define-simple-setter MotionGestureEvent.jstatic_PREVIOUS MotionGestureEvent.jset_PREVIOUS)

(defvar MotionGestureEvent.jcell_HASHCODE :jnone)
(defun MotionGestureEvent.jstatic_HASHCODE ()
  (when (eq MotionGestureEvent.jcell_HASHCODE :jnone) (setq MotionGestureEvent.jcell_HASHCODE nil) (setq MotionGestureEvent.jcell_HASHCODE " hashcode: "))
  MotionGestureEvent.jcell_HASHCODE)
(defun MotionGestureEvent.jset_HASHCODE (value) (setq MotionGestureEvent.jcell_HASHCODE value))
(gv-define-simple-setter MotionGestureEvent.jstatic_HASHCODE MotionGestureEvent.jset_HASHCODE)

    
(defun MotionGestureEvent.jnew_3 (l_source l_id l_motionGesture)
  (let ((this (make-instance 'MotionGestureEvent)))
    (MotionGestureEvent.jinit_3 this l_source l_id l_motionGesture)
    this))

(defun MotionGestureEvent.jinit_3 (this l_source l_id l_motionGesture)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_source)
    (setf (slot-value this 'f_motionGesture) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION))
    
    (setf (slot-value this 'f_previousPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_currentPoint) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
    (setf (slot-value this 'f_commonLabels) (CommonLabels.jm_getInstance_0)) nil)
        (setf (JR.lexicalField this 'f_id) l_id)
        (jm_setMotionGesture_1 this l_motionGesture)))
  this)

    
(unless (fboundp 'jm_getMotionGesture_0) (cl-defgeneric jm_getMotionGesture_0 (this)))
(cl-defmethod jm_getMotionGesture_0 ((this MotionGestureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGesture)))))

    
(unless (fboundp 'jm_setMotionGesture_1) (cl-defgeneric jm_setMotionGesture_1 (this p1)))
(cl-defmethod jm_setMotionGesture_1 ((this MotionGestureEvent) l_motionGesture)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionGesture) l_motionGesture))))

    
(unless (fboundp 'jm_getPreviousPoint_0) (cl-defgeneric jm_getPreviousPoint_0 (this)))
(cl-defmethod jm_getPreviousPoint_0 ((this MotionGestureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_previousPoint)))))

    
(unless (fboundp 'jm_setPreviousPoint_1) (cl-defgeneric jm_setPreviousPoint_1 (this p1)))
(cl-defmethod jm_setPreviousPoint_1 ((this MotionGestureEvent) l_previousPoint)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_previousPoint) l_previousPoint))))

    
(unless (fboundp 'jm_getCurrentPoint_0) (cl-defgeneric jm_getCurrentPoint_0 (this)))
(cl-defmethod jm_getCurrentPoint_0 ((this MotionGestureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentPoint)))))

    
(unless (fboundp 'jm_setCurrentPoint_1) (cl-defgeneric jm_setCurrentPoint_1 (this p1)))
(cl-defmethod jm_setCurrentPoint_1 ((this MotionGestureEvent) l_currentPoint)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentPoint) l_currentPoint))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this MotionGestureEvent))
  (let (l_stringBuffer l_stringUtil)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_motionGesture)))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_commonLabels) 'f_CURRENT))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_currentPoint)))
        (jm_append_1 l_stringBuffer (MotionGestureEvent.jstatic_PREVIOUS))
        (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (JR.lexicalField this 'f_previousPoint)))
        (jm_append_1 l_stringBuffer (MotionGestureEvent.jstatic_HASHCODE))
        (jm_appendint_1 l_stringBuffer (jm_hashCode_1 (TsUtil.jm_getInstance_0) this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this MotionGestureEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_id)))))
(JR.inheritStatics "MotionGestureEvent" "AllBinaryEventObject")


(JR.classPackage "MotionGestureEvent" "org.allbinary.input.motion.gesture.observer")

