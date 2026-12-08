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

(defclass GameInputInterface (JObject)
  ())

(JR.registerInterfaces (quote GameInputInterface) (quote (NamedInterface )))

(defun GameInputInterface.jnew_0 ()
  (let ((this (make-instance 'GameInputInterface)))
    (GameInputInterface.jinit_0 this)
    this))

(defun GameInputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this GameInputInterface) l_layerManager)
  (JR.throw (JR.newException "AbstractMethodError" "processInput")))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this GameInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "initInputProcessors")))
(JR.inheritStatics "GameInputInterface" "NamedInterface")


(JR.classPackage "GameInputInterface" "org.allbinary.game.input")

