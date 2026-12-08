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
;;;; package org.allbinary.game.input

(defclass PlayerGameInput (GameInput)
  ((f_gameInputStrings :initform nil)
   (f_playerInputId :initform 0)))

(JR.registerInterfaces (quote PlayerGameInput) (quote (GameKeyEventListenerInterface )))

    
(defun PlayerGameInput.jnew_3 (l_gameKeyEventList l_removalGameKeyEventList l_playerInputId)
  (let ((this (make-instance 'PlayerGameInput)))
    (PlayerGameInput.jinit_3 this l_gameKeyEventList l_removalGameKeyEventList l_playerInputId)
    this))

(defun PlayerGameInput.jinit_3 (this l_gameKeyEventList l_removalGameKeyEventList l_playerInputId)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameInput" 2 this l_gameKeyEventList l_removalGameKeyEventList)
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_playerInputId) l_playerInputId)))
  this)

    
(unless (fboundp 'jm_onPressGameKeyEvent_1) (cl-defgeneric jm_onPressGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onPressGameKeyEvent_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 this l_gameKeyEvent)
        (jm_addForRemoval_1 this l_gameKeyEvent))))

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 this l_gameKeyEvent))))

    
(unless (fboundp 'jm_onDownKeyEvent_1) (cl-defgeneric jm_onDownKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownKeyEvent_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 this l_gameKeyEvent)
        (jm_addForRemoval_1 this l_gameKeyEvent))))

    
(unless (fboundp 'jm_onDownKey_1) (cl-defgeneric jm_onDownKey_1 (this p1)))
(cl-defmethod jm_onDownKey_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_START_LABEL)) (jm_toString_0 l_gameKeyEvent))) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ON_DOWN_GAME_KEY)))))

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn
        (jm_addForRemoval_1 this l_gameKeyEvent))))

    
(unless (fboundp 'jm_onUpKeyEvent_1) (cl-defgeneric jm_onUpKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpKeyEvent_1 ((this PlayerGameInput) l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this PlayerGameInput) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_getPlayerInputId_0) (cl-defgeneric jm_getPlayerInputId_0 (this)))
(cl-defmethod jm_getPlayerInputId_0 ((this PlayerGameInput))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerInputId)))))
(JR.inheritStatics "PlayerGameInput" "GameInput")
(JR.inheritStatics "PlayerGameInput" "GameKeyEventListenerInterface")


(JR.classPackage "PlayerGameInput" "org.allbinary.game.input")

