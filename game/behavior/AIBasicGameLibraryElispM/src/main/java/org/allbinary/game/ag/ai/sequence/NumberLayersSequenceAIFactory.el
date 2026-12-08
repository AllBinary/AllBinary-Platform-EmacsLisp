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
;;;; package org.allbinary.game.ag.ai.sequence

(defclass NumberLayersSequenceAIFactory (JObject)
  ())

(defun NumberLayersSequenceAIFactory.jnew_0 ()
  (let ((this (make-instance 'NumberLayersSequenceAIFactory)))
    (NumberLayersSequenceAIFactory.jinit_0 this)
    this))

(defun NumberLayersSequenceAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_4) (cl-defgeneric jm_getInstance_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getInstance_4 ((this NumberLayersSequenceAIFactory) l_numberOfEnemiesLeft l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NumberLayersSequenceAI.jnew_4 l_numberOfEnemiesLeft l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)))))


(JR.classPackage "NumberLayersSequenceAIFactory" "org.allbinary.game.ag.ai.sequence")

