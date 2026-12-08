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
;;;; package org.allbinary.input.motion

(defclass OnlyTouchButtonRecognizer (MotionRecognizer)
  ((f_touchButtonRecognizer :initform nil)
   (f_touchButtonProcessing :initform nil)))

    
(defun OnlyTouchButtonRecognizer.jnew_0 ()
  (let ((this (make-instance 'OnlyTouchButtonRecognizer)))
    (OnlyTouchButtonRecognizer.jinit_0 this)
    this))

(defun OnlyTouchButtonRecognizer.jinit_0 (this)
  (JR.superInit "MotionRecognizer" 0 this)
    
    (setf (slot-value this 'f_touchButtonProcessing) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_touchButtonRecognizer) (TouchButtonRecognizer.jnew_0))))
  this)

    
(unless (fboundp 'jm_processStartMotionEvent_4) (cl-defgeneric jm_processStartMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processStartMotionEvent_4 ((this OnlyTouchButtonRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn
        (if (jm_pressTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId)
            (progn
            (setf (JR.lexicalField this 'f_touchButtonProcessing) t))))))

    
(unless (fboundp 'jm_processEndMotionEvent_4) (cl-defgeneric jm_processEndMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processEndMotionEvent_4 ((this OnlyTouchButtonRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_touchButtonProcessing)
            (progn
            (setf (JR.lexicalField this 'f_touchButtonProcessing) nil)))
        (if (jm_releaseTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId)
            (progn
            (cl-return-from jreturn))))))

    
(unless (fboundp 'jm_processDraggedMotionEvent_4) (cl-defgeneric jm_processDraggedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processDraggedMotionEvent_4 ((this OnlyTouchButtonRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_touchButtonProcessing)
            (progn
            (jm_pressTouchButtonInput_3 (JR.lexicalField this 'f_touchButtonRecognizer) l_x l_y l_deviceId))))))
(JR.inheritStatics "OnlyTouchButtonRecognizer" "MotionRecognizer")


(JR.classPackage "OnlyTouchButtonRecognizer" "org.allbinary.input.motion")

