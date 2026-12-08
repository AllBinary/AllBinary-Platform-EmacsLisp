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

(defclass DiveAndDirectionalTrackingAIFactory (JObject)
  ())

(JR.registerInterfaces (quote DiveAndDirectionalTrackingAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun DiveAndDirectionalTrackingAIFactory.jnew_0 ()
  (let ((this (make-instance 'DiveAndDirectionalTrackingAIFactory)))
    (DiveAndDirectionalTrackingAIFactory.jinit_0 this)
    this))

(defun DiveAndDirectionalTrackingAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this DiveAndDirectionalTrackingAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_visitorCanBeNull l_hashtable2 l_artificialIntelligenceInterface)
    (cl-block jreturn
        (setf l_visitorCanBeNull (jm_get_1 l_hashtable (BasicAI.jstatic_AI_VISITOR)))
        (if (null l_visitorCanBeNull)
            (progn
            (setf l_visitorCanBeNull (ThrustAIVisitorFactory.jm_getInstance_0))))
        (setf l_hashtable2 (jm_getInstance_0 (BasicProbabilityAIDataFactory.jnew_0)))
        (jm_put_2 l_hashtable2 (BasicAI.jstatic_AI_VISITOR) (LastKeyAIVisitorFactory.jm_getInstance_0))
        (setf l_artificialIntelligenceInterface (jm_getInstance_3 (BasicRandomAIFactory.jnew_0) l_hashtable2 l_ownerLayerInterface l_gameInput))
        (cl-return-from jreturn (DiveAndDirectionalTrackingAI.jnew_4 l_ownerLayerInterface l_artificialIntelligenceInterface l_gameInput l_visitorCanBeNull)))))
(JR.inheritStatics "DiveAndDirectionalTrackingAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "DiveAndDirectionalTrackingAIFactory" "org.allbinary.game.ag.ai")

