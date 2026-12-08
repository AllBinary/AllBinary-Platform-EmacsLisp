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
;;;; package org.allbinary.game.input.mapping

(defclass MotionInputMappingEventListener (JObject)
  ())

(JR.registerInterfaces (quote MotionInputMappingEventListener) (quote (InputMappingEventListenerInterface )))

(defun MotionInputMappingEventListener.jnew_0 ()
  (let ((this (make-instance 'MotionInputMappingEventListener)))
    (MotionInputMappingEventListener.jinit_0 this)
    this))

(defun MotionInputMappingEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this MotionInputMappingEventListener) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onInputMappingEvent_1) (cl-defgeneric jm_onInputMappingEvent_1 (this p1)))
(cl-defmethod jm_onInputMappingEvent_1 ((this MotionInputMappingEventListener) l_inputMappingEvent)
  (let ()
    (cl-block jreturn
        (jm_updateAll_0 (GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0))
        (jm_updateAll_1 (BasicTouchInputFactory.jm_getInstance_0) (jm_getInputToGameKeyMapping_0 l_inputMappingEvent)))))
(JR.inheritStatics "MotionInputMappingEventListener" "InputMappingEventListenerInterface")


(JR.classPackage "MotionInputMappingEventListener" "org.allbinary.game.input.mapping")

