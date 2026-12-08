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

(defclass GameKeyEventListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote GameKeyEventListenerInterface) (quote (DownGameKeyEventListenerInterface UpGameKeyEventListenerInterface PressGameKeyEventListenerInterface )))

(defun GameKeyEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'GameKeyEventListenerInterface)))
    (GameKeyEventListenerInterface.jinit_0 this)
    this))

(defun GameKeyEventListenerInterface.jinit_0 (this)
  this)
(JR.inheritStatics "GameKeyEventListenerInterface" "DownGameKeyEventListenerInterface")
(JR.inheritStatics "GameKeyEventListenerInterface" "UpGameKeyEventListenerInterface")
(JR.inheritStatics "GameKeyEventListenerInterface" "PressGameKeyEventListenerInterface")


(JR.classPackage "GameKeyEventListenerInterface" "org.allbinary.game.input.event")

