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

(defclass PlayerGameInputCompositeInterface (JObject)
  ())

(JR.registerInterfaces (quote PlayerGameInputCompositeInterface) (quote (GameInputInterface )))

(defun PlayerGameInputCompositeInterface.jnew_0 ()
  (let ((this (make-instance 'PlayerGameInputCompositeInterface)))
    (PlayerGameInputCompositeInterface.jinit_0 this)
    this))

(defun PlayerGameInputCompositeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getPlayerGameInput_0) (cl-defgeneric jm_getPlayerGameInput_0 (this)))
(cl-defmethod jm_getPlayerGameInput_0 ((this PlayerGameInputCompositeInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getPlayerGameInput")))
(JR.inheritStatics "PlayerGameInputCompositeInterface" "GameInputInterface")


(JR.classPackage "PlayerGameInputCompositeInterface" "org.allbinary.game.input")

