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

(defclass ReleaseHelper (JObject)
  ((f_touchButtonRecognizer :initform nil)))

    
(defun ReleaseHelper.jnew_1 (l_touchButtonRecognizer)
  (let ((this (make-instance 'ReleaseHelper)))
    (ReleaseHelper.jinit_1 this l_touchButtonRecognizer)
    this))

(defun ReleaseHelper.jinit_1 (this l_touchButtonRecognizer)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchButtonRecognizer) l_touchButtonRecognizer)))
  this)

    
(unless (fboundp 'jm_release_2) (cl-defgeneric jm_release_2 (this p1 p2)))
(cl-defmethod jm_release_2 ((this ReleaseHelper) l_touchButtonInput l_deviceId)
  (let (l_nextTouchButtonInput l_gameKeyEvent l_index)
    (cl-block jreturn
        (setf l_nextTouchButtonInput nil)
        (setf l_gameKeyEvent nil)
        (progn
            (setf l_index (JR.i32 (- (jm_size_0 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton)) 1)))
            (cl-block jbreak (while (>= l_index 0)
                (cl-block jcontinue
            (setf l_nextTouchButtonInput (jm_get_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) l_index))
            (setf l_gameKeyEvent (jm_getGameKeyEvent_0 l_nextTouchButtonInput))
            (jm_fireEvent_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) l_gameKeyEvent)
            (jm_fireEvent_1 (jm_getInstanceForDevice_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent)
            (jm_removeAt_1 (slot-value (JR.lexicalField this 'f_touchButtonRecognizer) 'f_currentlyPressedTouchButtonSingleton) l_index))
                (setf l_index (JR.i32 (- l_index 1)))))))))


(JR.classPackage "ReleaseHelper" "org.allbinary.input.motion.button")

