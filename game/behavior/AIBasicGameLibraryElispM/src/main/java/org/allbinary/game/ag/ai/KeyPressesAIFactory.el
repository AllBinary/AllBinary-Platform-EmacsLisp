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

(defclass KeyPressesAIFactory (JObject)
  ())

(JR.registerInterfaces (quote KeyPressesAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun KeyPressesAIFactory.jnew_0 ()
  (let ((this (make-instance 'KeyPressesAIFactory)))
    (KeyPressesAIFactory.jinit_0 this)
    this))

(defun KeyPressesAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this KeyPressesAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_isSingleKeyProcessing)
    (cl-block jreturn
        (setf l_isSingleKeyProcessing (jm_isSingleKeyProcessing_0 (InputFeatureFactory.jm_getInstance_0)))
        (if l_isSingleKeyProcessing
            (progn
            (cl-return-from jreturn (KeyPressesAI.jnew_3 l_hashtable l_ownerLayerInterface l_gameInput)))
            (progn
            (cl-return-from jreturn (MultiKeyPressesAI.jnew_3 l_hashtable l_ownerLayerInterface l_gameInput)))))))
(JR.inheritStatics "KeyPressesAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "KeyPressesAIFactory" "org.allbinary.game.ag.ai")

