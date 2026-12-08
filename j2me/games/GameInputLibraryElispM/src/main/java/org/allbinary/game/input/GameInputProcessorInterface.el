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

(defclass GameInputProcessorInterface (JObject)
  ())

(defun GameInputProcessorInterface.jnew_0 ()
  (let ((this (make-instance 'GameInputProcessorInterface)))
    (GameInputProcessorInterface.jinit_0 this)
    this))

(defun GameInputProcessorInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onInput_1) (cl-defgeneric jm_onInput_1 (this p1)))
(cl-defmethod jm_onInput_1 ((this GameInputProcessorInterface) l_list)
  (JR.throw (JR.newException "AbstractMethodError" "onInput")))


(JR.classPackage "GameInputProcessorInterface" "org.allbinary.game.input")

