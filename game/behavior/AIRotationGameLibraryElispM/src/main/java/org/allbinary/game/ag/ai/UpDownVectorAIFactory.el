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

(defclass UpDownVectorAIFactory (JObject)
  ())

(JR.registerInterfaces (quote UpDownVectorAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun UpDownVectorAIFactory.jnew_0 ()
  (let ((this (make-instance 'UpDownVectorAIFactory)))
    (UpDownVectorAIFactory.jinit_0 this)
    this))

(defun UpDownVectorAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this UpDownVectorAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (UpDownVectorAI.jnew_2 l_ownerLayerInterface l_gameInput)))))
(JR.inheritStatics "UpDownVectorAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "UpDownVectorAIFactory" "org.allbinary.game.ag.ai")

