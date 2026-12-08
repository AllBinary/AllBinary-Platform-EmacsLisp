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

(defclass TerrainPatrolAIFactory (JObject)
  ())

(JR.registerInterfaces (quote TerrainPatrolAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun TerrainPatrolAIFactory.jnew_0 ()
  (let ((this (make-instance 'TerrainPatrolAIFactory)))
    (TerrainPatrolAIFactory.jinit_0 this)
    this))

(defun TerrainPatrolAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this TerrainPatrolAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (jm_put_2 l_hashtable (BasePatrolAI.jstatic_MAX_DISTANCE) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 220))
        (cl-return-from jreturn (TerrainPatrolAI.jnew_3 l_hashtable l_ownerLayerInterface l_gameInput)))))
(JR.inheritStatics "TerrainPatrolAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "TerrainPatrolAIFactory" "org.allbinary.game.ag.ai.scroller")

