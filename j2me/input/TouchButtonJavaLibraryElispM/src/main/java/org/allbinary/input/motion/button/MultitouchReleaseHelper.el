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
;;;; package org.allbinary.input.motion.button

(defclass MultitouchReleaseHelper (ReleaseHelper)
  ())

    
(defun MultitouchReleaseHelper.jnew_1 (l_touchButtonRecognizer)
  (let ((this (make-instance 'MultitouchReleaseHelper)))
    (MultitouchReleaseHelper.jinit_1 this l_touchButtonRecognizer)
    this))

(defun MultitouchReleaseHelper.jinit_1 (this l_touchButtonRecognizer)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ReleaseHelper" 1 this l_touchButtonRecognizer) nil)))
  this)

    
(unless (fboundp 'jm_release_2) (cl-defgeneric jm_release_2 (this p1 p2)))
(cl-defmethod jm_release_2 ((this MultitouchReleaseHelper) l_touchButtonInput l_deviceId)
  (if (or (and l_touchButtonInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'TouchButtonInput) (not (JR.instanceOf l_touchButtonInput 'TouchButtonInput)))) (cl-call-next-method)
  (let (l_cancelTouchButtonInput l_nextTouchButtonInput l_gameKeyEvent l_index)
    (cl-block jreturn
        (setf l_cancelTouchButtonInput (jm_getCancel_1 (CancelTouchButtonInputFactory.jm_getInstance_0) l_touchButtonInput))
        (setf l_nextTouchButtonInput nil)
        (setf l_gameKeyEvent nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_nextTouchButtonInput (jm_get_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) l_index))
            (if (eq l_cancelTouchButtonInput l_nextTouchButtonInput)
                (progn
                (setf l_gameKeyEvent (jm_getGameKeyEvent_0 l_nextTouchButtonInput))
                (jm_fireEvent_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent)
                (jm_removeAt_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) l_index))))
                (setf l_index (JR.i32 (- l_index 1))))))))))
(JR.inheritStatics "MultitouchReleaseHelper" "ReleaseHelper")


(JR.classPackage "MultitouchReleaseHelper" "org.allbinary.input.motion.button")

