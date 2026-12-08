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

(defclass GameKeyCompleteMotionGestureInputEvent (CompleteMotionGestureInputEvent)
  ((f_gameKeyEventFactory :initform nil)
   (f_SOURCE_ID :initform 0)
   (f_gameKey :initform nil)
   (f_gameKeyEvent :initform nil)
   (f_inputToGameKeyMapping :initform nil)))

(JR.registerInterfaces (quote GameKeyCompleteMotionGestureInputEvent) (quote (GameKeyEventSourceInterface )))

    
(defun GameKeyCompleteMotionGestureInputEvent.jnew_3 (l_name l_motionGestureInput l_inputToGameKeyMapping)
  (let ((this (make-instance 'GameKeyCompleteMotionGestureInputEvent)))
    (GameKeyCompleteMotionGestureInputEvent.jinit_3 this l_name l_motionGestureInput l_inputToGameKeyMapping)
    this))

(defun GameKeyCompleteMotionGestureInputEvent.jinit_3 (this l_name l_motionGestureInput l_inputToGameKeyMapping)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CompleteMotionGestureInputEvent" 2 this l_name l_motionGestureInput)
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    (setf (slot-value this 'f_SOURCE_ID) (slot-value (JR.lexicalField this 'f_gameKeyEventFactory) 'f_MOTION_GESTURE_SOURCE_ID))
    (setf (slot-value this 'f_gameKey) (GameKey.jstatic_NULL_GAME_KEY))
    (setf (slot-value this 'f_gameKeyEvent) (GameKeyEvent.jstatic_NONE))
     nil)
        (setf (JR.lexicalField this 'f_inputToGameKeyMapping) l_inputToGameKeyMapping)
        (jm_add_1 (GameKeyCompleteMotionGestureInputEventFactory.jm_getInstance_0) this)
        (jm_update_0 this)))
  this)

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this GameKeyCompleteMotionGestureInputEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_SOURCE_ID)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameKeyCompleteMotionGestureInputEvent))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setGameKey_1 this (jm_getInstance_1 (JR.lexicalField this 'f_inputToGameKeyMapping) (jm_getId_0 (jm_getMotionGestureInput_0 this))))
            (jm_setGameKeyEvent_1 this (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) this (jm_getGameKey_0 this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setGameKeyEvent_1) (cl-defgeneric jm_setGameKeyEvent_1 (this p1)))
(cl-defmethod jm_setGameKeyEvent_1 ((this GameKeyCompleteMotionGestureInputEvent) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameKeyEvent) l_gameKeyEvent))))

    
(unless (fboundp 'jm_getGameKeyEvent_0) (cl-defgeneric jm_getGameKeyEvent_0 (this)))
(cl-defmethod jm_getGameKeyEvent_0 ((this GameKeyCompleteMotionGestureInputEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKeyEvent)))))

    
(unless (fboundp 'jm_setGameKey_1) (cl-defgeneric jm_setGameKey_1 (this p1)))
(cl-defmethod jm_setGameKey_1 ((this GameKeyCompleteMotionGestureInputEvent) l_gameKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameKey) l_gameKey))))

    
(unless (fboundp 'jm_getGameKey_0) (cl-defgeneric jm_getGameKey_0 (this)))
(cl-defmethod jm_getGameKey_0 ((this GameKeyCompleteMotionGestureInputEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKey)))))
(JR.inheritStatics "GameKeyCompleteMotionGestureInputEvent" "CompleteMotionGestureInputEvent")
(JR.inheritStatics "GameKeyCompleteMotionGestureInputEvent" "GameKeyEventSourceInterface")


(JR.classPackage "GameKeyCompleteMotionGestureInputEvent" "org.allbinary.game.input.motion.action")

