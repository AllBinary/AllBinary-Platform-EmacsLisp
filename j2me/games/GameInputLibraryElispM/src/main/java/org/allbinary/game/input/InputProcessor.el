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

(defclass InputProcessor (JObject)
  ((f_gameInputStrings :initform nil)))

(defun InputProcessor.jnew_0 ()
  (let ((this (make-instance 'InputProcessor)))
    (InputProcessor.jinit_0 this)
    this))

(defun InputProcessor.jinit_0 (this)
    (setf (slot-value this 'f_gameInputStrings) (GameInputStrings.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this InputProcessor) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyReleasedByDevice_3) (cl-defgeneric jm_keyReleasedByDevice_3 (this p1 p2 p3)))
(cl-defmethod jm_keyReleasedByDevice_3 ((this InputProcessor) l_canvas l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "InputProcessor" "org.allbinary.game.input")

