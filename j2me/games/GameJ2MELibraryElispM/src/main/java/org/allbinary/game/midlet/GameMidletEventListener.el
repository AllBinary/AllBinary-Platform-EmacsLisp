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
;;;; package org.allbinary.game.midlet

(defclass GameMidletEventListener (JObject)
  ())

(JR.registerInterfaces (quote GameMidletEventListener) (quote (EventListenerInterface )))

(defun GameMidletEventListener.jnew_0 ()
  (let ((this (make-instance 'GameMidletEventListener)))
    (GameMidletEventListener.jinit_0 this)
    this))

(defun GameMidletEventListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onGameEnd_1) (cl-defgeneric jm_onGameEnd_1 (this p1)))
(cl-defmethod jm_onGameEnd_1 ((this GameMidletEventListener) l_eventObject)
  (JR.throw (JR.newException "AbstractMethodError" "onGameEnd")))
(JR.inheritStatics "GameMidletEventListener" "EventListenerInterface")


(JR.classPackage "GameMidletEventListener" "org.allbinary.game.midlet")

