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

(defclass HorizontalScreenPatrolFiringAIFactory (JObject)
  ())

(JR.registerInterfaces (quote HorizontalScreenPatrolFiringAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun HorizontalScreenPatrolFiringAIFactory.jnew_0 ()
  (let ((this (make-instance 'HorizontalScreenPatrolFiringAIFactory)))
    (HorizontalScreenPatrolFiringAIFactory.jinit_0 this)
    this))

(defun HorizontalScreenPatrolFiringAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this HorizontalScreenPatrolFiringAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (HorizontalScreenPatrolAI.jnew_3 l_hashtable l_ownerLayerInterface l_gameInput)))))
(JR.inheritStatics "HorizontalScreenPatrolFiringAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "HorizontalScreenPatrolFiringAIFactory" "org.allbinary.game.ag.ai.scroller")

