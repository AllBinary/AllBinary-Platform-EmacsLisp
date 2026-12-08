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

(defclass ResolveCompleteMotionGestureListener (JObject)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote ResolveCompleteMotionGestureListener) (quote (CompleteMotionGestureListenerInterface )))

    
(defun ResolveCompleteMotionGestureListener.jnew_0 ()
  (let ((this (make-instance 'ResolveCompleteMotionGestureListener)))
    (ResolveCompleteMotionGestureListener.jinit_0 this)
    this))

(defun ResolveCompleteMotionGestureListener.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let (l_commonStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "MotionGesture to CompleteMotionGesture Reciever" this (slot-value l_commonStrings 'f_CONSTRUCTOR))
        (jm_addListener_1 (CompleteMotionGestureInputEventHandler.jm_getInstance_0) (GameKeyFromMotionGestureEventListener.jnew_0))))
  this)

    
(unless (fboundp 'jm_onMotionGestureCompleted_1) (cl-defgeneric jm_onMotionGestureCompleted_1 (this p1)))
(cl-defmethod jm_onMotionGestureCompleted_1 ((this ResolveCompleteMotionGestureListener) l_list)
  (let (l_configuration l_commandActionsList l_size l_association l_completeMotionGestureInputEvent l_index)
    (cl-block jreturn
        (setf l_configuration (MotionGestureConfigurationFactory.jm_getInstance_0))
        (setf l_commandActionsList (jm_getAssociateCommandActionsList_0 l_configuration))
        (setf l_size (jm_size_0 l_commandActionsList))
        (progn
            (setf l_index (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_association (aref (slot-value l_commandActionsList 'f_objectArray) l_index))
            (if (eq (jm_isMotionGestureArrayEquals_1 l_association l_list) t)
                (progn
                (setf l_completeMotionGestureInputEvent (jm_getCommandAction_0 l_association))
                (jm_fireEvent_1 (CompleteMotionGestureInputEventHandler.jm_getInstance_0) l_completeMotionGestureInputEvent)
                (cl-return-from jbreak))))
                (setf l_index (JR.i32 (- l_index 1)))))))))
(JR.inheritStatics "ResolveCompleteMotionGestureListener" "CompleteMotionGestureListenerInterface")


(JR.classPackage "ResolveCompleteMotionGestureListener" "org.allbinary.input.motion.gesture.observer")

