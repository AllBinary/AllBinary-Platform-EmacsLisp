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
;;;; package org.allbinary.game.displayable.canvas

(defclass PopupCommandFormInputProcessor (CommandFormInputProcessor)
  ())

    
(defun PopupCommandFormInputProcessor.jnew_5 (l_gameKeyEventList l_playerInputId l_gameCanvas l_form l_popupMenuInputProcessor)
  (let ((this (make-instance 'PopupCommandFormInputProcessor)))
    (PopupCommandFormInputProcessor.jinit_5 this l_gameKeyEventList l_playerInputId l_gameCanvas l_form l_popupMenuInputProcessor)
    this))

(defun PopupCommandFormInputProcessor.jinit_5 (this l_gameKeyEventList l_playerInputId l_gameCanvas l_form l_popupMenuInputProcessor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "CommandFormInputProcessor" 4 this l_gameKeyEventList l_playerInputId l_gameCanvas l_form) nil)))
  this)

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this PopupCommandFormInputProcessor) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote CommandFormInputProcessor) (function jm_processInput_1) this l_key)))))

    
(unless (fboundp 'jm_processMotionInput_1) (cl-defgeneric jm_processMotionInput_1 (this p1)))
(cl-defmethod jm_processMotionInput_1 ((this PopupCommandFormInputProcessor) l_motionGestureEvent)
  (if (or (and l_motionGestureEvent (with-no-warnings (cl-next-method-p)) (cl-find-class 'MotionGestureEvent) (not (JR.instanceOf l_motionGestureEvent 'MotionGestureEvent)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote CommandFormInputProcessor) (function jm_processMotionInput_1) this l_motionGestureEvent)))))
(JR.inheritStatics "PopupCommandFormInputProcessor" "CommandFormInputProcessor")


(JR.classPackage "PopupCommandFormInputProcessor" "org.allbinary.game.displayable.canvas")

