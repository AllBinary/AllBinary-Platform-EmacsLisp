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

(defclass StopAtEdgeAI (BasicAI)
  ())

    
(defun StopAtEdgeAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'StopAtEdgeAI)))
    (StopAtEdgeAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun StopAtEdgeAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput) nil)))
  this)

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this StopAtEdgeAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_ownerLayerInterface l_velocityInterfaceCompositeInterface l_velocityProperties l_x l_y l_x2 l_y2 l_width l_height l_displayInfo)
    (cl-block jreturn
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_velocityInterfaceCompositeInterface l_ownerLayerInterface)
        (setf l_velocityProperties (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (setf l_x (jm_getXP_0 l_ownerLayerInterface))
        (setf l_y (jm_getYP_0 l_ownerLayerInterface))
        (setf l_x2 (jm_getX2_0 l_ownerLayerInterface))
        (setf l_y2 (jm_getY2_0 l_ownerLayerInterface))
        (setf l_width (jm_getWidth_0 l_ownerLayerInterface))
        (setf l_height (jm_getHeight_0 l_ownerLayerInterface))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (> (JR.i32 (+ l_x2 (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties)))) (jm_getLastWidth_0 l_displayInfo))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface (JR.i32 (- (jm_getLastWidth_0 l_displayInfo) l_width)) l_y (jm_getZP_0 l_ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) 0)))
        (if (> (JR.i32 (+ l_y2 (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties)))) (jm_getLastHeight_0 l_displayInfo))
            (progn
            (jm_setPosition_3 l_ownerLayerInterface l_x (JR.i32 (- (jm_getLastHeight_0 l_displayInfo) l_height)) (jm_getZP_0 l_ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties) 0)))
        (if (< (JR.i32 (+ l_x (jm_getScaled_0 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties)))) 0)
            (progn
            (jm_setPosition_3 l_ownerLayerInterface 0 l_y (jm_getZP_0 l_ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties) 0)))
        (if (< (JR.i32 (+ l_y (jm_getScaled_0 (jm_getVelocityYBasicDecimalP_0 l_velocityProperties)))) 0)
            (progn
            (jm_setPosition_3 l_ownerLayerInterface l_x 0 (jm_getZP_0 l_ownerLayerInterface))
            (jm_setint_1 (jm_getVelocityXBasicDecimalP_0 l_velocityProperties) 0)))))))
(JR.inheritStatics "StopAtEdgeAI" "BasicAI")


(JR.classPackage "StopAtEdgeAI" "org.allbinary.game.ag.ai")

