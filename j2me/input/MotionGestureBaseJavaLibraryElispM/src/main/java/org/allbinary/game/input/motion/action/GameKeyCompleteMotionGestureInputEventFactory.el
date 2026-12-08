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

(defclass GameKeyCompleteMotionGestureInputEventFactory (JObject)
  ((f_logUtil :initform nil)
   (f_eventList :initform nil)))

(defvar GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON :jnone)
(defun GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON ()
  (when (eq GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON :jnone) (setq GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON nil) (setq GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON (GameKeyCompleteMotionGestureInputEventFactory.jnew_0)))
  GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON)
(defun GameKeyCompleteMotionGestureInputEventFactory.jset_SINGLETON (value) (setq GameKeyCompleteMotionGestureInputEventFactory.jcell_SINGLETON value))
(gv-define-simple-setter GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON GameKeyCompleteMotionGestureInputEventFactory.jset_SINGLETON)

(defun GameKeyCompleteMotionGestureInputEventFactory.jnew_0 ()
  (let ((this (make-instance 'GameKeyCompleteMotionGestureInputEventFactory)))
    (GameKeyCompleteMotionGestureInputEventFactory.jinit_0 this)
    this))

(defun GameKeyCompleteMotionGestureInputEventFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_eventList) (BasicArrayListD.jnew_0))
  this)

    
(defun GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameKeyCompleteMotionGestureInputEventFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this GameKeyCompleteMotionGestureInputEventFactory) l_gameKeyCompleteMotionGestureInputEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_eventList) l_gameKeyCompleteMotionGestureInputEvent))))

    
(unless (fboundp 'jm_updateAll_0) (cl-defgeneric jm_updateAll_0 (this)))
(cl-defmethod jm_updateAll_0 ((this GameKeyCompleteMotionGestureInputEventFactory))
  (let (l_gameKeyCompleteMotionGestureInputEvent l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_size_0 (JR.lexicalField this 'f_eventList)))) this "updateAll")
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_eventList)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_gameKeyCompleteMotionGestureInputEvent (aref (slot-value (JR.lexicalField this 'f_eventList) 'f_objectArray) l_index))
            (jm_update_0 l_gameKeyCompleteMotionGestureInputEvent))
                (setf l_index (JR.i32 (- l_index 1)))))))))


(JR.classPackage "GameKeyCompleteMotionGestureInputEventFactory" "org.allbinary.game.input.motion.action")

