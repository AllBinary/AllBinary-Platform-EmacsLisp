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
;;;; package org.allbinary.game.ag.ai.scroller

(defclass RandomPatrolFlockingFiringAIFactory (JObject)
  ())

(JR.registerInterfaces (quote RandomPatrolFlockingFiringAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun RandomPatrolFlockingFiringAIFactory.jnew_0 ()
  (let ((this (make-instance 'RandomPatrolFlockingFiringAIFactory)))
    (RandomPatrolFlockingFiringAIFactory.jinit_0 this)
    this))

(defun RandomPatrolFlockingFiringAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this RandomPatrolFlockingFiringAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_artificialIntelligenceInterface)
    (cl-block jreturn
        (setf l_artificialIntelligenceInterface (JR.newArray nil 2))
        (setf (aref l_artificialIntelligenceInterface 0) (RandomPatrolAI.jnew_3 l_hashtable l_ownerLayerInterface l_gameInput))
        (setf (aref l_artificialIntelligenceInterface 1) (TimedFireAI.jnew_3 1800 l_ownerLayerInterface l_gameInput))
        (cl-return-from jreturn (ArrayAI.jnew_3 l_artificialIntelligenceInterface l_ownerLayerInterface l_gameInput)))))
(JR.inheritStatics "RandomPatrolFlockingFiringAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "RandomPatrolFlockingFiringAIFactory" "org.allbinary.game.ag.ai.scroller")

