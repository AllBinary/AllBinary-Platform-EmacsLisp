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

(defclass UpGameKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote UpGameKeyEventListenerInterface) (quote (EventListenerInterface )))

(defun UpGameKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'UpGameKeyEventListenerInterface)))
    (UpGameKeyEventListenerInterface.jinit_0 this)
    this))

(defun UpGameKeyEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onUpGameKeyEvent_1) (cl-defgeneric jm_onUpGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onUpGameKeyEvent_1 ((this UpGameKeyEventListenerInterface) l_gameKeyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onUpGameKeyEvent")))
(JR.inheritStatics "UpGameKeyEventListenerInterface" "EventListenerInterface")


(JR.classPackage "UpGameKeyEventListenerInterface" "org.allbinary.game.input.event")

