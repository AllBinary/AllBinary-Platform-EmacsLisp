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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameEventHandlerUtil (JObject)
  ())

(defun GameEventHandlerUtil.jnew_0 ()
  (let ((this (make-instance 'GameEventHandlerUtil)))
    (GameEventHandlerUtil.jinit_0 this)
    this))

(defun GameEventHandlerUtil.jinit_0 (this)
  this)

    
(defun GameEventHandlerUtil.jm_removeAllListeners_0 ()
  (let ()
    (cl-block jreturn
        (jm_removeAllListeners_0 (BasicMotionGesturesHandler.jm_getInstance_0))
        (jm_removeAllListeners_0 (GameKeyEventHandler.jm_getInstance_0))
        (jm_addListener_0 (GameInputMotionEventProcessorFactory.jm_getInstance_0)))))


(JR.classPackage "GameEventHandlerUtil" "org.allbinary.game.displayable.canvas")

