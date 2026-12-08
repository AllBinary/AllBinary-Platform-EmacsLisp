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

(defclass DownGameKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote DownGameKeyEventListenerInterface) (quote (EventListenerInterface )))

(defun DownGameKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'DownGameKeyEventListenerInterface)))
    (DownGameKeyEventListenerInterface.jinit_0 this)
    this))

(defun DownGameKeyEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onDownGameKeyEvent_1) (cl-defgeneric jm_onDownGameKeyEvent_1 (this p1)))
(cl-defmethod jm_onDownGameKeyEvent_1 ((this DownGameKeyEventListenerInterface) l_gameKeyEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onDownGameKeyEvent")))
(JR.inheritStatics "DownGameKeyEventListenerInterface" "EventListenerInterface")


(JR.classPackage "DownGameKeyEventListenerInterface" "org.allbinary.game.input.event")

