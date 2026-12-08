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

(defclass TopUBoundBounceAIFactory (JObject)
  ())

(JR.registerInterfaces (quote TopUBoundBounceAIFactory) (quote (ArtificialIntelligenceInterfaceFactoryInterface )))

(defun TopUBoundBounceAIFactory.jnew_0 ()
  (let ((this (make-instance 'TopUBoundBounceAIFactory)))
    (TopUBoundBounceAIFactory.jinit_0 this)
    this))

(defun TopUBoundBounceAIFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this TopUBoundBounceAIFactory) l_hashtable l_ownerLayerInterface l_gameInput)
  (let (l_velocityInterfaceCompositeInterface l_velocityInterface l_maxDistancePerTick l_halfWidth l_halfHeight l_point l_displayInfo l_rectangle)
    (cl-block jreturn
        (setf l_velocityInterfaceCompositeInterface l_ownerLayerInterface)
        (setf l_velocityInterface (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (setf l_maxDistancePerTick (ash (jm_getMaxForwardVelocity_0 l_velocityInterface) (- (logand (jm_getScaledFactor_0 (jm_getVelocityXBasicDecimalP_0 l_velocityInterface)) 31))))
        (setf l_halfWidth (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (jm_getWidth_0 l_ownerLayerInterface) 2)) l_maxDistancePerTick)) 1)))
        (setf l_halfHeight (JR.i32 (+ (JR.i32 (+ (JR.i32 (* (jm_getHeight_0 l_ownerLayerInterface) 2)) l_maxDistancePerTick)) 1)))
        (setf l_point (jm_createXY_2 (PointFactory.jm_getInstance_0) l_halfWidth (JR.i32 (+ l_halfHeight 60))))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_rectangle (Rectangle.jnew_3 l_point (JR.i32 (- (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) l_halfWidth)) (jm_getX_0 l_point))) (JR.i32 (- (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) l_halfHeight)) (jm_getY_0 l_point)))))
        (cl-return-from jreturn (BoundBounceAI.jnew_4 l_ownerLayerInterface l_gameInput (TopULayerBounds.jnew_1 l_rectangle) (ReverseVelocityBoundsVisitor.jnew_1 l_ownerLayerInterface))))))
(JR.inheritStatics "TopUBoundBounceAIFactory" "ArtificialIntelligenceInterfaceFactoryInterface")


(JR.classPackage "TopUBoundBounceAIFactory" "org.allbinary.game.ag.ai")

