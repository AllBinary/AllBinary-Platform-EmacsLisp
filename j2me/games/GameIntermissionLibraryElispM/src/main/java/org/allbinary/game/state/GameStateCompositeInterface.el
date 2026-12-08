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
;;;; package org.allbinary.game.state

(defclass GameStateCompositeInterface (JObject)
  ())

(defun GameStateCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'GameStateCompositeInterface)))
    (GameStateCompositeInterface.jinit_0 this)
    this))

(defun GameStateCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this GameStateCompositeInterface) l_gameState)
  (JR.throw (JR.newException "AbstractMethodError" "setGameState")))

    
(unless (fboundp 'jm_getGameState_0) (cl-defgeneric jm_getGameState_0 (this)))
(cl-defmethod jm_getGameState_0 ((this GameStateCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGameState")))


(JR.classPackage "GameStateCompositeInterface" "org.allbinary.game.state")

