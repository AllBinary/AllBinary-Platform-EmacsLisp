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
;;;; package org.allbinary.game.ag.ai.tactical

(defclass BasicRandomAIFactory (JObject)
  ())

(JR.registerInterfaces (quote BasicRandomAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun BasicRandomAIFactory.jnew_0 ()
  (let ((this (make-instance 'BasicRandomAIFactory)))
    (BasicRandomAIFactory.jinit_0 this)
    this))

(defun BasicRandomAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this BasicRandomAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_visitor l_inputProbability)
    (cl-block jreturn
        (setf l_visitor (jm_get_1 l_hashtable (BasicAI.jstatic_AI_VISITOR)))
        (if (null l_visitor)
            (progn
            (JR.throw (JR.newException "Exception" "No Visitor Provided"))))
        (setf l_inputProbability (jm_get_1 l_hashtable (InputProbability.jstatic_INPUT_PROBABILITY)))
        (cl-return-from jreturn (BasicRandomAI.jnew_4 l_ownerLayerInterface l_gameInput l_inputProbability l_visitor)))))
(JR.inheritStatics "BasicRandomAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "BasicRandomAIFactory" "org.allbinary.game.ag.ai.tactical")

