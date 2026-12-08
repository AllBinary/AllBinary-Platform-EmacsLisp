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
;;;; package org.allbinary.game.input.event

(defclass PressGameKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote PressGameKeyEventListenerInterface) (quote (EventListenerInterface )))

(defun PressGameKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'PressGameKeyEventListenerInterface)))
    (PressGameKeyEventListenerInterface.jinit_0 this)
    this))

(defun PressGameKeyEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onPressGameKeyEvent_1) (cl-defgeneric jm_onPressGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onPressGameKeyEvent_1 ((this PressGameKeyEventListenerInterface) l_gameKeyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onPressGameKeyEvent")))
(JR.inheritStatics "PressGameKeyEventListenerInterface" "EventListenerInterface")


(JR.classPackage "PressGameKeyEventListenerInterface" "org.allbinary.game.input.event")

