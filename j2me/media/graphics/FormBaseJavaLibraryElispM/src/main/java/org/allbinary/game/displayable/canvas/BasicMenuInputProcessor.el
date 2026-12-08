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

(defclass BasicMenuInputProcessor (PlayerGameInput)
  ((f_motionGestureEventList :initform nil)
   (f_canvas :initform nil)))

(JR.registerInterfaces (quote BasicMenuInputProcessor) (quote (BaseMotionGestureEventListener )))

    
(defun BasicMenuInputProcessor.jnew_3 (l_gameKeyEventList l_playerInputId l_gameCanvas)
  (let ((this (make-instance 'BasicMenuInputProcessor)))
    (BasicMenuInputProcessor.jinit_3 this l_gameKeyEventList l_playerInputId l_gameCanvas)
    this))

(defun BasicMenuInputProcessor.jinit_3 (this l_gameKeyEventList l_playerInputId l_gameCanvas)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this l_gameKeyEventList (BasicArrayListD.jnew_0) l_playerInputId)
    (setf (slot-value this 'f_motionGestureEventList) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_canvas) (NullCanvas.jstatic_NULL_CANVAS)) nil)
        (setf (JR.lexicalField this 'f_canvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_onMotionGestureEvent_1) (cl-defgeneric jm_onMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onMotionGestureEvent_1 ((this BasicMenuInputProcessor) l_motionGestureEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_motionGestureEventList) l_motionGestureEvent))))

    
(unless (fboundp 'jm_onScrolledMotionGestureEvent_1) (cl-defgeneric jm_onScrolledMotionGestureEvent_1 (this p1)))
(cl-defmethod jm_onScrolledMotionGestureEvent_1 ((this BasicMenuInputProcessor) l_motionGestureEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setCanvas_1) (cl-defgeneric jm_setCanvas_1 (this p1)))
(cl-defmethod jm_setCanvas_1 ((this BasicMenuInputProcessor) l_canvas)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_canvas) l_canvas))))

    
(unless (fboundp 'jm_getCanvas_0) (cl-defgeneric jm_getCanvas_0 (this)))
(cl-defmethod jm_getCanvas_0 ((this BasicMenuInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_canvas)))))

    
(unless (fboundp 'jm_processInputList_0) (cl-defgeneric jm_processInputList_0 (this)))
(cl-defmethod jm_processInputList_0 ((this BasicMenuInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))
(JR.inheritStatics "BasicMenuInputProcessor" "PlayerGameInput")
(JR.inheritStatics "BasicMenuInputProcessor" "BaseMotionGestureEventListener")


(JR.classPackage "BasicMenuInputProcessor" "org.allbinary.game.displayable.canvas")

