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
;;;; package org.allbinary.game.multiplayer.layer

(defclass MultiPlayerGameLayerInterface (JObject)
  ())

(defun MultiPlayerGameLayerInterface.jnew_0 ()
  (let ((this (make-instance 'MultiPlayerGameLayerInterface)))
    (MultiPlayerGameLayerInterface.jinit_0 this)
    this))

(defun MultiPlayerGameLayerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMultiplayerBehavior_0) (cl-defgeneric jm_getMultiplayerBehavior_0 (this)))
(cl-defmethod jm_getMultiplayerBehavior_0 ((this MultiPlayerGameLayerInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMultiplayerBehavior")))


(JR.classPackage "MultiPlayerGameLayerInterface" "org.allbinary.game.multiplayer.layer")

