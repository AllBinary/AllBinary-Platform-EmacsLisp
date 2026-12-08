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
;;;; package org.allbinary.game.configuration.event

(defclass GameInitializedListenerInterface (JObject)
  ())

(JR.registerInterfaces (quote GameInitializedListenerInterface) (quote (EventListenerInterface )))

(defun GameInitializedListenerInterface.jnew_0 ()
  (let ((this (make-instance 'GameInitializedListenerInterface)))
    (GameInitializedListenerInterface.jinit_0 this)
    this))

(defun GameInitializedListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onGameInitialized_1) (cl-defgeneric jm_onGameInitialized_1 (this p1)))
(cl-defmethod jm_onGameInitialized_1 ((this GameInitializedListenerInterface) l_gameInitializedEvent)
  (JR.throw (JR.newException "AbstractMethodError" "onGameInitialized")))
(JR.inheritStatics "GameInitializedListenerInterface" "EventListenerInterface")


(JR.classPackage "GameInitializedListenerInterface" "org.allbinary.game.configuration.event")

