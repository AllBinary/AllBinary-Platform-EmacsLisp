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
;;;; package org.allbinary.game.ag.ai

(defclass SpinnerAIFactory (JObject)
  ())

(JR.registerInterfaces (quote SpinnerAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun SpinnerAIFactory.jnew_0 ()
  (let ((this (make-instance 'SpinnerAIFactory)))
    (SpinnerAIFactory.jinit_0 this)
    this))

(defun SpinnerAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this SpinnerAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_direction)
    (cl-block jreturn
        (setf l_direction (vector (Canvas.jstatic_LEFT)))
        (cl-return-from jreturn (SpinnerAI.jnew_3 l_direction l_ownerLayerInterface l_gameInput)))))
(JR.inheritStatics "SpinnerAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "SpinnerAIFactory" "org.allbinary.game.ag.ai")

