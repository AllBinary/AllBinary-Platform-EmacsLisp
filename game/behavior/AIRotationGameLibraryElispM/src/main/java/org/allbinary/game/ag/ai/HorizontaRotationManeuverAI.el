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

(defclass HorizontaRotationManeuverAI (BasicAI)
  ((f_circularIndexUtil :initform nil)
   (f_currentSpeedDivisor :initform 0)
   (f_rotationAnimationInterface :initform nil)
   (f_baseVelocityInterface :initform nil)
   (f_velocityInterface :initform nil)))

(JR.registerInterfaces (quote HorizontaRotationManeuverAI) (quote (ArtificialIntelligenceTransitionInterface )))

    
(defun HorizontaRotationManeuverAI.jnew_2 (l_ownerLayerInterface l_gameInput)
  (let ((this (make-instance 'HorizontaRotationManeuverAI)))
    (HorizontaRotationManeuverAI.jinit_2 this l_ownerLayerInterface l_gameInput)
    this))

(defun HorizontaRotationManeuverAI.jinit_2 (this l_ownerLayerInterface l_gameInput)
  (let (l_rotationAnimationInterfaceCompositeInterface l_velocityInterfaceCompositeInterface l_rotationAnimationInterface l_angleIncrementInfo)
    (cl-block jreturn
        (progn (JR.superInit "BasicAI" 2 this l_ownerLayerInterface l_gameInput)
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstanceAt_2 10 (Integer.jstatic_MAX_VALUE)))
    (setf (slot-value this 'f_currentSpeedDivisor) 5)
    
    
     nil)
        (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_rotationAnimationInterface) (jm_getRotationAnimationInterface_0 l_rotationAnimationInterfaceCompositeInterface))
        (setf l_velocityInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (setf (JR.lexicalField this 'f_baseVelocityInterface) (jm_getVelocityProperties_0 l_velocityInterfaceCompositeInterface))
        (setf (JR.lexicalField this 'f_velocityInterface) (JR.lexicalField this 'f_baseVelocityInterface))
        (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
        (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
        (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME)))))
  this)

    
(unless (fboundp 'jm_transition_0) (cl-defgeneric jm_transition_0 (this)))
(cl-defmethod jm_transition_0 ((this HorizontaRotationManeuverAI))
  (let (l_rotationAnimationInterface l_angleIncrementInfo l_rotationAnimationInterfaceCompositeInterface l_allbinaryLayer)
    (cl-block jreturn
        (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
        (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
        (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
        (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME)))
        (setf l_allbinaryLayer (jm_getOwnerLayerInterface_0 this))
        (jm_setPosition_3 l_allbinaryLayer (jm_getXP_0 l_allbinaryLayer) 1 (jm_getZP_0 l_allbinaryLayer)))))

    
(unless (fboundp 'jm_processAI_1) (cl-defgeneric jm_processAI_1 (this p1)))
(cl-defmethod jm_processAI_1 ((this HorizontaRotationManeuverAI) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_rotationAnimationInterface l_angleIncrementInfo l_frame l_ownerLayerInterface l_displayInfo l_index)
    (cl-block jreturn
        (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
        (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
        (setf l_frame (jm_getFrame_0 (JR.lexicalField this 'f_rotationAnimationInterface)))
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (if (and (<= (JR.i32 (- (jm_getXP_0 l_ownerLayerInterface) (jm_getWidth_0 l_ownerLayerInterface))) 0) (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_LEFT_FRAME))))
            (progn
            (jm_reverse_0 this)
            (jm_drop_0 this)))
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (if (and (> (JR.i32 (+ (jm_getX2_0 l_ownerLayerInterface) (jm_getWidth_0 l_ownerLayerInterface))) (jm_getLastWidth_0 l_displayInfo)) (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME))))
            (progn
            (jm_reverse_0 this)
            (jm_accelerate_0 this)
            (jm_drop_0 this)))
        (setf l_index (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil)))
        (if (and (= (JR.rem l_index (JR.lexicalField this 'f_currentSpeedDivisor)) 0) (= (JR.rem l_index 2) 0))
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_UP))
            (jm_limitMaxXYVelocity_1 (JR.lexicalField this 'f_velocityInterface) (JR.idiv (jm_getMaxForwardVelocity_0 (JR.lexicalField this 'f_velocityInterface)) (JR.lexicalField this 'f_currentSpeedDivisor)))))
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil))
        (if (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_LEFT_FRAME)))
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_NUM0)))
            (if (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME)))
            (progn
            (JR.superCall (quote BasicAI) (function jm_processKeyAI_1) this (Canvas.jstatic_KEY_POUND)))))))))

    
(unless (fboundp 'jm_reverse_0) (cl-defgeneric jm_reverse_0 (this)))
(cl-defmethod jm_reverse_0 ((this HorizontaRotationManeuverAI))
  (let (l_rotationAnimationInterface l_angleIncrementInfo l_frame l_rotationAnimationInterfaceCompositeInterface)
    (cl-block jreturn
        (setf l_rotationAnimationInterface (JR.lexicalField this 'f_rotationAnimationInterface))
        (setf l_angleIncrementInfo (jm_getAngleIncrementInfo_0 (jm_getAngleInfoP_0 l_rotationAnimationInterface)))
        (setf l_frame (jm_getFrame_0 (JR.lexicalField this 'f_rotationAnimationInterface)))
        (if (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_LEFT_FRAME)))
            (progn
            (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
            (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME)))
            (jm_zero_0 (JR.lexicalField this 'f_baseVelocityInterface)))
            (if (= l_frame (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_RIGHT_FRAME)))
            (progn
            (setf l_rotationAnimationInterfaceCompositeInterface (jm_getOwnerLayerInterface_0 this))
            (jm_setFrame_1 l_rotationAnimationInterfaceCompositeInterface (jm_intValue_0 (slot-value l_angleIncrementInfo 'f_LEFT_FRAME)))
            (jm_zero_0 (JR.lexicalField this 'f_baseVelocityInterface))))))))

    
(unless (fboundp 'jm_accelerate_0) (cl-defgeneric jm_accelerate_0 (this)))
(cl-defmethod jm_accelerate_0 ((this HorizontaRotationManeuverAI))
  (let ()
    (cl-block jreturn
        (if (> (JR.lexicalField this 'f_currentSpeedDivisor) 1)
            (progn
            (setf (JR.lexicalField this 'f_currentSpeedDivisor) (JR.i32 (- (JR.lexicalField this 'f_currentSpeedDivisor) 1))))))))

    
(unless (fboundp 'jm_drop_0) (cl-defgeneric jm_drop_0 (this)))
(cl-defmethod jm_drop_0 ((this HorizontaRotationManeuverAI))
  (let (l_displayInfo l_ownerLayerInterface l_y)
    (cl-block jreturn
        (setf l_displayInfo (DisplayInfoSingleton.jm_getInstance_0))
        (setf l_ownerLayerInterface (jm_getOwnerLayerInterface_0 this))
        (setf l_y (jm_getYP_0 l_ownerLayerInterface))
        (if (> (JR.i32 (+ (jm_getY2_0 l_ownerLayerInterface) (jm_getHeight_0 l_ownerLayerInterface))) (jm_getLastHeight_0 l_displayInfo))
            (progn
            (setf l_y 0))
            (progn
            (setf l_y (JR.i32 (+ l_y (JR.i32 (+ (jm_getHeight_0 l_ownerLayerInterface) 1)))))))
        (jm_setPosition_3 l_ownerLayerInterface (jm_getXP_0 l_ownerLayerInterface) l_y (jm_getZP_0 l_ownerLayerInterface)))))

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this HorizontaRotationManeuverAI))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ArtificialIntelligence.jstatic_AI_ID)))))
(JR.inheritStatics "HorizontaRotationManeuverAI" "BasicAI")
(JR.inheritStatics "HorizontaRotationManeuverAI" "ArtificialIntelligenceTransitionInterface")


(JR.classPackage "HorizontaRotationManeuverAI" "org.allbinary.game.ag.ai")

