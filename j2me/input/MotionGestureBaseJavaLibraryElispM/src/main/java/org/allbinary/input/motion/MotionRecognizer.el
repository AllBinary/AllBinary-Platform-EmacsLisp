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

(defclass MotionRecognizer (JObject)
  ())

(defun MotionRecognizer.jnew_0 ()
  (let ((this (make-instance 'MotionRecognizer)))
    (MotionRecognizer.jinit_0 this)
    this))

(defun MotionRecognizer.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_processStartMotionEvent_4) (cl-defgeneric jm_processStartMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processStartMotionEvent_4 ((this MotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processEndMotionEvent_4) (cl-defgeneric jm_processEndMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processEndMotionEvent_4 ((this MotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processDraggedMotionEvent_4) (cl-defgeneric jm_processDraggedMotionEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_processDraggedMotionEvent_4 ((this MotionRecognizer) l_x l_y l_deviceId l_modifiers)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "MotionRecognizer" "org.allbinary.input.motion")

